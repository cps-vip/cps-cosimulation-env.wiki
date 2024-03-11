# Week 1
## 1/11/24 - Class Meeting
* Discussed basic power grid and cyber-physical system concepts
* Reviewed project structure and teams (ROS/HELICS and Device Modeling)
* Completed Welcome Survey to indicate preference for team assignment (I chose ROS/HELICS)
* Joined CPS Discord

# Week 2 
## 1/18/24 - Class Meeting
* Reviewed Kickoff Presentation requirements and assignment dates (1/25/24)
* Broke off into subteams and reviewed last semester's goals, progress, and major challenges --> main focus will be integrating ROS2 with HELICS, which I can use my HELICS background to help with
* Set a student-only weekly subteam meeting slot (Tuesdays at 3:30 pm in Klaus 1446) to discuss individual progress, exchange ideas, etc.
* Discussed the challenges of discrete time simulations with varying requirements (ie. ROS2 would run at the millisecond level vs. GridLab-D would run at the microsecond level)
* Reviewed components of HELICS co-simulation: PyPower, GAZEBO, ROS2, GridLab-D

## 1/19/24 - Individual
* Tested ability to work with ROS2 on my M1 Mac by installing/running the humble model: [https://github.com/Tiryoh/docker-ros2-desktop-vnc](https://github.com/Tiryoh/docker-ros2-desktop-vnc). I used `docker run -p 6080:80 --security-opt seccomp=unconfined --shm-size=512m tiryoh/ros2-desktop-vnc:humble` and the documentation on [https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debians.html](https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debians.html) to successfully run the talker/listener example
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/3f7eb0a9-cc90-428c-8d2a-a317da931426)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/752ed3d6-ded5-42f6-8047-8f7249e371d9)

# Week 3 
## 1/23/24 - Team Meeting
* Reviewed previous background research, presentation slides, midterm paper, and other notes to construct Kickoff Presentation
* Delegated presentation components based on status in the team (new vs. returning)
* Discussed semester timeline for tasking 
* Polled each person's knowledge of OOP, C++, HELICS, GridLab-D, etc. to begin dividing up tasking --> most people don't know C++, so there will be a slight learning curve
* Agreed to start the 22-hour ROS2 crash course with the goal of finishing it within 3 weeks before moving onto integration with HELICS

## 1/24/24 - Individual
* Researched line inspection robots and previous power line/robot work to curate the "Background Research" slide of the Kickoff Presentation --> found 2022 article about motion precision capabilities using inertial measurement unit
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/a19f45a0-c24e-4230-b417-c0c89e5df562)
* Rehearsed presentation part out loud 3 times

## 1/25/24 - Class Meeting
* Presented Kickoff Presentation (roughly 20 min.)
* Received feedback about better defining the significance of our work and the problem we're trying to solve at the beginning of the presentation (was just sprinkled in everyone's individual slides)

