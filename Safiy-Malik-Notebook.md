# Entry 1 - 9/20/2023<br>
## HELICS Installation on Ubuntu
Installed HELICS on Ubuntu by building from source. In order to access and run HELICS examples, the BUILD_EXAMPLE option should be set to ON using the cmake GUI during build steps outlined [here](https://docs.helics.org/en/latest/user-guide/installation/linux.html)<br>
Running it gave this output:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/d6e4ae22-016f-401b-90f5-80efc6b3457f)
I do not understand what it means yet.<br/>
## Realized I had to follow the cps-cosimulation instructions<br/>
Proceeded by following the instructions to install nix and set up the environment on my Windows Subsystem for Linux Ubuntu<br/>
Ran into libstdc++.so.6 error when running the gridlab example.
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/49ab4c13-41f1-49af-ad2c-6e04709f77e3)
After applying a temporary fix by using
```
shellHook = ''
    # fixes libstdc++ issues and libgl.so issues
    LD_LIBRARY_PATH=${stdenv.cc.cc.lib}/lib/
  ''
```
<br>
I received this error:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/1ca1e0f0-6783-44a9-9c21-8110dc514681)
After checking online, I came up with the following fix that involves adding the path for both libraries to LD_LIBRARY_PATH and importing the zlib package for nix. <br/>

```
in {
        devShells.default = pkgs.mkShell {

          shellHook = ''
            source $(realpath ./.)/nix-shell-setup.bash
          '';

          buildInputs = with pkgs; [
            # C/C++ build utils
            gnumake
            (cmake.override {
              uiToolkits = [ "ncurses" ];
            })
            extra-cmake-modules

            boost
            czmq
            ncurses
            zlib
            poetry
            python310
          ];

          LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.zlib.outPath}/lib";

        };
      }
```
<br/>
Now the simulation worked but this error came up:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/eeb6ad54-1bc2-4c1e-9c5f-d36f37b5d634)
Simply performed 
```
mkdir results
``` 
to fix it. <br/>
Now the example functions correctly:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/e3b8435f-afd5-4933-b94d-b9d64016492f)

# Entry 2 - 9/32/2023
## Research on how to integrate ROS and HELICS
HELICS contains a variety of [ways](https://docs.helics.org/en/latest/user-guide/advanced_topics/CoreTypes.html) to allow simulations to communicate with each other. One of them is [MPI](https://www.techtarget.com/searchenterprisedesktop/definition/message-passing-interface-MPI) which is typically used to pass messages between nodes in a parallel computing system but in this case could pass messages between federates. ROS also contains an [mpi](http://wiki.ros.org/mpi) package, however, there is almost no documentation. A ROS user posted this:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/09e7d3fa-f35f-4e62-b9c2-77d15930d2ec)  
It seems like I will have to analyze the ROS / Gazebo program source code and see where I can use the HELICS API for message passing.

# Entry 3 - 9/30/2023<br/>
## Research on simulations for our ROS robot
Had a session where we mapped out important questions for our research and attempted to visualize how our simulation would co-exist with HELICS and gridlab-d. We created a map drawing links between each simulation within the co-simulation and how they would react.
We switched from a brachiating robot to line robot due to impracticality of the former. Decided to simulate a ROS Turtlebot using Gazebo to understand our robot's simulation environment using this [tutorial](https://ubuntu.com/blog/simulate-the-turtlebot3)  
# Entry 4 - 10/2/2023<br>
## Creating a working ROS simulation
I initially installed ROS and Gazebo directly within my WSL Ubuntu environment but due to a forced exit of Gazebo, the installation broke and the turtlebot was no longer being loaded into the simulation. So I decided to run in an LXD container instead.  
The first step was installing the container on my WSL Ubuntu environment. I used the commands:
```
sudo apt install lxd-installer
sudo snap install lxd
```
<br>
The next step was setup. I created ROS profile for LXD from this [link](https://ubuntu.com/blog/installing-ros-in-lxd). Then I followed the rest of the instructions from this [link](https://ubuntu.com/blog/simulate-the-turtlebot3). However, I was unable to download the ROS package from the repositories as the container could not connect to the internet.
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/cc98e8db-5c67-4f54-9ebb-56f9738c245c)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/9b0108e4-a7f1-46a4-b5b2-848a932f230a)
So I decided to stick with installing everything directly to my WSL Ubuntu instance. This [link](https://ubuntu.com/blog/simulate-the-turtlebot3) works, however do not use LXD. Also, ros-foxy does not seem to be available anymore, so replace 'foxy' with 'humble' in all commands. The turtlebot now runs successfully.
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/02f5509b-25dc-48c1-b01d-587c00f19b49)  
Now I need to consider how to provide an instance of Ubuntu with ROS to my teammates, especially those who have ROS. For that, I am looking intoto a cloud-based solution such as AWS or GCP, which my teammates can use VNC to access.

