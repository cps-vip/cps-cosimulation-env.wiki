# 11/10-11/16
# 11/3-11/9
Successfully got the ros gz bridge to work and let the robot begin to move by having them speak with one another. 

# 10/27-11/2
I began implementing the ros gz-bridge into my environment in order to have ros get the robot to move into the gazebo environment. Ran into some issues in terms of which software I was using. Talked w/ Joeseph and resorted it out for next week 
![Screenshot 2024-12-04 at 10 04 50 PM](https://github.com/user-attachments/assets/35fb5980-b81b-463c-bc9c-44c8d99d4938)

# 10/19-10/26
-No Updates, Backpack stolen, reinstalled all software
# 10/11-10/18
I began messing around with the ROS robot in order to get more comfortable with moving it in any environment. Big midterm week so I wasn't able to get much done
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