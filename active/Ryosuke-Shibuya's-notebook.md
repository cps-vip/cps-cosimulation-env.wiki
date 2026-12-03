# Fall 2026

## Week 1

### Entry 1

- First week of class. Getting to know instructor and teammates. 
- Read the syllabus and attempted the Welcome Quiz.
- Joined the Discord, and created this notebook for tracking progress. 

Note: I'm one credit hour student, so there will usually be one entry. 

## Week 2

### Entry 1

- Second week of class. Team meeting was to illustrate components of cyber physical system and getting to know which subteam each person will be in.
- Read the powerpoint slides to understand components of power system simulator for device modelling.
- Installed linux and learnt about its structure. It was my computer -> windows -> WSL -> Ubuntu 26.04 LTS -> Bash
- Went over [this Linux tutorial](https://ryanstutorials.net/linuxtutorial/) up to but not include Manual Pages. Learnt commands such as pwd, mkdir, mv, cat, ls, file, ls -a, cd to navigate linux

- Bash command example:
```bash
ryosuke_shibuya@Lenovo:~$ mkdir practice
ryosuke_shibuya@Lenovo:~$ cd practice
ryosuke_shibuya@Lenovo:~/practice$ cd..
ryosuke_shibuya@Lenovo:~$ pwd 
ryosuke_shibuya@Lenovo:~$ ls 
ryosuke_shibuya@Lenovo:~$ touch message.txt
ryosuke_shibuya@Lenovo:~$ echo "This is a bash code snippet" > message.txt
ryosuke_shibuya@Lenovo:~$ cat message.txt
```

- Terminal output example:
```log
/home/ryosuke_shibuya
practice
This is a bash code snippet
```

## Week 3

### Entry 1
- Went over github tutorial [GitHub tutorial](https://docs.github.com/en/get-started/using-github/hello-world). Created repository, created branches, modified README file, pulled request, and merged the request. 
- switched a team from Device Modelling to ROS/HELICS.
- Created a python virtual environment and installed HELICS. Went over [HELICS Quick Start](https://docs.helics.org/en/latest/quick_start/quick_start_index.html#install-helics-and-the-python-language-binding)
- team meeting happened on Friday to discuss about the kick off presentation. Looked over the slides from previous semesters and learnt that important components are integrating GridLabD, HELICS, ROS, NAV2, to simulate fault, detect fault and send the commanding signal to the robot to navigate to the faulty equipment, respectively.
For example, the flow for the detecting overheated transformer is 
1. The GridlabD continuously publish the line current via HELICS
2. The thermal monitor Python federate calculates the temperature of the transformer using the current
3. If temperature exceeds the threshold, then send the command to ROS2 via HELICS
4. ROS2 translate the fault to the map coordinate and send it to NAV2 action server
5. Robot navigates through simulated world, and finds the faulty transformer. It does 360 degrees rotation to capture the temperature using sesnsor

Other important matters for the robots are robot hardware for ground traversal, and PCBs and serial communication between RPi and STM32. Kalman filtering is the another ask.


## Week 4

### Entry 1
- meeting was held offline. Discussed what each team members has worked on, what we're going to work on and any concerns. 
- Went over NAV2 repository (https://github.com/cps-vip/NAV2). I read the instructions on getting the software started and learnt important directory strcutrues in NAV2 folder. The src folder is the one developers modify their source code, the build folder has the pre-installed tools in it to process the source code, install is the the folder that contains useful output of the source code, and log is the the output of the build process. I used ROS2 Jazzy platform. 
- First day downloading was rough, as I got persistent connection error, but on second day, I finally got the robot simulation setup and ready to work on actual tasks for the semester. The key was to launch new terminal in the same Docker environment rather than WSL on my computer. 

## Week 5

### Entry 1
- Integrated ROS2 Nav2 with HELICS by using a waypoint publisher to receive power-grid fault coordinates and send them to the Nav2 navigate_to_pose action server. [GitHub](https://github.com/cps-vip/NAV2)
- Built and configured the autonomous robot simulation using ROS2, Gazebo, RViz, SLAM, LiDAR, and the Nav2 planner/controller stack for path planning and navigation. [GitHub](https://github.com/cps-vip/NAV2)
- Implemented the end-to-end fault-response workflow, connecting GridLAB-D fault detection → HELICS communication → ROS2/Nav2 → autonomous robot navigation to the detected fault location.
- Figuring out ways to update the code and propagate the change through the system. 

<img width="1000" height="500" alt="image" src="https://github.com/user-attachments/assets/1d222f99-a49e-4a95-9853-758f43105b9a" />

## Week 6

### Entry 1
- spent some time mapping how software side interact with the hardware as I couldn't follow the meeting discussion. I drew flow diagram to understand the different components of the robot. We discussed in the meeting that STM32 microprocessor is replaced by Zynq 7000 or FPGA. 
<img width="600" height="600" alt="image" src="https://github.com/user-attachments/assets/be8c3f88-847c-4ee2-8466-f2c7b5ed4fd5" />

- traced through the software found [GitHub](https://github.com/cps-vip/cosim-fault-injection) and found two limitation. The current only gets received from phase A, but not phase B or C. The coordinate is right now fixed to (-5,3) so it would need to be changed to reflect actual robot location.

- I cloned the (https://github.com/cps-vip/cosim-fault-injection) with added changes from Favour onto Docker with unified code to run the terminal, so I don't have to keep running 4 terminals every time. 

## Week 7

### Entry 1
- worked on software workflow from Grid-LabD detecting a fault, Helics sending the coordinate of the fault, waypoint_publisher.py sending a goal, NAV2 plans a route, and Gazebo robot drives to the fault. I found that the simulation was running properly, but the robot wasn't navigating to the fault location. So, I edited the waypoint_publisher.py and added a call-back function to report whether Nav2 accepts or rejects navigation goals.
```log
~/ros2_ws/src/NAV2/src/vipnav/node/waypoint_publisher.py
```
Specifically I changed from 
```python
self.nav_to_pose_client.send_goal_async(goal_msg)
```
to
```python 
future = self.nav_to_pose_client.send_goal_async(goal_msg)
future.add_done_callback(self.goal_response_callback)
```
Results:
- Nav2 initially accepted a goal at (1.5, 0.5).
- Later goals were rejected because the navigation action server was inactive.
- The logs also showed missing coordinate transforms.

This confirmed that the HELICS was sending to ROS2 properly, but Nav2 wasn't fully ready.

- Discovered missing Gazebo-to-ROS2 connections. /odom and /clock had no publisher and /tf was missing /odom -> base_link transform. Gazebo was producing odometry, yet ROS2 wasn't receiving it. Manual temporary bridges worked and confirmed that each connection worked.
```log
~/ros2_ws/src/NAV2/src/vipnav/launch/launch_sim.launch.py
```
Specifically I changed from 
```python
arguments=[
    "--ros-args",
    "-p",
    f"config_file:={bridge_params}",
],
```
to
```python 
parameters=[{"config_file": bridge_params}],
```
The required bridge topics were now being published after launch. We still need to verify whether the four TF publishers include any conflicting transforms. 
- other updates: NAV2 is active, the robot was being commanded to remain stationary at that instant, the odom → base_link transform is available, but the map frame is missing in the logs we inspected. SLAM Toolbox normally provides map → odom, so that is what we need to investigate next.

## Week 8

### Entry 1
- prevented repeated fault-locations messages from triggering duplicate navigation requests. It will now send the navigation goal when the goal is different from last submitted one. 
```python 
last_goal = None

while h.helicsFederateGetState(fed) == h.HELICS_STATE_EXECUTION:
    if h.helicsInputIsUpdated(sub):
        fault_name = h.helicsInputGetString(sub)
        x, y = fault_name.split(',')

        goal = (float(x), float(y))

        if goal != last_goal:
            node.send_goal(x, y)
            last_goal = goal
        else:
            node.get_logger().info(
                "Duplicate fault location - skipping goal"
            )
```
- modified the SLAM Toolbox parameter for the minimum_travel_distance from 0.5 to 0.05 m to allow it to process smaller robot movements when updating the map. 
```log
ros2 param set /slam_toolbox minimum_travel_distance 0.05
```
- The path planning failed initially, but after refreshing the simulation and initializing the map, robot started to navigate correctly. The robot attempted to move to fault location (1.5, 0.5) and eventually reached (1.274, 0.591) before confirming NAV2 returned "status : 4", indicating successful navigation. Although, it should reach more closely towards an actual fault location.

## Week 9

### Entry 1
- prepared slides for the upcoming midterm presentation.
- changed the fault injection such that it triggers fault when I manually create a particular file rather than detecting low current. It was modified in Relay Simulator under ~/software/cosim-fault-injection-new/simple_gridlabd_example/ 
```python
import os
if os.path.exists("/tmp/trip_relay"):
    os.remove("/tmp/trip_relay")

    # Publish relay trip through HELICS
    h.helicsPublicationPublishString(pub, "TRIPPED")
``` 
you can inject fault by executing touch /tmp/trip_relay on terminal. 
Steps are 
1. The command creates the file /tmp/trip_relay.
2. The relay checks whether that file exists.
3. When it detects the file, it removes it.
4. The relay publishes TRIPPED through HELICS.
- Dynamic fault coordinate location is achieved through the code below. It was incorporated in CC/CC_simulator.py. 
```python
if relay_status == "TRIPPED":
    fault_count += 1

    if fault_count % 2 == 1:
        x, y = 1.0, 0.5
    else:
        x, y = 1.5, 0.5

    # Publish fault coordinates to HELICS
``` 
The system can now represent multiple fault events with different robot destinations, rather than always sending the same location.
- The second coordinate location (1.5, 0.5) wasn't been communicated to robot properly, but after the simulated time steps changed from step 3 to step 300, it works. It was modified in waypoint_publisher file. 
```python
current_time = h.helicsFederateRequestTime(
    fed,
    current_time + 300
)
```
## Week 10

### Entry 1
- decided to work on the PCB side of the project along with the software side. The main PCB components are buck converters, encoders, and motor drivers. 
- I drew flow diagram to understand the connections and what to lay out for circuit for the PCBs. The next task is to identify what components should be used for the PCB. 
<img width="582" height="497" alt="image" src="https://github.com/user-attachments/assets/998ba667-45a9-4132-9110-b68b1d71b5ba" />

- I realized I haven't transferred changes in software to the github, so I did that here. NAV2 changes: (https://github.com/cps-vip/NAV2/pull/3), and cosim changes: (https://github.com/cps-vip/cosim-fault-injection/pull/2)

- I opened up KICAD and put down buck converter from the knowledge i gained from power course last semester. 
<img width="582" height="497" alt="image" src="https://github.com/user-attachments/assets/54e7c80a-3bdd-4201-894c-6ba5ef121eca" />

## Week 11

### Entry 1
- During this week's meeting, I and Favour were able to push the changes to the NAV2 and Cosim fault injection repository in the Github.
- Designing buck-converter, and during the schematic connections, I thought it would be better if I have regulator to make the circuitry simpler. Figuring out the connections is the next step of the process as well as designing schematics for encoders and motor drivers. 
<img width="582" height="497" alt="image" src="https://github.com/user-attachments/assets/379ee711-8487-4f60-acd3-23264eeeee65" />

## Week 12

### Entry 1
- Continuing from buck converter, I focused on building schematic for motor drivers. Also in the meeting, I was curious if there is existing component to test the circuit, debug and ultimately using this knowledge, we do the pcbs.
<img width="867" height="482" alt="image" src="https://github.com/user-attachments/assets/9b2c59b9-1031-464a-8f8c-8e87a910c226" />

- There were some pins that need to interfaced with the microntroller, so I just leave it with the pin label. Later, in a large block diagram, the connection will be made from the microcontroller to the motor driver on those pins.

## Week 13

### Entry 1
- Preparing for final presentation on what the team has done this semester. 

