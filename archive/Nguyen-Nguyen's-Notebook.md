# Documentation:
## NAV system
**Script**:
* ROS2 sim launch: `ros2 launch vipnav launch_sim.launch.py`
* NAV2 launch: `ros2 launch vipnav navigation_launch.py use_sim_time:=True`
* Waypoint publisher launch: `ros2 run vipnav waypoint_publisher.py`
* Test trigger (fault injection): `python3 test_trigger.py`


**Test_Trigger**: A HELICS publisher that randomly choose between 3 different target to cause fault and send that information to HELICS topic channel "Relay_Sim/fault_dispatch"

**Waypoint_Publisher**: A ROS-node/HELICS subscriber  that take a fault input from HELICS topic channel "Relay_Sim/fault_dispatch" and covert it to coordinate input to publish it to navigation stack (as of feb 17 2026). link: https://github.com/cps-vip/NAV2/blob/main/src/vipnav/node/waypoint_publisher.py

* Create `ActionClient(self, NavigateToPose, 'navigate_to_pose')` that make this node an owner of a ROS action client that will take NavigationToPose object and send them to navigate_to_pose action server (which nav2 stack read from)
* Take inputs from HELICS via fd stream and covert into float point value
* Create `NavigateToPose.Goal()`  object and modify the goal coordinate base on the terminal inputs
* `self.nav_to_pose_client.send_goal_async(goal_msg)` send the goal to to the navigate_to_pose action server


**keyboard.launch**
* launch teleop_twist_keyboard ROS2 package

**rviz2.launch**
* launch rviz2 ROS2 package

***


# Spring 2025
### Week 1 (Jan 6 2025 - Jan 12 2025)

Team meeting (Jan 9 2025)
* VIP Introduction
* Join Team discord and do welcome quiz
Individual Time:
* Read through the syllabus and resource provide in discord to understand VIP mission better

***
### Week 2 (Jan 13 2025 - Jan 19 2025)

Team meeting (Jan 16 2025)
* Explain the overview of the Cyber-physical System
* Explain what ROS, HELICS, GRIDLAB role in simulating the system
* Join Sub-team (ROS-HELICs)
* Plan and Discuss Kick-off presentation

Sub-team meeting (Jan 17 2025)
* missed

Individual Time
* Look through last year slide and paper catch up
* Prepare for Kick-off presentation

*** 
### Week 3 (Jan 20 2025 - Jan 26 2025)

Team meeting (Jan 23 2025)
* Kick-off presentation
* Join sub-sub?-team (mission and navigation) of sub-team (ROS-HELICS)

Sub-team meeting (Jan 24 2025)
* Discuss plan for this semester
* Since mission and navigation have a lot of new member, the plan for this semester is just trying to catch up

Individual Time
* Update Notebook
* Read through last year notebook
* Meet with Natalie and Same (Jan 29 2025)
    * Install Docker
        * Just search for the latest docker on google and install
    * Install and Run ROS Jazzy with Docker
        * Open docker and go to images tab. Run your docker through the play button
        * <img src="https://github.com/user-attachments/assets/29a4562d-392a-47f1-857c-a1962eee052d" width=600 height=300>
        * Type this in cmd: `docker run -p 6080:80 --shm-size=512m tiryoh/ros2-desktop-vnc:jazzy`
        * <img src="https://github.com/user-attachments/assets/a31d3f7a-0e53-4aa8-96f7-3964e27168d3" width=600 height=300>
        * Then type this in browser: http://127.0.0.1:6080/
    * Install Gazebo
        * from the emulator search firefox for this page and follow its instruction: https://gazebosim.org/docs/harmonic/install_ubuntu/ 
        * To open Gazebo use the following command: `gazebo shapes.sdf`
        * <img src="https://github.com/user-attachments/assets/9a7d350c-f11e-48f7-98ee-c5bbb424c306" width=600 height=300>

***

### Week 4 (Jan 27 2025 - Feb 2 2025)

Team Meeting (Jan 30 2025)
* Install/Update to ROS Jazzy
* Install/Update to Gazebo Ionic
* New CMD command: `docker run -p 6080:80 --shm-size=512m tiryoh/ros2-desktop-vnc:jazzy`

Individual Time 
* Research on how Docker container and volume work.

***

### Week 5 (Feb 3 2025 - Feb 9 2025)

Team Meeting (Feb 6 2025)
* Discuss and decide on what to work on
* I'm gonna learn work on robot modeling 

Individual Time
* Trying out the robot gazebo robot tutorial
<img src="https://github.com/user-attachments/assets/fabc3d60-c450-4304-a180-e1b95ea09565" width=600 height=300>

***

### Week 6 (Feb 10 2025 - Feb 16 2025)

Team Meeting (Feb 13)
* We have guest speaker today nothing much happen