# Week 4
## 1/29/24 - Individual
* Began reading ROS2 documentation online about nodes, packages, client libraries, etc.
> * [https://ubuntu.com/tutorials/getting-started-with-ros-2#1-overview](https://ubuntu.com/tutorials/getting-started-with-ros-2#1-overview)
> * [https://www.udemy.com/course/ros2-for-beginners/?couponCode=JAN_24](https://www.udemy.com/course/ros2-for-beginners/?couponCode=JAN_24)

## 1/30/24 - Team Meeting
* Roadblock with original ROS2 course (40 euro paywall) --> looked for alternative sources of information
> * [https://www.youtube.com/watch?v=Gg25GfA456o](https://www.youtube.com/watch?v=Gg25GfA456o)
> * [https://www.youtube.com/playlist?list=PLK0b4e05LnzYNBzqXNm9vFD9YXWp6honJ](https://www.youtube.com/playlist?list=PLK0b4e05LnzYNBzqXNm9vFD9YXWp6honJ)
> * [https://foxglove.dev/blog/the-building-blocks-of-ros2](https://foxglove.dev/blog/the-building-blocks-of-ros2)
* Decided on using the official humble tutorial (https://docs.ros.org/en/humble/Tutorials.html)
* Goal is to have simple publisher/subscriber model by following the beginner client libraries section over the next two weeks

## 2/1/24 - Individual
* Began working through the official humble tutorial by reading about ROS2 background information, environment configuration, turtlesim, and rqt
* Sourced setup files for workspace, checked environment variables, and set domain ID by referencing [this documentation](https://docs.ros.org/en/humble/Concepts/Intermediate/About-Domain-ID.html)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/8f73113b-c5f9-4706-913d-248239bf4cf0)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/a50d0fd3-9899-4c1a-87e7-37f375d67fc9)

* Explored turtlesim by creating a turtlesim node with `ros2 run turtlesim turtlesim_node` and then manipulating the graphic with `ros2 run turtlesim turtle_teleop_key`

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/bc552a34-b1ed-4adf-bb4d-8cdb5698d806)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/999ba822-10b6-4091-bd21-f9733b73e8cf)
* Attempted to "spawn" the turtlesim service via rqt, but ran into roadblock with the GUI (not showing all service options)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/ffdab827-db5f-4926-9eed-ce689f40455d)
* Plan to raise issue with group during the next subteam meeting 

# Week 5
## 2/5/24 - Individual
* Continued working through humble tutorial by reading about remapping and nodes
* Explored remapping with turtlesim nodes by reviewing [documents/rules](https://design.ros2.org/articles/ros_command_line_arguments.html#name-remapping-rules) with regards to non-default parameter configuration, name reassignment, logging settings, and other custom node configurations

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/eedd0f98-4533-4df8-9845-e7bf1ca31b91)

* Refined understanding of nodes by reviewing additional document [here](https://docs.ros.org/en/humble/Concepts/Basic/About-Nodes.html) and [here](https://docs.ros.org/en/humble/Concepts/Basic/About-Client-Libraries.html)

## 2/6/24 - Individual
* Had brief check-in with team via Discord and agreed that there was no need for a formal meeting as everyone was working through the tutorial
* Continued working through humble tutorial by reading more about nodes and topics
* Reminded me of MQTT communication in which there are also publishers and subscribers to different threads
* Used `rqt_graph` to model communication between `turtlesim` and `teleop_turtle`

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/84a56630-caeb-46da-a4b1-939fb3056626)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/531e7b12-dd3d-4b87-ad61-06f746010362)

* Learned several new commands related to gathering more information about topics, publishers, and subscribers, which will be incredibly useful when debugging our own node networks in the future
> * ros2 topic echo <topic_name> (view the traffic being passed about the topic)
> * ros2 topic list -t (list all active topics with their type)
> * ros2 topic info <topic_name> (view type, publisher count, and subscriber count of topic)
> * ros2 interface show <msg_type> (breaks down the expected structure of sent/received data for that message type)
> * ros2 topic pub <topic_name> <msg_type> '<args>' (publish data to a topic directly from the command line)
> * ros2 topic hz <topic_name> (view rate of data transmission for topic)

Example of command-line publication (one time vs loop):
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/13981402-8369-44e0-8dd0-17855b430beb)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/d68b338a-8555-4420-bb8f-318754f2e381)

## 2/8/24 - Class Meeting
* Gave brief summary of my week's work during the team stand-up
* Continued working through humble tutorial by reading about services (call-response model), parameters, actions (client-service model), and logging
* Learned several new commands for making service calls and setting/ammending parameters
> * ros2 service call <service_name> <service_type> <arguments> (make a service call)
> * ros2 param get <node_name> <parameter_name> (view current value of a parameter)
> * ros2 param set <node_name> <parameter_name> <value> (set new value for a parameter)
> * ros2 param dump <node_name> (view all current parameter values)
> * ros2 param load <node_name> <parameter_file> (configure parameters from a file)

Example of command-line service call to clear the turtlesim window:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/904087de-25a8-492e-b6a6-1426036528c5)

Example of rqt_console displaying error messages:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/75081928-1a2b-4c35-83b1-d4cd33ad16e4)

Information about keyboard controls for teleop_turtle:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/8e3b3fc9-aee4-4643-b4cb-b77fe4211d95)

## 2/9/24 - Individual
* Continued working through humble tutorial by reading about launching multiple nodes from a single file
* Can write simple python/yaml/xml script:
```
# turtlesim/launch/multisim.launch.py

from launch import LaunchDescription
import launch_ros.actions

def generate_launch_description():
    return LaunchDescription([
        launch_ros.actions.Node(
            namespace= "turtlesim1", package='turtlesim', executable='turtlesim_node', output='screen'),
        launch_ros.actions.Node(
            namespace= "turtlesim2", package='turtlesim', executable='turtlesim_node', output='screen'),
    ])
```

