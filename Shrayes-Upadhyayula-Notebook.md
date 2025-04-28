
#  4/8-4/15
Worked on presentation
-consolidated all security slides so that they're officially under SROS. 
#  4/1-4/8
Big SROS breakthrough - here's the official guide to installing SROS onto our machine 
hard” session. Works on my MacBook Pro + Docker Desktop; same flow will run on any host that has normal Docker privileges.)

1. Install / sanity-check Docker on the host
bash
Copy
docker --version            # already had Docker Desktop, so skipped apt-install
docker run hello-world      # sanity check – prints the happy whale message
2. Clone the team repo & switch to SSH remote
bash
Copy
git clone git@github.com:cps-vip/gazebo-physical-env.git
cd gazebo-physical-env
git remote set-url origin git@github.com:cps-vip/gazebo-physical-env.git   # HTTPS → SSH
(SSH key was already in ~/.ssh/id_ed25519, added the pub key to GitHub → Settings → SSH keys.)

3. Drop a Dockerfile in the repo root
Dockerfile
Copy
# ROS 2 Humble (Ubuntu 22.04)
FROM ros:humble

# add SROS2 + demo nodes for quick tests
RUN apt-get update && apt-get install -y --no-install-recommends \
      ros-humble-sros2 \
      ros-humble-demo-nodes-cpp \
    && rm -rf /var/lib/apt/lists/*

# always source ROS inside a bash shell
SHELL ["/bin/bash", "-c"]
RUN echo "source /opt/ros/humble/setup.bash" >> /root/.bashrc

# copy project code
WORKDIR /root/ros-ws
COPY . /root/ros-ws

# build any local packages (colcon tolerates empty src/)
RUN . /opt/ros/humble/setup.bash && colcon build --symlink-install || echo "no build"

CMD ["/bin/bash"]
Build it:

bash
Copy
docker build -t gazebo-humble-sros .
4. Fire up the container
bash
Copy
docker run -it --name sros_box gazebo-humble-sros bash
Inside:

bash
Copy
source /opt/ros/humble/setup.bash
ros2 security --help        # confirms sros2 CLI is present
5. One-time keystore + enclaves
bash
Copy
ros2 security create_keystore /root/keystores/demo_keys

# every node gets its own absolute enclave
ros2 security create_enclave /root/keystores/demo_keys /talker
ros2 security create_enclave /root/keystores/demo_keys /listener
6. Environment vars for secure-only mode
bash
Copy
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
export ROS_SECURITY_KEYSTORE=/root/keystores/demo_keys
I tossed those three lines into ~/.bashrc inside the container for convenience.

7. Quick smoke test — talker / listener
Shell 1 (still inside sros_box):

bash
Copy
ros2 run demo_nodes_cpp talker   --ros-args --enclave /talker
Shell 2 (new terminal → docker exec -it sros_box bash):

bash
Copy
source /opt/ros/humble/setup.bash
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
export ROS_SECURITY_KEYSTORE=/root/keystores/demo_keys
ros2 run demo_nodes_cpp listener --ros-args --enclave /listener
Listener happily dumps “I heard ‘Hello World’ on /chatter” → proof that DDS traffic is encrypted/authenticated.
Take away the --enclave flag or the env-vars and comms die as expected.

8. Commit + push (SSH)
bash
Copy
git add Dockerfile
git commit -m "Dockerfile: ROS 2 Humble + SROS2 + demo nodes"
git push origin main          # uses my SSH key – no PAT needed
(If write perms ever scream 403, fork → PR, or ask the org owner to add me as collaborator.)


#  3/25-4/1
#  3/18-3/25
Spring Break - no updates. 
#  3/11-3/18
Hell week w/ finals - no updates. 
#  3/4-3/11
Troubleshooting w/ Fast & Cyclone DDS. Had been using Fast DDS which led to some issues. 
#  2/25-3/4
I spent this week troubleshooting and configuring Wireshark to capture ROS 2 traffic. Here’s a summary of what happened:

Permission Issues and wireshark Group

Initially, Wireshark didn’t show standard network interfaces (eth0, wlan0, lo). We discovered the user needed to be in the wireshark group, so we ran:
sudo usermod -aG wireshark ubuntu
newgrp wireshark

Then we had to set permissions on dumpcap so non-root users can capture packets:
sudo chown root:wireshark /usr/bin/dumpcap
sudo chmod 4750 /usr/bin/dumpcap

Verified permissions with:
ls -l /usr/bin/dumpcap

After these changes, Wireshark could display network interfaces properly.

Checking Network Interfaces

Found the containerized environment interface named eth0@if26. 
Ran: ip link show

Confirmed it’s assigned an IP address: ip addr show eth0

Next, installed tshark to test interface detection:
sudo apt update
sudo apt install tshark

Next, captured Capturing ROS 2 Traffic
ROS 2 uses UDP ports 7400 (discovery) and 7401-7500 (data). In Wireshark, we used filters:
# Discovery only
udp.port == 7400

# Data only
udp.port >= 7401 && udp.port <= 7500

# All ROS 2 traffic
udp.port >= 7400 && udp.port <= 7500
Verified that discovery packets appear with destination IP 239.255.0.1 on port 7400.

Data packets are shown in the range 7401-7500, containing RTPS (Real-Time Publish-Subscribe) data.

Wireshark Capture Options

Selected eth0@if26 (and lo if needed) in Capture → Options....

Enabled Promiscuous Mode to capture all traffic.

Used Follow → UDP Stream in Wireshark to view packet sequences.

Outcome
<img width="1219" alt="Screenshot 2025-02-20 at 5 07 48 PM" src="https://github.com/user-attachments/assets/027382a1-6f04-4446-a19d-0f3bd91bcf25" />

# 2/11-2/18

SROS (Secure ROS): A set of ROS 2 security features that leverages DDS-Security to ensure authentication, access control, and encryption.
DDS Security:
Uses Public Key Infrastructure (PKI) to authenticate ROS nodes.
Enforces access control policies, so only authorized topics, publishers, and subscribers can communicate.
Galois Counter Mode (AES-GCM):
The default encryption algorithm in SROS.
Provides both encryption and authentication (ensuring data integrity).
Critical for protecting data in motion, especially for sensitive robotics applications.


# 1/23-1/30
I fixed my install issue of Ros GZ bridge from my previous semester. Turns out according to this reddit thread: https://www.reddit.com/r/ROS/comments/16wc472/unable_to_install_gazeboros_and_its_plugins_on/
"If you installed using sudo apt-get install ros-humble-ros-gz, the version that would have got installed is Gazebo Fortress. This version can't opened with either gz or gazebo. You need to use 'ign gazebo' instead."

I then followed the install instructions listed here: 
https://docs.ros.org/en/humble/Tutorials/Advanced/Simulators/Gazebo/Gazebo.html
In Terminal 1: 
Run to launch Gazebo: 

ign gazebo -v 4 -r visualize_lidar.sdf

In Terminal 2:
_Install Ros GZ Bridge Package_

sudo apt-get install ros-humble-ros-ign-bridge

_Launch bridge from ROS to Gazebo_

source /opt/ros/humble/setup.bash

ros2 run ros_gz_bridge parameter_bridge /model/vehicle_blue/cmd_vel@geometry_msgs/msg/Twist]ignition.msgs.Twist

<img width="1266" alt="Screenshot 2025-01-30 at 3 05 01 PM" src="https://github.com/user-attachments/assets/3a66dd6c-b7ed-4255-9a83-25acb97ec9e0" />

In Terminal 3: 
_Install Twist Package_

sudo apt-get install ros-humble-teleop-twist-keyboard

_Send command using ros2 topic pub_

ros2 topic pub /model/vehicle_blue/cmd_vel geometry_msgs/Twist "linear: { x: 0.1 }"

I'll look more into the visualizing lidar data later

_Lookin at Jazzy_

Jazzy docker pull: docker pull tiryoh/ros2-desktop-vnc:jazzy

_Added a new port for jazzy impage_

docker run -d --name upbeat_hypatia -p 6080:6080 tiryoh/ros2-desktop-vnc:latest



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