Sub-team Meeting (Feb 14)
* Discuss mid-term paper coming up.
* Plan on removing redundant part
* New people should revise the system introduction part

Individual Time
* Following Joseph footstep, I'm trying out the moving robot tutorial https://gazebosim.org/docs/harmonic/moving_robot/
* The keyboard part seem to be outdated and doesn't work.
* <img src="https://github.com/user-attachments/assets/e2f969b3-8c9c-48ac-8799-773214b7c987" width=600 height=300>

* Figured out what went wrong
* Have to click and find the key publisher tab (really bizarre) 
* <img src="https://github.com/user-attachments/assets/d7586b80-9b23-4131-a53f-f4a89f6a9d71" width=600 height=300>

***

### Week 7 (Feb 17 - Feb 23 2025)

Team Meeting
* Going over the robot requirement and current objective of the VIP to help new people figure out what to do
* I'm going to try to implement sensor such as lidar, IMU, etc.. on the simulation robot. Then, I will try to connect it with other sub-team finished substation

Individual Time
* My goal is to finish this guide in the next 2 week: https://www.youtube.com/watch?v=eJZXRncGaGM
* This week I'm doing the requisite guide: https://www.youtube.com/watch?v=QyvHhY4Y_Y8&t=0s
* TF or Transform system is one of ROS2 tool to navigate robot position in the simulation
* Moving shifting robot coordinate and using rviz visualization tool of ROS2 to show (it a lot smoother than gazebo)
* <img src="https://github.com/user-attachments/assets/e3c3ed0b-0b25-4de1-a096-60711514d8a7" width=600 height=300> 
* <img src="https://github.com/user-attachments/assets/aaebbf55-0e95-40a7-9862-2ab0e4ea8571" width=600 height=300>

### Week 8 (Feb 24 - March 2 2025)
Team Meeting
* Mid-term presentation
* Talk to Will about how the current ROS Jazzy work with Gazebo (both have their own nodes/topics and servers. They communicate through ros_gz_bridge package)

Individual Time
* Finish up lidar tutorial
* <img src="https://github.com/user-attachments/assets/ab78f9e0-8e08-4cd2-ac0d-83f9bda31324" width=600 height=300>   <img src="https://github.com/user-attachments/assets/8b82eed6-4f43-4bf0-bfbc-36d8a5c4bab7" width=600 height=300>

### Week 9 (March 3 - March 9 2025)
Team Meeting
* Discuss current progress and what to do next
* I wanted to use URDF as base robot file and work with ROS but was told we should focus on Gazebo since simulation is the focus
* It also seem like my understanding of ROS and Gazebo node is lacking, so I want to make sure my understanding is concrete before actually building 

Individual Time
* Study up on ROS and watch a few tutorial