# Entry 5 - 10/4/2023<br>
## Deciding an MVP
As we had decided upon a line robot, we created an MVP based on it. The final MVP would be a simulated line robot with the functionality to work with one piece of substation equipment - a current transformer.
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/87daf371-67c1-48f3-a24b-e89972788c2f)  
We also found real examples of CT failures and their impacts in the Mexico grid system, which we used to create a convincing argument for our IPR presentation. Here is the [IEEE paper](https://ieeexplore.ieee.org/document/4570321)  
We realized that it would be a higher priority to implement inspection and repair functionalities rather than movement mechanisms first so we're going with a Turtlebot that will interact with the relevant equipment placed on the ground (e.g. an overhead line placed on the ground), mimicking our actual line robot.  

# Entry 6 - 10/11/2023<br>
## Understanding HELICS
I am working on understanding HELICS through the simple gridlab-d example. I am using the [HELICS documentation.](https://docs.helics.org/en/latest/user-guide/fundamental_topics/fundamental_topics_index.html) It deals with federates, which are instances of the simulation that model an object or group of object. Value federates are used to models physics of a system and interface with the federation using publications and subscriptions. In the example, distribution has a value federate as follows:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/04758d64-c41e-4034-a4cd-14d0868c397d)  
Publications are an interface that allows the federate to broadcast data without specifying a recipient. Subscriptions allow the federate to receive data from a specific source. In the distribution federate the publications are Total Load, CurrentA, CurrentB and CurrentC. The subscription is the Transmission voltage. Tranmission and Relay also rely on value federates. [The HELICS documentation on value federates](https://docs.helics.org/en/latest/user-guide/fundamental_topics/value_federates.html) is a great resource to understand the cps-cosimulation example.  
# Entry 7 - 10/17/2023<br>
## Understanding Grid-lab D
Took time to learn about Grid-lab D, which helped develop an idea of how it would play into our ROS-HELICS-GRIDLAB co-simulation. Grid-lab D relies on a .glm file to define all the objects in its simulation and their properties. These include transformers, overhead lines and meters. It can also accurately simulate consumers of electricity such as pool pumps, water heaters, office lighting and street lights. Weather can also be simulated This all combined allows for an accurate simulation.  
Overhead line:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/35682e2d-a79e-4bfa-950a-66372130914a)  
Transformer:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/95dcfec1-c091-4b18-a755-cbe567fd4592)  
Meter:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/5b11dd0a-8d23-49de-8dd2-8f57c6852b60)  
Weather:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/7dd4145b-1991-4e78-b6bb-8acfb4c90d66)  
Office lights:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/4c47469d-4e96-4e15-847f-f935f6f55a8d)  
Gridlab D contains a definition for the HELICS integration too and uses a json file to define the federates.  
Helics definition in GLM:        
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/dff70d86-0ee4-48bf-90e0-b12294c5c6cf)  
HELICS JSON:      
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/d281f187-8587-4870-ba69-409199fb9597)  
# Entry 8 - 10/22/2023<br>
## ROS Breakdown
We discovered a tutorial that allowed us to create a basic MVP on ROS and provided a breakdown of the components and files used to make the robot. Here is the tutorial: <https://bunchofcoders.github.io/basic_bocbot/>  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/0e59a68e-8681-480e-b4f3-dabd21354959)  
We also discovered a course of ROS basics that had a built in IDE to develop and run robot simulations on the browser. Link here: <https://www.theconstructsim.com/the-ros-development-studio-by-the-construct/>  
# Entry 9 - 10/25/2023<br>
## A basic MVP
Using the ROS breakdown tutorial, we constructed what would be our MVP, with some minor changes such as the robot name and some other definitions. We managed to operate it with a teleop keyboard plugin for ROS.  
![mvp1](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/f14b739e-1f45-4712-bcd8-8ac26d5cec55)
![mvp2](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/62743f3b-70c1-4ad9-830a-9a6d005e27ed)
![teleop](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/1ecd2f50-743a-4d1f-8aa7-ddbd7b27d804)  