and then run `ros2 launch turtlesim multisim.launch.py`

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/39260da3-21c4-41d6-aeff-b175997410b6)

# Week 6
## 2/13/24 - Team Meeting
* None of us finished the humble tutorial through the client libraries sections because of other class work loads --> agreed to move deadline for completing the tutorial to EOD Friday, 2/16/24
* We seem to have an idea on what sub teams we each want to be on so we will decide on Thursday during class since it is a group work day
* After we divide into subteams, we will spend some time doing research relevant to the paper
* We will begin working on our midterm paper next Tuesday, 2/20/24 and divide up the sections to finish it by Wednesday, 2/21/24
* To-Do:
> * continue working on humble tutorial by building packages, workspaces, and publishers/subscriber model
> * Note: make sure to run `source /opt/ros/humble/setup.bash` in the terminal if the Docker container restarts or else packages/builds won't go through
> ![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/58ae9fbd-a1d9-4eaf-b538-37e89cf894b4)

Other important notes about overlays:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/90a25380-f31e-4d47-877f-8318db1566ce)

Reference for publishers/subscribers: [https://docs.ros.org/en/humble/Tutorials/Beginner-Client-Libraries/Writing-A-Simple-Cpp-Publisher-And-Subscriber.html](https://docs.ros.org/en/humble/Tutorials/Beginner-Client-Libraries/Writing-A-Simple-Cpp-Publisher-And-Subscriber.html)

Demo of publisher/subscriber model with colcon sample package:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/327d9b78-2bd6-4e38-9262-b4503a7121be)

