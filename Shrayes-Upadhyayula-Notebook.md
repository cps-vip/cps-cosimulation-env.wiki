# 1/23-1/30

# 1/15-1/22
Presentation week! Met up w/ the group and consolidated slides. Still presented the Ros GZ bridge one as part of the presentation. Otherwise, didn't do much. Cleaned up last semester's notebook so that the Ros GZ bridge install is easier to install. 

# 11/10-11/16
I'm still having my error persist when I try and launch one of the ros-gazebo packages due to weird placement of the CMAKE directly. Lots of debuging and unix nudging hasn't yielded anything valuable. Will continue to look at. 

![Screenshot 2024-12-04 at 11 06 15 PM](https://github.com/user-attachments/assets/164f2054-3167-49a8-b62c-e07949363358)

# 11/3-11/9
Successfully got the ros gz bridge to work and let the robot begin to move by having them speak with one another. 
![rosgz](https://github.com/user-attachments/assets/c30c1b0e-7604-4141-a00a-0d6049b58a7f)

Step 1: In terminal 1, run: sudo apt install ros-humble-ros-gz-bridge,
source your files by running: 
source /opt/ros/humble/setup.bash
source /usr/share/gazebo/setup.sh
then run

gz sim empty.sdf to open an empty world in gazebo

Step 2: In Terminal 2, run something like 

ros2 run ros_gz_bridge parameter_bridge /scan@sensor_msgs/msg/LaserScan@gz.msgs.LaserScan, but you can replace the topic type, ROS msg, and GZ message, for whatever is appropriate for your work
![test](https://github.com/user-attachments/assets/d138ce1b-9576-4340-ae26-dd5289e107ed)

I attempted to build a robot from the gazebo tutorial here but had no dice.

![Screenshot 2024-12-04 at 10 39 36 PM](https://github.com/user-attachments/assets/1fb06244-14a2-4c65-9f58-22a87da1e410)

# 10/27-11/2
I began implementing the ros gz-bridge into my environment in order to have ros get the robot to move into the gazebo environment. Ran into some issues in terms of which software I was using. Talked w/ Joeseph and resorted it out for next week 
![Screenshot 2024-12-04 at 10 04 50 PM](https://github.com/user-attachments/assets/35fb5980-b81b-463c-bc9c-44c8d99d4938)

[
](https://gazebosim.org/docs/harmonic/ros_installation/) I was following this but went through the wrong image. 

I did successfully launch Gazeboo using Ros though, they weren't connected
![Screenshot 2024-12-04 at 10 24 10 PM](https://github.com/user-attachments/assets/4abe19e4-d725-4d15-946e-851d93ab95bf)

# 10/19-10/26
-No Updates, Backpack stolen, reinstalled all software
# 10/11-10/18
I began messing around with the Turtle robot in order to get more comfortable with moving it in any environment. Big midterm week so I wasn't able to get much done
# 10/3-10/10
I completed all of the ROS CLI tutorials and am planning on moving to the intermediate tutorials/working more closley with Joeseph on ROS/Gazebo integrations. 

<img width="1459" alt="Screenshot 2024-10-10 at 2 26 20 PM" src="https://github.com/user-attachments/assets/2e58d552-a80c-4d0a-8957-4e336626f8ad">


# 9/27-10/2



# 9/19-9/26

I began by installing ROS2 Docker Image at  https://hub.docker.com/r/tiryoh/ros2-desktop-vnc since I'm using an M3 Macbook. 

I ran these commands under Joeseph's instructions to do so: 

`docker pull tiryoh/ros2-desktop-vnc:humble-20240114T0416

docker run -p 6080:80 --security-opt seccomp=unconfined --shm-size=512m tiryoh/ros2-desktop-vnc:humble-20240114T0416`

Inside the server, I followed the steps of the ROS 2 Humble installation guide for Ubuntu (Debian packages): https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debs.html

I'm hoping to complete ROS tutorials for the next couple days so that I can assist Joeseph in ROS/Gazebo integration.