# Entry 10 - 11/3/2023<br>
## Setting up a GCP VM
To allow Mac users to run Gridlab-D without issues and allow for support for ROS, we decided to use a cloud VM based on Google Cloud Compute Engine to run Ubuntu instead of VMware Fusion as it was paid on Mac and we could not obtain a license. We used Ubuntu 22.04 LTS and installed ROS Humble and the simple gridlab d example on it. Access was given through SSH to the entire team via SSH keys.  
# Entry 11 - 11/10/2023<br>
## Setting up VNC
For Gazebo to work we used VNC to connect to the GUI of the cloud VM. We followed this tutorial: <https://www.digitalocean.com/community/tutorials/how-to-install-and-configure-vnc-on-ubuntu-22-04>. One drawback with this implementation was that there was a single session for VNC, i.e. everyone would see and control the same thing.  
# Entry 12 - 11/15/2023<br>
## Errors on VM and alternatives found
After the team installed ROS (Rolling and Humble) and the simple gridlab d example on the VM, we were no longer able to SSH into the VM. We assumed the keys had expired but even the in-browser SSH was not working. Here was the error:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/9e6e6cf3-8cea-44fb-a260-f1fbf6ceb8f3)  
Even after creating new keys, it did not work. Some sources hinted at a full hard disk causing the issue. Upon inspection of the disk usage, this was confirmed. So we then reset the VM entirely, reinstalling Ubuntu.  
This was a temporary fix, however, so we reached out to the instructor to set us up with a more powerful VM. We got SSH access, however VNC was not installed. We were suggested to use X-forwarding to run Gazebo. However, it crashed before starting. Using Indirect GLX seems to be a possible solution, although we have not tried it yet.  
# Entry 13 - 11/23/2023<br>
## Robot Arm
I decided to research robot arms for the MVP when I found two examples: <https://github.com/dvalenciar/robotic_arm_environment> and <https://github.com/UniversalRobots/Universal_Robots_ROS2_Gazebo_Simulation>. For the former, the arm would be controllable and look like this:  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/5758f5a9-449c-4bcd-ba9f-ef6b66b8d850)
However, they do not have support for Humble, with one supporting Foxy and the other supporting Galactic and Rolling. Porting these to Humble or switching versions for everything seems to be most viable.
# Entry 14 - 11/27/2023<br>
I found a potential version of a ROS arm that could be used, however it is a rudimentary implementation and we would have to add a claw or gripper to hold and modify objects. The tutorial is here <https://gazebosim.org/docs/harmonic/ros2_interop>  
It will look like this (image from site):  
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/e127d731-8764-4dab-960c-a0d8de3c10fb)
We are yet to implement it.

# Entry 15

On the first meeting we created a roadmap for progress this semester, especially the ROS/HELICS integration. We found a ROS tutorial system that had a built in sandbox environment and IDE we could use. It was a 22 hour course which we decided to span over 4 weeks based on the credit hours everyone took for the course. Here is the link: <https://app.theconstruct.ai/courses/61/>. 

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/f0ba07c9-b838-4c29-9bec-f0877dbbdbed)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/ec099658-6e5c-4799-94ac-e521e2549ff6)

# Entry 16

We soon discovered that this tutorial had a paywall that came in between and therefore was not feasible for all members to participate in without self funding. Therefore we decided to pivot to the official ROS2 documentation. We chose the Humble distro tutorial. Again we would span it over several weeks. Link: <https://docs.ros.org/en/humble/Tutorials.html>

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/2c6b834c-891e-476d-ba0b-a932cb3f2ffa)

Here is our initial target content to cover. It is enough to gain coding knowledge to figure out a rudimentary ROS/HELICS integration.

# Entry 15