## 2/15/24 - Class Meeting
* Had full class standup to recap what we've done and what we're learning
* Had team meeting with Will to re-establish semester goals, subteam divisions, and specific robot simulation milestones
* Began discussing potential subteam assignments and corresponding paper sections ([planning document](https://docs.google.com/document/d/1cQEy5oKjeLAS_QxxomN7PL7i7qqpgHBGSyADpudrUpk/edit?usp=sharing))

* Milestones for Robot Simulation
> * complete introductory tutorials for TurtleBot ([link](https://learn.turtlebot.com/))
> * review fundamentals of nodes/publishers
> * complete TurtleBot simulations ("Seeing" the world and avoiding obstacles) 
> * Translating to real life
> * Develop metric for safety and implement in code

* Subteam Divisons
> * ROS2/HELICS integration
> * Substation environment + mission
> * mission and trajectory planning
> * nodes and sensors for TurtleBot

* To-Do:
> * finish humble tutorial by EOD Friday
> * begin TurtleBot tutorial and finish by EOW/EO2W next week
> * begin writing the "Introduction" section of the paper and finish by next Wednesday, 2/21/24

## 2/16/24 - Individual
* Finished up humble tutorial by building the simple service/client, creating custom msg/srv files, implementing custom interfaces, and using parameters
* Used a [vim cheat sheet](https://vim.rtorr.com/) to help me create and edit the appropriate cmake, xml, and cpp files

Reference for clients/servers: [https://docs.ros.org/en/humble/Tutorials/Beginner-Client-Libraries/Writing-A-Simple-Cpp-Service-And-Client.html](https://docs.ros.org/en/humble/Tutorials/Beginner-Client-Libraries/Writing-A-Simple-Cpp-Service-And-Client.html)

Demo of client/server model with sample package:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/73eaf6de-989b-49ec-afca-72c8e48aab1f)

Demo of custom msg and srv files with client/server model:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/83b93a6a-6997-4b44-8b5a-e26870464d42)

# Week 7
## 2/19/24 - Individual
* Began the VIP Peer Evaluation but could not complete it due to a submission error on Question 15
* Emailed vip@gatech.edu with a screenshot of the issue
* Revised the introduction section of the midterm paper using our [Kickoff presentation slides](https://docs.google.com/presentation/d/1wfKMIMarJHZlLdrHP2mIvXGuAuns_ht-SCO553caG4s/edit?usp=sharing) and [planning document](https://docs.google.com/document/d/1cQEy5oKjeLAS_QxxomN7PL7i7qqpgHBGSyADpudrUpk/edit?usp=sharing) to better align with our vision for this semester
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/0cbf546a-c9be-4a98-abd0-6d4da70209ff)
* Reviewed the rubric for the paper to ensure that my section meets all of the criteria
* Began reviewing the [turtlebot introduction](https://learn.turtlebot.com/) we had agreed on during our class meeting, but it appears to have been written in February 2015. Given that the distribution of ROS and Ubuntu required for the tutorial (indigo and 14.04 LTS), I believe it is best that we pivot and find something more recent. I will raise this with the rest of the group during tomorrow's team meeting. I have found several other tutorials that we could reference instead:
> * [https://emanual.robotis.com/docs/en/platform/turtlebot3/quick-start/](https://emanual.robotis.com/docs/en/platform/turtlebot3/quick-start/)
> * [https://ros2-industrial-workshop.readthedocs.io/en/latest/_source/navigation/ROS2-Turtlebot.html](https://ros2-industrial-workshop.readthedocs.io/en/latest/_source/navigation/ROS2-Turtlebot.html)
> * [https://turtlebot.github.io/turtlebot4-user-manual/](https://turtlebot.github.io/turtlebot4-user-manual/)
> * [https://www.youtube.com/watch?v=TUh6Fx2iOdg](https://www.youtube.com/watch?v=TUh6Fx2iOdg)

## 2/20/24 - Team Meeting
* Other group members encountered issues with running the TurtleBot tutorial with Ubuntu 22.04 LTS
* There are only tutorials with indigo (deprecated) and foxy
* Found a list of TurtleBot resources: [https://robots.ros.org/turtlebot3/](https://robots.ros.org/turtlebot3/)
* Plan for midterm presentation: split off into the ROS2/HELICS integration and physical environment teams to start building custom federate (this is the biggest obstacle)
* Reviewed assigned sections and agreed to finish midterm paper by tomorrow at 6:00 pm
* To-Do: Reach out to HELICS developers at LLNL to ask about ROS integrations

## 2/22/24 - Class Meeting
* Did quick class standup to go over our current progress 
* Worked with Will to debug an error with a link library by deleting the build directory from the ros2 workspace (the Docker container already builds it), which got the publisher/subscriber example to run
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/8679611b-6f36-4ec7-b08c-4f1e48bcdc93)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/2036ac3d-22c9-4038-a75f-dba455cd9be2)
* To-Do: Start brainstorming for midterm presentation (due next Wednesday!)

# Week 8
## 2/27/24 - Team Meeting
* Reviewed feedback from Kickoff Presentation and assigned roles for everyone in the IPR1 Presentation
* Made a copy of the Kickoff Presentation slide deck and added/modified slides to fit the IPR1 rubric (referred to the midterm report notes)
* Reworked the introduction slides to ensure we start with a high-level overview of the problem statement (this was our biggest piece of feedback last time)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/5b175aeb-5ba9-4c2c-95af-3840de3a6e0c)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/e7d62170-b507-4c07-994d-c3d2dadf164c)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/48ebe275-6096-4aa7-8f97-90e7a512c326)
* To-Do: Outline and practice talking points for introduction slides 

## 2/28/24 - Individual
* Reviewed the introduction I wrote in the midterm paper to compose my talking points for the slides in the IPR1 presentation
* Checked with team on Discord to ensure that everyone finished their slides and that we submitted on time

## 2/29/24 - Class Meeting
* Presented our IPR1 slides to Will, Sam, and the Device Modeling team
* Received great feedback about our new introduction
* Were advised to modify one of our end-of-semester goals to just hooking up a sensor to the TurtleBot and getting temperature/magnetic field readings instead of a full robotic arm

# Week 9
## 3/4/24 - Individual
* Began looking into HELICS source code and [developer guide](https://docs.helics.org/en/latest/Public_API.html) to find a way of integrating it with a ROS2 publisher/subscriber
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/8fdef228-ee78-4ccc-b9f0-0e8a8e2d8c30)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/f6c886ec-6991-42dc-ab5f-9ec19fab109d)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/67799193/4cba5d44-8bef-42d2-97c7-981c9a88269e)

* To-Do:
* Talk to Safiy and other team members that were part of CPS last semester to locate existing code/resources

## 3/7/24 - Class Meeting
* Will and Sam walked us through a cyber--physical system education activity that involved parsing through a packet capture file in Wireshark and identifying what the network traffic could be indicative of
* Deduced based on ARP, DHCP, SMTP, IGMP, and communication patterns that there was a network of ublox robots communicating with at least one HMI
* Talked to Safiy, who said to reference HELICS public API documentation and try to embed those headers into a basic "Hello, World" type publisher/subscriber in ROS2