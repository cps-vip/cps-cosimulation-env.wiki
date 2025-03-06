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
    * Install ROS2
        * Run: `docker run -p 6080:80 --shm-size=512m tiryoh/ros2-desktop-vnc:jazzy`
    * Run Docker with ROS2
        * Open docker and go to images tab. Run your docker through the play button
        * <img src="https://github.com/user-attachments/assets/29a4562d-392a-47f1-857c-a1962eee052d" width=600 height=300>
        * Type this in cmd: `docker run -p 6080:80 --shm-size=512m tiryoh/ros2-desktop-vnc:humble`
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