Understood the necessary environment variables for ROS in my WSL terminal. ROS_VERSION is set to 2, ROS_PYTHON_VERSION is set to 3 and ROS_DISTRO is set to humble. I also learned ROS communication is not limited to [[localhost](http://localhost/)](http://localhost) and can occur over local network. The environment variable ROS_LOCALHOST_ONLY controls this.

# Entry 16

Learned how to install turtlesim, a lightweight simulator to learn ROS2. Here is how I installed it:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/b8c50a8b-86af-44fa-ab98-58850f8193b3/Untitled.png)

[]()

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/daf927e9-72f8-4e8c-b8f6-8327dc3b3a78/Untitled.png)

We control it using a teleop keyboard:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/26b7ae32-eafb-41f8-8670-1d68db2026b6/Untitled.png)

We can also see nodes and their associated services, topics and actions.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/548b65dd-02d3-42e8-8201-23252e7f6364/Untitled.png)

But what are nodes, topics, and services?

At this stage the tutorial does not expand upon them but we used rqt to call some services and interact with turtlesim_node.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/d40ba7a9-af03-4f26-a965-218c237370e9/Untitled.png)

rqt is a GUI application where we navigate to Plugins > Services > Service Caller. From this, services seem like commands. We run /spawn which spawns a new turtle.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/2853c70f-98b0-4b91-aabf-ddf1b2febe03/Untitled.png)

We can see parameters, the name must be different from the original turtle. We click call to run it.

However, if we want to use the teleop keyboard for this turtle, we must remap the cmd_vel topic. Topics appear to be variables from what we have seen. We run 

```jsx
ros2 run turtlesim turtle_teleop_key --ros-args --remap turtle1/cmd_vel:=turtle2/cmd_vel
```

# Entry 17

ROS2 has a key concept called a ROS graph, which is a network of ROS2 elements simultaneous processing data. Here is what it looks like in the tutorial:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/bec6f2e4-7cd1-450a-9c0f-f59cbfc79693/Untitled.png)

Nodes are responsible for a singular purpose and can send/receive data from other nodes via topics, services, actions, or parameters. When we run turtlesim_node and turtle_teleop_key, we get two nodes: “/turtlesim” and “/teleop turtle”. We can view them using “ros2 node list”.

There is a concept of remapping that allows us to reassign default node properties to our own values. Previous we remapped cmd_vel topic in turtle_teleop_key.

To see node information we run “ros2 node info /turtlesim”

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/ebc6e2f4-2b00-4cf0-a998-6caac4498619/Untitled.png)

This provides all ROS graph connections interacting with the node.

# Entry 18

We saw in the previous entry the diagram in which there are nodes connected to each other. Some of these connections had topics. Topics are essentially a means for nodes to exchange messages, by either publishing data to a topic or subscribing to data from a topic. We can see the topics by running the command rqt_graph.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/f7b674a6-522f-40df-ac80-748592ac175b/Untitled.png)

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/c7e29bf4-0f8c-470f-84d9-c83bc87b017e/Untitled.png)

The topics are in rectangles. Topics carry messages and can be published to and subscribed from. For example, /teleop_turtle publishes to /turtle1/cmd_vel which /turtlesim subscribes to. Using the below commands we can see topics and their types too.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/4253f419-4ef5-43b0-8d8d-e92b045177c2/Untitled.png)

We can also subscribe to and monitor a topic from the command line:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/1aadd29a-94d5-4feb-8079-bee0a42d2ffe/Untitled.png)

This format of data is a specific type that can be found through the following command:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/b506285b-cdad-40a2-84c1-80941bfe3bdd/Untitled.png)

Once we know the type of data, we can see the format:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/6d20b59e-010d-4297-8015-ad50bcdeedbd/Untitled.png)

# Entry 19

Services are another means of transmitting data between ROS nodes, except they rely on a synchronous method of call and response. Only one node will serve data and will only provide the “response” (data) when “called” (requested) by other node(s).

We can see the list of services using this command:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/c67ef740-4dd6-43f9-a1f0-4b39276cf697/Untitled.png)

Similar to topics, we can find out the list and types of services. We can also show the interface. Replace topic in the commands from the previous entry with service. However, we cannot use echo. We must use call instead and provide arguments which we can discover from the interface.

# Entry 19

Parameters are a method of storing configuration values for ROS nodes. To list we simply use ros2 param list. We can use 