### Week 10 (March 10 - March 16 2025)
Team Meeting
* Everyone in my sub-team seem like they got a pretty rough week
* Plan on catching up during Spring Break (But what is there to catch up? I'm pretty lost on what to do)

Individual Time
* I didn't do much or anything at all because I just didn't know what to do. Sorry!!

### Week 11 (March 17 - March 23 2025) - SPRING BREAK
* Did a NAV2 tutorial to help Joseph since he couldn't get it to work
* Pretty Cool: https://github.com/user-attachments/assets/63679236-6364-47be-ac4d-ac2bb73cb0fe

### Week 12 (March 24 - March 30 2025)
Team Meeting
* I feel really sick on Thursday so I couldn't make it
* I think we have guest speaker today so I don't think i missed out much

Individual Time
* I have some test combine with being sick this week so I didn't get much or anything done.

### Week 13 (March 31 - April 6 2025)
Team Meeting
* Elliot and Sabina is waiting for part to come so in the mean time they want to work with Navigation team to get ready for when the robot is built
* This is pretty much a wake up call for Navigation team
* I make NAV2 repo on GitHub and will start working on a robot to show navigation demo
* Discuss With Sam that for Navigation, it is better to focus on ROS so I will be working on URDF instead of SDF 

Individual Time
* I made a moving robot using the previous mentioned tutorial (it didn't move before)
* If make any changes: run `colcon build --symlink-install` to rebuild the package

* To run the program:
    * cd into src file 
    * source install/setup.bash (basically add the package/our program to ros)
    * Type: `ros2 launch NAV2 launch_sim.launch.py` (breakdown: ros2 launch <package_name> <launch_file>)
    * To use keyboard: `ros2 run teleop_twist_keyboard teleop_twist_keyboard --ros-args -r cmd_vel:=/diff_cont/cmd_vel_unstamped` (I wonder if I can add this to launch file)
    * https://github.com/user-attachments/assets/da2d329c-7c9b-4597-a24a-0277a043a94d



Sub-Team Meeting
* Promise Elliot to get some sort of navigation by next week meeting


### Week 13 (April 7 - April 13 2025)

Team Meeting:
* Discuss progress with Robot Design Sub-Team
* Try to test with the electrical substation given by physical environment sub-team
   * Gazebo was really laggy due to the sheer amount of object in the substation so we couldn't test.

Individual Time:
* Implemented SLAM toolbox. To run type: `ros2 launch slam_toolbox online_async_launch.py slam_params_file:=./NAV2/config/mapper_params_online_async.yaml use_sim_time:=true`  (I will write launch file for convenience later)
* Make rviz2 and keyboard launch file for convenience

### Week 14 (April 14 - April 20 2025)

Individual Time:
* Work on the final presentation for Spring 2025
* Added the current progress on NAV2 and the ROS2 package that we used (SLAM, Lidar, ROS2 Control)

Team Meeting:
* Final Presentation

### Week 15 (April 21 - April 27 2025)

Individual Time:
* Work on the final paper for Spring 2025
* Added the current progress on NAV2 and the ROS2 package that we used (SLAM, Lidar, ROS2 Control)

Team Meeting:
* No team meeting



***

***

# FALL 2025

### Week 1 (18 August - 24 August)

Team meeting:
* VIP Introduction presentation

### Week 2 (25 August - 31 August)

Team meeting:
* New member introduction
* Discuss this semester's goal and plan
   * Navigation sub-team merge with fault detection
   * Implement way point navigate of NAV2 in code this semester
   * Read over last semester fault detection progress since there is no returning member that worked on it
* Discuss Kick-off presentation

Individual time:
* Work on Kick-off presentation
  * Merge NAV team with fault dectection team

### Week 3 (1 September - 7 September)
Team meeting:
* Kick-off meeting
* Discuss with Will about continue with Navigation team or switching to security: I will try to do both

Individual time:
* Look over last semester code to re-familiarize with ROS.

### Week 4 (8 September - 14 September)

Team meeting:
* Give resources and help new member learn ROS and our current progress
* To be continue

Individual time:
* re-familiarize myself with ROS and HELICS by looking through the code and rerun the NAV2 program from last year
* read through NAV2 Library to figure out how to implement way-point navigation

### Week 5 (15 September - 21 September)

Team meeting:
* Nothing worth noting

Individual time:
* Looking in move_base library to publish pose goal to NAV2

### Week 6 (22 September - 28 September)

Team meeting:
* Goes over wire shark operation
   * Detect embedded device that continuously sent data to the network 
   * Conclusion: the device connect to network is most likely substation monitor or robotics operation that is timing critical

Individual time:
* Create waypoint_publisher node that receive an input (currently keyboard for testing purpose) and sent out a goal pose to move_base
* Currently not working as expect. Will debug soon
* https://github.com/cps-vip/NAV2/blob/b5153b9b34a58498783c03d73d286fbe96a48e12/src/NAV2/node/waypoint_publisher.py
* <img width="814" height="209" alt="image" src="https://github.com/user-attachments/assets/92f2653b-7fb3-4b73-9b79-8eaa8ad21cf0" />


### Week 7 (29 September - 5 October)

Team meeting:
* Dicuss current progress
* Help new member with their docker problem
* Should change docker image to Joseph's image

Individual Time:
* Finished waypoint_publisher
  * NAV2 launch command: `ros2 launch nav2_bringup navigation_launch.py use_sim_time:=True`
  * 2d Nav goal in rviz2 actually set it goal pose to the NavigationToPose action server, which then publish to move_base, instead of just directly publish to move base
  * Thus, I adjust my code to sent the pose goal to NavigationToPose action server instead
  * Result:

https://github.com/user-attachments/assets/8dfdf26f-a94e-4f9e-a855-3f04f073511d

### Week 8 (6 October - 12 October)

Team meeting:
* Mid-term presentation

Individual Time:
* Prepare for Mid-term presentation

### Week 9 (13 October - 19 October)

* Now that Navigation is finish, perhaps I'll check on the Fault Detection and Physical Simulation

### week 10 (October 20 - October 26)

* Talk to Sabina about integrating ROS2 and Physical Robot. The first concern is communication protocol, which need to be agree from both ROS2 (deploy on the RasPI) and Arduino side that control the hardware.
* Planning on using C++ since it allow a more precise control over serial communication (I understand it conceptually kinda, but I couldn't visualize how C++ does it and how to implement)

Individual time:
* I was pretty swamped this week due to mid-term so I didn't get anything done.

### Week 11 (Oct 27 - Nov 2)
Team Meeting
* Meet a new instructor that will help Will with ROS/HELICS sub-team.
* Explain what how sub-team goal and current progress is to our new instructor

Individual time:
* My current Nav2
* I'm still very unclear on how Serial communication work

### Week 12-14 (Nov 3 - Nov 23)

Team Meeting:
Final Presentation

Individual time:
* I wrote some simple C++ serial comm node, which I'm not sure if it work: https://github.com/Nano5555/Serial-Com/blob/main/node/keyboardR_SerialP.cpp
* So in order to test it (without having access to raspberry pi), I try connect my laptop USB port, which need to be expose to WSL and VM, and send that information to my desktop.
   * List USB Port in Window powershell: `usbipd list`
<img width="800" height="300" alt="image" src="https://github.com/user-attachments/assets/59b9708c-5148-4a71-b985-394139a800cd" />

   * Bind USB (readying the USB port to be expose to VM): `usbipd bind --busid <busid> --force`
   * Attach it to WSL: `usbipd attach --wsl --busid <busid>`
   * Check VM: `lsusb` 
<img width="1615" height="294" alt="image" src="https://github.com/user-attachments/assets/cc29feec-ec43-48f3-8ae7-5f33dd4ba431" />


***

### Feb 23 - Feb 29 2026
Goal 1: finish mission 1, create a fault in gridlabd and generate a coordinate to send to ROS/NAV2 system to navigate to the coordinate

Goal 2: Implement the hardware interface between ROS and hardware

Progress:
* Goal 1
   * My current vm does not have HELICS install, so I upgrade/change my current vm to Elliot which is probably the most up-to-date vm with HELICS GRIDLABD and ROS2/NAV2
   * Successfully run NAV2 in Elliot VM
   * Added a test_trigger to mimic a fault injection behavior and send it to waypoint_publisher via federate communication.
<img width="800" height="600" alt="image" src="https://github.com/user-attachments/assets/aa4e1f7c-1757-47bf-8074-ff074550437d" />

https://github.com/user-attachments/assets/97a143ff-7571-4c19-9cc3-7b8b0f645b63

   * updated to work with simple_gridlabd_example. Here are the step:

      We need 3 terminal: for each terminal:
      - `cd ~/NAV2/src`
      - `source install/setup.`

      Start NAV2 stack:
      -`ros2 launch vipnav launch_sim.launch.py`

      Run simple_gridlabd_example + ros core:
      -`bash ./cc_run_example.sh`

      Run waypoint publisher:
      -`bash ./cc_run_example.sh`

https://github.com/user-attachments/assets/ca05839c-7c82-428d-8151-dd9fd1d1a389

* Goal 2
   * Waiting on the raspberry pi.


### Mar 2 - Mar 8 2026
Goal 2: implement hardware interface between ROS2 and hardware controller
    - This week I'm planning on looking into Rust, starting by reading and following the Rust booK: https://doc.rust-lang.org/book/title-page.html
    - I'll also set up the raspberry pi in the meantime of learning Rust and C++

Progress
### Mar 9 - Mar 15
Setting up the Pi:
  - using instruction from here to ssh to the pi: https://github.com/cps-vip/raspi/wiki (used vscode remote desktop extension)

Problem I encountered:
  1) I couldn't access the internet 🤔
     - ping 8.8.8.8 work but ping google.com didn't so it a DNS problem
     - After digging around, Pi didn't have DNS server/config set up so it couldn't resolve any domain 
     - Fix: 

          - `sudo nano /etc/systemd/resolved.conf` write to resolved.conf file (Set: DNS=8.8.8.8 Set: FallbackDNS=1.1.1.1)
          - `sudo systemctl restart systemd-resolved`
  2) Didn't have serial permission 🙁
     - Fix: either use sudo before every cargo.... or `sudo usermod -a -G dialout $USER` to set current permission (need to reboot).

Raspberry Pi schematic:

<img width="800" height="600" alt="image" src="https://github.com/user-attachments/assets/98222ec1-0070-4ae2-b2ae-91f9ca896560" />

STM-32 Schematic:

<img width="1100" height="550" alt="image" src="https://github.com/user-attachments/assets/72e4732a-6fa0-48a3-a135-28650883e7b7" />

### April

After getting 2 raspberry pi with broken serial pins, I was able to get serial communication going using Rust:

<img width="2890" height="600" alt="Screenshot 2026-04-21 224640" src="https://github.com/user-attachments/assets/8b9f25db-803c-43cc-b15b-d769272aa86c" />


However, rclrs (community ros support for rust) was a lot worse than expect so I switch to C++. This picture show a velocity node that:
* Get Robot forward and rotational velocity from NAV2 via cmd/vel
* Calculate wheel velocity
* Send wheel command to STM32 via Serial communication

<img width="2048" height="600" alt="Untitled" src="https://github.com/user-attachments/assets/02ff1d37-5b0a-4df7-9029-0e5ae0e17038" />

