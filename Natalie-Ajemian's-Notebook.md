# **Fall 2024 Notebook**

## Week 1 (8/19 - 8/23)
* 1st meeting on Thursday, 8/22
    * Introduction to team; joined the Discord Server and completed the welcome quiz
    * Learned basics about power grid and maintenance
* Individual time
    * Read through syllabus; added important dates to calendar

## Week 2 (8/26 - 8/30)
* 2nd meeting on Thursday, 8/29
    * Joined the ROS/HELICS sub-team, chose extra meeting date (Mondays, 1pm)
    * Introduction to kick-off presentation requirements
    * Learned more about specific tasks within ROS/HELICS team
        * ROS (robot operating system simulator)
        * HELICS (program that coordinates and interfaces other simulation programs)
        * Gridlab D (physics simulator)
        * Gazebo (physical visualization simulator)
* Individual time
    * Read Spring 2024 Final IEEE Paper and past Kick-off slides

## Week 3 (9/2 - 9/6)
* 3rd meeting on Thursday, 9/5
    * Presented introduction and conclusion slides during [Kickoff Presentation](https://docs.google.com/presentation/d/1ZTrLjB1diTXKCm7CsQpv6eVqFbjgd2f4FLk3aZiQjiE/edit?usp=sharing)
    * Watched Device Modeling Sub-team Kickoff presentation
* Individual time
    * Joined team's GitHub
    * Created Notebook in GitHub
    * Picked slides to present and edited for clarity
    * Chose to help Isabella with adding Node/Sensors to robot

## Week 4 (9/9 - 9/13)
* 1st sub-team meeting on Monday, 9/9
    * Node/Sensors TODO:\
        * [x] Highlight sensors of relevance\
        &nbsp;&nbsp;&nbsp;&nbsp;- Research current sensors that substations use\
        &nbsp;&nbsp;&nbsp;&nbsp;- Find available data on these\
        * [x] Check if these sensors are offered as ROS packages
* Individual time
    * Researched with Isabella what sensors could be added to ROS2
        * [Placed our notes here](https://docs.google.com/document/d/1qahLI94dMqfTStKbR0jQHLw6i1UoKdbhupvES3_hNEk/edit)
    * [This specifically looked promising](https://github.com/NMBURobotics/ros2_full_sensor_suite?tab=readme-ov-file)

## Week 5 (9/16-9/20)
* 2nd sub-team meeting on Monday, 9/16
    * Updated team on what packages could be added (mostly the full sensor suite)
    * [x] TODO: Pick sensors to focus on this semester
* 5th meeting on Thursday, 9/19!
    * Received feedback from instructors on which sensors to use; will focus on LIDAR and IMU this semester
    * Learned how to access the Virtual Machine via web browser by following Joseph Masson's Notebook Appendix
        * Installed ROS2 Desktop VM (humble) with [this tutorial](https://hub.docker.com/r/tiryoh/ros2-desktop-vnc)
        * Note: It turns out that I downloaded the wrong VM because I used the command `docker run -p 6080:80 --shm-size=512m tiryoh/ros2-desktop-vnc:foxy`. Instead, I should've been using `docker run -p 6080:80 --shm-size=512m tiryoh/ros2-desktop-vnc:humble`.
* Individual time
    * Worked through getting set up with the VM\
    ![](https://drive.google.com/uc?export=view&id=1oVwuBifsmHGxn5b8QGz-frfhm2otf2ok)
        * Installed ROS2 Humble with [this tutorial](https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debs.html)
        * Note: Originally had an issue when doing the desktop install of humble with `sudo apt install ros-humble-desktop` where the VM couldn't find the necessary files. It turns out that I was using the incorrect VM. This was fixed by downloading the correct VM (I did `docker pull tiryoh/ros2-desktop-vnc:humble`) and running that.
        * Note: The process of downloading these VMs was very slow on my computer :(

## Week 6 (9/23-9/27)
* 3rd sub-team meeting on Monday, 9/23
    * Updated team that we'll be focusing on adding LIDAR and IMU sensors this semester
    * [ ] TODO: Download Gazebo
    * [ ] TODO: Learn how to use ROS2, Gazebo, and how to add sensors.
* 6th meeting on Thursday, 9/26
    * Meeting was virtual due to Hurricane Helene.
    * [ ] TODO: Read last semester's midterm paper to understand what it should look like