`ros2 param get <node_name> <parameter_name>`

to get the type and value of a parameter and use param set and append the value to the command to set the value. “param dump <node>” can get all the node’s parameters which can also be written to a file. “param load <node> <file>” can load them into a node from file.

```jsx
ros2 run turtlesim turtlesim_node --ros-args --params-file turtlesim.yaml
```

The above command will load parameters into the turtlesim_node from the turtlesim.yaml file on executing of the node.

# Entry 20

Actions are a communication method relying on a client-server model. They have a goal, feedback and result. They provide a steady stream of feedback to the client after it sends a goal to the server. The server finally returns a result. Actions can be cancelled.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/77eceffe-fae5-41e0-8310-4b6ac22fd97b/Untitled.png)

The key presses are actions in this case.

Here are the results of key presses:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/eb613e90-205f-4274-a253-fe467a5489f7/Untitled.png)

Again just like topics and services, we can check the interface and list with similar commands. However, instead of echo or call, we use send_goal:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/fdbeaeb0-ee11-40e5-b83c-1d1577b455c5/Untitled.png)

We can also add a parameter to receive feedback:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/1cf25364-219e-4f82-b18a-0996857873c2/Untitled.png)

# Entry 21

Learned to use rqt_console to log errors in ROS. Run it via 

```jsx
ros2 run rqt_console rqt_console
```

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/e8153c7c-7afd-4666-af6b-1d0d96c0923e/Untitled.png)

Here we can see errors, warnings and other logs.

# Entry 22

If we want to run an entire robot, as our research aims to, multiple nodes must be launched at once which can be done via the “ros2 launch” command. You can run from launch files such as the example provided in the tutortial of [multisim.launch.py](http://multisim.launch.py/)

```jsx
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

# Entry 23

Learned how to record data published to topics in ROS and how to play it back to replicate conditions. This is useful during testing of the robot to ensure that conditions are repeated in order to ensure reliability. 

We record topics for the turtlesim the following way:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/4d748d4c-c85a-464c-9cac-db4cf01a2fc6/Untitled.png)

The data is stored in an sqlite3 database file:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/18db5003-7cac-4c64-9313-1f235da96033/Untitled.png)

It can be replayed and relayed back the following way:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/a1db3e8f-334d-4273-b92c-d8ebf3ddbf57/Untitled.png)

# Entry 24

Learned how to use colcon, the ROS build tools.

Installed an example package from git and ran build on it.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/d169ca26-f531-4282-a8dd-4a6fb88ceb0e/Untitled.png)

But I experienced several errors as shown below.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/84beb45d-9504-479b-818a-3d68ecc98ab6/Untitled.png)

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/b981df7d-694a-4175-b3fe-408732976308/Untitled.png)

To remedy them I found the following solution that involved decreasing the number of threads. Link here: https://answers.ros.org/question/368106/c-fatal-moveit-2-error-killed-signal-terminated-program-cc1plus-compilation/

```jsx
colcon build --parallel-workers 4 --cmake-args -DCMAKE_CXX_FLAGS="--param ggc-min-expand=20" --symlink-install
```

It still did not work entirely:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/21d394cc-7d06-4c3e-84aa-2da2efc0a1e4/Untitled.png)

Then I ran:

```jsx
colcon build --parallel-workers 1 --cmake-args -DCMAKE_CXX_FLAGS="--param ggc-min-expand=20" --symlink-install
```

It was successful

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/e8913995-a12f-495b-8211-9ebf71514424/Untitled.png)

We can now test:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/ca39e971-505f-4ad7-8ea5-7111f7df8580/Untitled.png)

Seems like the example was deprecated.

Now to actually run nodes:

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/1ea035bf-2e2b-4e4a-94a5-346f7b8afd50/Untitled.png)

We can use “ros2 pkg create” to create our own package from a template. We can set up colcon_cd using 

```jsx
echo "source /usr/share/colcon_cd/function/colcon_cd.sh" >> ~/.bashrc
echo "export _colcon_cd_root=/opt/ros/humble/" >> ~/.bashrc
```

colcon_cd can help us change directory to the workspace of a package.

# Entry 25

Learned how to create a workspace in ROS. Found out overlays exist where you can override existing packages in a secondary workspace.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/56caa410-840b-4c63-960f-4f5381b31e16/Untitled.png)

Changed the code for turtlesim in the overlay.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/dcd58c73-2609-44c3-af15-2fc7ebf591da/Untitled.png)

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/cba2e0f0-0b04-4b5a-86a7-9a37b6c08f90/Untitled.png)

# Entry 26

Created ROS packages which allow sharing and distribution of code. I went forward with CMake as we will use C++ for our project. We already created a workspace.

The following commands will create a package called cips_vip (mispelled cps_vip)

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/4a6508f4-076e-4abe-a1f3-8e436bbe6129/Untitled.png)

Once built, we can run the package.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/216deb54-b0e8-4617-9382-6c71d9e57faf/Untitled.png)

We can also modify package.xml.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/e58d491a-d132-41a9-8e37-8115fb556646/Untitled.png)

We included a description here and modified license.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/ad28a0e4-ec61-43d8-a3d2-d29236169b2a/Untitled.png)

# Entry 27

## Simple publisher and subscriber

Learned how to write C++ code for a publisher and subscriber node in ROS. Looking at this model, it seems like these files will most likely be a target for our HELICS integration efforts.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/39edd81e-2062-4df9-aa4b-71fa0d28c9f7/Untitled.png)

The publisher code has two headers outside the STL. “rclcpp/rclcpp.hpp” is a standard ROS header than includes common ROS functionality. “std_msgs/msg/string.hpp” is a header that will define the messages our publisher will publish. These headers will have to be added to package.xml as dependencies.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/74771c2f-2fd5-4626-838f-7a2d766c67e5/Untitled.png)

The publisher has a class that inherits from Node. Seems like ROS relies on OOP with inheritance and constructors. There is a timer field that executes every 500ms and calls a timer callback that publishes the message. Basically that means the timer callback will be the main function to publish messages.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/89ec3eb4-b50d-4592-9576-2d73a7bb2cba/Untitled.png)

Lastly, in the main function the node is initialized with arguments and then the class is initialized through rclcpp::spin.

Now we edit the cmake file to add the dependencies.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/24f399f8-5e87-4896-8e49-eae900a5b9fa/Untitled.png)

We name the executable talker so that we can run it as “ros2 run talker”

We now create the subscriber file.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/2d11d03b-d27f-478f-b0d4-6338b115453a/Untitled.png)

The code sets a subscription to the topic called “topic in the constructor. The callback function will receive subscribed data and process it. In this case it simply outputs it to the console. Again we add this to the CMake file as an executable, naming it listener.

We then build and run both nodes. Now the publisher and subscriber can talk.

![Untitled](https://prod-files-secure.s3.us-west-2.amazonaws.com/ee4fe792-4944-4f52-8211-b72f9ac65270/51503fca-3b61-4ffb-a073-e77064ab150f/Untitled.png)

# Entry 28

Sabina created a rudimentary HELICS/ROS integration (<https://github.com/fizzyforever101/ros2-helics>) and I attempted to replicate it. I began by building HELICS from source

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/ad59d60d-17fb-4d6b-8d01-7f635295d509)

Built the publisher and subscriber with my own version

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/423bf81a-42a9-40bd-8287-983799ec9f9b)

Ran both nodes:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/c049047f-032c-4d60-a501-49af2aa5dbd4)

HELICS has been successfully integrated.

# Entry 29

Architected a way to get ROS running with the Gridlab-D example. One node should be connected to the HELICS broker and act as a subscriber to the GLD federates within HELICS cosimulation. But within ROS it will be a publisher that will have a subscriber receiving data. This way it can easily be integrated into the GLD example without having to alter significant existing code.

![IMG_0557](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/3e53afc3-2889-483a-9a51-a767b94f3beb)


# Entry 30

Came up with a tangible use case for diagnostics. This involves having a two node "robot" in the cosimulation where the magnetometer/sensor is connected to the HELICS broker and receives data from the GLD current and voltage federates. The slide below explains it further in detail. 
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/a8a7e600-af3a-4b0c-85ed-f7a2fd6dcf3f)

The graphic is how it is designed in the cosimulation context.

![IMG_0556](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/8b29625f-d8c3-471b-b653-58fe16e08b48)







