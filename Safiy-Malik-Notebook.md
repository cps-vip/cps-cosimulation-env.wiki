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

# Entry 15 - 1/11/2024

On the first meeting we created a roadmap for progress this semester, especially the ROS/HELICS integration. We found a ROS tutorial system that had a built in sandbox environment and IDE we could use. It was a 22 hour course which we decided to span over 4 weeks based on the credit hours everyone took for the course. Here is the link: <https://app.theconstruct.ai/courses/61/>. 

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/f0ba07c9-b838-4c29-9bec-f0877dbbdbed)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/ec099658-6e5c-4799-94ac-e521e2549ff6)

# Entry 16 - 1/16/2024

We soon discovered that this tutorial had a paywall that came in between and therefore was not feasible for all members to participate in without self funding. Therefore we decided to pivot to the official ROS2 documentation. We chose the Humble distro tutorial. Again we would span it over several weeks. Link: <https://docs.ros.org/en/humble/Tutorials.html>

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/2c6b834c-891e-476d-ba0b-a932cb3f2ffa)

Here is our initial target content to cover. It is enough to gain coding knowledge to figure out a rudimentary ROS/HELICS integration.

# Entry 17 - 1/20/2024

Understood the necessary environment variables for ROS in my WSL terminal. ROS_VERSION is set to 2, ROS_PYTHON_VERSION is set to 3 and ROS_DISTRO is set to humble. I also learned ROS communication is not limited to localhost and can occur over local network. The environment variable ROS_LOCALHOST_ONLY controls this.

# Entry 18 - 1/25/2024

Learned how to install turtlesim, a lightweight simulator to learn ROS2. Here is how I installed it:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/57883b5c-ddd5-4484-8054-6f16fbe33175)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/1b9de54c-253c-4838-8c89-8a9c13af3681)


We control it using a teleop keyboard:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/c0916b0f-d83d-4ee8-ae82-49494a00baa8)


We can also see nodes and their associated services, topics and actions.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/d165fb20-c35c-405d-b4ce-824d22b0c7ab)


But what are nodes, topics, and services?

At this stage the tutorial does not expand upon them but we used rqt to call some services and interact with turtlesim_node.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/338011a9-efb1-401e-a44a-64820c95a409)

rqt is a GUI application where we navigate to Plugins > Services > Service Caller. From this, services seem like commands. We run /spawn which spawns a new turtle.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/bba32ee1-f6fc-45a6-be77-31d54a562ddb)


We can see parameters, the name must be different from the original turtle. We click call to run it.

However, if we want to use the teleop keyboard for this turtle, we must remap the cmd_vel topic. Topics appear to be variables from what we have seen. We run 

```jsx
ros2 run turtlesim turtle_teleop_key --ros-args --remap turtle1/cmd_vel:=turtle2/cmd_vel
```

# Entry 19 - 1/30/2024

ROS2 has a key concept called a ROS graph, which is a network of ROS2 elements simultaneous processing data. Here is what it looks like in the tutorial:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/ac00469d-6059-4d94-927b-780888ef1cda)


Nodes are responsible for a singular purpose and can send/receive data from other nodes via topics, services, actions, or parameters. When we run turtlesim_node and turtle_teleop_key, we get two nodes: “/turtlesim” and “/teleop turtle”. We can view them using “ros2 node list”.

There is a concept of remapping that allows us to reassign default node properties to our own values. Previous we remapped cmd_vel topic in turtle_teleop_key.

To see node information we run “ros2 node info /turtlesim”

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/89c9602d-25f7-425d-bbfe-92352a6416c5)


This provides all ROS graph connections interacting with the node.

# Entry 20 - 2/1/2024

We saw in the previous entry the diagram in which there are nodes connected to each other. Some of these connections had topics. Topics are essentially a means for nodes to exchange messages, by either publishing data to a topic or subscribing to data from a topic. We can see the topics by running the command rqt_graph.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/462183e0-69a7-4f6f-92db-48e9ba3bf9ac)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/58a7dc79-c003-4139-b5b3-7641c0556935)


The topics are in rectangles. Topics carry messages and can be published to and subscribed from. For example, /teleop_turtle publishes to /turtle1/cmd_vel which /turtlesim subscribes to. Using the below commands we can see topics and their types too.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/58a66487-9bf7-499a-996d-862bfbd47c74)

We can also subscribe to and monitor a topic from the command line:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/c45282e6-f6ba-45b4-93a2-4fc1abe42a3a)


This format of data is a specific type that can be found through the following command:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/54d01c3c-f1c1-40bc-892d-b96d6221a231)

Once we know the type of data, we can see the format:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/b78c024a-755a-4bed-bb8b-7d2742d03624)

# Entry 21 - 2/6/2024

Services are another means of transmitting data between ROS nodes, except they rely on a synchronous method of call and response. Only one node will serve data and will only provide the “response” (data) when “called” (requested) by other node(s).

We can see the list of services using this command:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/13e07e32-9162-4d0c-b2b2-fcf9e221f46f)

Similar to topics, we can find out the list and types of services. We can also show the interface. Replace topic in the commands from the previous entry with service. However, we cannot use echo. We must use call instead and provide arguments which we can discover from the interface.

# Entry 22 - 2/11/2024

Parameters are a method of storing configuration values for ROS nodes. To list we simply use ros2 param list. We can use 

`ros2 param get <node_name> <parameter_name>`

to get the type and value of a parameter and use param set and append the value to the command to set the value. “param dump <node>” can get all the node’s parameters which can also be written to a file. “param load <node> <file>” can load them into a node from file.

```jsx
ros2 run turtlesim turtlesim_node --ros-args --params-file turtlesim.yaml
```

The above command will load parameters into the turtlesim_node from the turtlesim.yaml file on executing of the node.

# Entry 23 - 2/16/2024

Actions are a communication method relying on a client-server model. They have a goal, feedback and result. They provide a steady stream of feedback to the client after it sends a goal to the server. The server finally returns a result. Actions can be cancelled.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/ba2d4bac-2fbe-4321-9632-cf611c1e5678)

The key presses are actions in this case.

Here are the results of key presses:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/f5321abf-3fd7-4d33-b69b-be455655e492)

Again just like topics and services, we can check the interface and list with similar commands. However, instead of echo or call, we use send_goal:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/78d5d04b-79c1-4e37-9156-4e6288b9bb92)

We can also add a parameter to receive feedback:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/500e0cba-a9e0-4607-9c5c-7360159a428b)


# Entry 24 - 2/21/2024

Learned to use rqt_console to log errors in ROS. Run it via 

```jsx
ros2 run rqt_console rqt_console
```

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/c0dc0824-5900-4dfd-afe4-a99a8e146e63)


Here we can see errors, warnings and other logs.

# Entry 25 - 2/28/2024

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

# Entry 26 - 3/5/2024

Learned how to record data published to topics in ROS and how to play it back to replicate conditions. This is useful during testing of the robot to ensure that conditions are repeated in order to ensure reliability. 

We record topics for the turtlesim the following way:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/32552d61-aa22-4585-ab5c-4b5ae6ae17c4)

The data is stored in an sqlite3 database file:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/cbaaf0bc-8121-4d7a-aa5b-217a17e81192)

It can be replayed and relayed back the following way:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/2ea443fb-0f5a-4795-b3bf-cd440b097390)

# Entry 27 - 3/10/2024

Learned how to use colcon, the ROS build tools.

Installed an example package from git and ran build on it.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/c2e81e9b-5627-439a-978c-fadc5a559341)

But I experienced several errors as shown below.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/ec73b72f-7115-432a-ad59-f155377065bb)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/0f87f1cd-dec9-47f8-a83b-7ba30abae6dc)


To remedy them I found the following solution that involved decreasing the number of threads. Link here: https://answers.ros.org/question/368106/c-fatal-moveit-2-error-killed-signal-terminated-program-cc1plus-compilation/

```jsx
colcon build --parallel-workers 4 --cmake-args -DCMAKE_CXX_FLAGS="--param ggc-min-expand=20" --symlink-install
```

It still did not work entirely:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/d163161f-134e-4548-ac0a-b92557fb534b)

Then I ran:

```jsx
colcon build --parallel-workers 1 --cmake-args -DCMAKE_CXX_FLAGS="--param ggc-min-expand=20" --symlink-install
```

It was successful

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/9fff32d2-4373-4c45-982b-634c466e282a)

We can now test:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/b8c084bc-5981-4c2c-9fe5-67a09be7a32e)

Seems like the example was deprecated.

Now to actually run nodes:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/0f6c0269-72b7-418a-97b5-708d803a5d89)

We can use “ros2 pkg create” to create our own package from a template. We can set up colcon_cd using 

```jsx
echo "source /usr/share/colcon_cd/function/colcon_cd.sh" >> ~/.bashrc
echo "export _colcon_cd_root=/opt/ros/humble/" >> ~/.bashrc
```

colcon_cd can help us change directory to the workspace of a package.

# Entry 28 - 3/14/2024

Learned how to create a workspace in ROS. Found out overlays exist where you can override existing packages in a secondary workspace.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/15f6cdb5-cf68-44c7-8960-e5fd70cec57e)

Changed the code for turtlesim in the overlay.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/2506f9f7-332a-4662-8a4a-40ab3af9c346)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/f540309f-f7c9-443f-bf71-5600e5bca035)

# Entry 29 3/21/2024

Created ROS packages which allow sharing and distribution of code. I went forward with CMake as we will use C++ for our project. We already created a workspace.

The following commands will create a package called cips_vip (mispelled cps_vip)

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/a08c2d35-46d9-413e-909c-a46324261fc2)

Once built, we can run the package.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/a1d9e1df-98be-4349-80a2-9bc8ff52fb20)

We can also modify package.xml.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/0bdf4b8d-a5a0-416c-ae71-c183e154817f)

We included a description here and modified license.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/3f1c3428-d3ad-4874-9131-7d5435b8bdb7)

# Entry 30 - 3/23/2024

## Simple publisher and subscriber

Learned how to write C++ code for a publisher and subscriber node in ROS. Looking at this model, it seems like these files will most likely be a target for our HELICS integration efforts.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/af67de5a-7c73-4f19-bee7-85463d1b7172)

The publisher code has two headers outside the STL. “rclcpp/rclcpp.hpp” is a standard ROS header than includes common ROS functionality. “std_msgs/msg/string.hpp” is a header that will define the messages our publisher will publish. These headers will have to be added to package.xml as dependencies.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/54785f63-8209-4954-ae0c-98457e2382f6)

The publisher has a class that inherits from Node. Seems like ROS relies on OOP with inheritance and constructors. There is a timer field that executes every 500ms and calls a timer callback that publishes the message. Basically that means the timer callback will be the main function to publish messages.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/78c54680-cd92-44c8-90f2-9a1e04f84ece)

Lastly, in the main function the node is initialized with arguments and then the class is initialized through rclcpp::spin.

Now we edit the cmake file to add the dependencies.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/28018a02-284a-4905-a343-251d1e4ea7ea)

We name the executable talker so that we can run it as “ros2 run talker”

We now create the subscriber file.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/72cbcf84-1fe9-4eeb-a48f-25a48c624175)

The code sets a subscription to the topic called “topic in the constructor. The callback function will receive subscribed data and process it. In this case it simply outputs it to the console. Again we add this to the CMake file as an executable, naming it listener.

We then build and run both nodes. Now the publisher and subscriber can talk.

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/74ec3197-b81c-453e-889c-b348ed516961)

# Entry 31 - 3/30/2024

Sabina created a rudimentary HELICS/ROS integration (<https://github.com/fizzyforever101/ros2-helics>) and I attempted to replicate it. I began by building HELICS from source

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/ad59d60d-17fb-4d6b-8d01-7f635295d509)

Built the publisher and subscriber with my own version

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/423bf81a-42a9-40bd-8287-983799ec9f9b)

Ran both nodes:

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/c049047f-032c-4d60-a501-49af2aa5dbd4)

HELICS has been successfully integrated.

# Entry 32 - 4/10/2024

Architected a way to get ROS running with the Gridlab-D example. One node should be connected to the HELICS broker and act as a subscriber to the GLD federates within HELICS cosimulation. But within ROS it will be a publisher that will have a subscriber receiving data. This way it can easily be integrated into the GLD example without having to alter significant existing code.

![IMG_0557](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/3e53afc3-2889-483a-9a51-a767b94f3beb)


# Entry 33 - 4/18/2024

Came up with a tangible use case for diagnostics. This involves having a two node "robot" in the cosimulation where the magnetometer/sensor is connected to the HELICS broker and receives data from the GLD current and voltage federates. The slide below explains it further in detail. 
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/a8a7e600-af3a-4b0c-85ed-f7a2fd6dcf3f)

The graphic is how it is designed in the cosimulation context.

![IMG_0556](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/8b29625f-d8c3-471b-b653-58fe16e08b48)

# Fall 2024

# Entry 34 - 9/2/2024
Had our first meeting of the semester where we prepared for the kickoff presentation. I took time to ask each member their skills and assess their placements in subteams for the rest of the semester. Here was the final assignments I came up with:

![image](https://github.com/user-attachments/assets/c44f4097-9457-4db1-8bf1-04e036e975d4)

Additionally I evaluated key areas to work on and improve in for our coming semester.


# Entry 35 - 9/5/2024

We presented successfully. Additionally I began looking into ways to parse Gridlab-D data into a format that would support our magnetometer concept in the slides we presented:

![image](https://github.com/user-attachments/assets/d198b17d-c0a2-4d75-8453-e17395d389b0)

# Entry 36 - 9/9/2024

Our first online weekly where I came up with the idea of recording minutes to help with notebooks and tracking the team progress. We would address topics for each subteam in this format:

![image](https://github.com/user-attachments/assets/9d1fe64d-214a-40c3-8261-b1d8151cecab)

As a member of the ROS/HELICS subteam with Sabina, our main concern was addressing how to retrieve data from Gridlab-D into ROS via HELICS and apply some sort of preprocessing within the ROS node in order to calculate a magnetic field.

Additionally we debated whether to make changes to the ROS source code itself or to HELICS and make a pull request to either repository to contribute to these open source projects. Of course, it was a stage we would have to consider after we had a PoC. Additionally, we would have to convert our code into some sort of ROS package or make significant changes to HELICS. For reference, Gridlab-D uses HELICS headers when building with HELICS support.

# Entry 37 - 9/12/2024

Debated on how to create an interface for ROS-HELICS. The two viable options I saw were to either broadcast all federates from HELICS to ROS by converting them to ROS topics or to have each ROS node act as its own federate and subscribe to HELICS federates accordingly. The former option is good to plug and play into ROS where all other nodes would simply need to subscribe to the HELICS federates converted to ROS topics. However, it is computationally wasteful and expensive. The other option was to have each ROS node be a HELICS federate and subscribe to the relevant data. It would have more overhead every time we need a node that has to interface with HELICS but would be less wasteful. Here is the idea for the broadcast method:

![image](https://github.com/user-attachments/assets/c8719bd1-e437-4eff-aab3-0dd90f2dbf57)


# Entry 38 - 9/16/2024

We had another team meeting where I realized an inefficiency with Missionary and Trajectory and Nodes/Sensors. Both teams were working on sensors as they were essential to their goals. But I realized that Mission and Trajectory should be more concerned with the Mission part. Hence I directed them to focus on what was essential to our mission: identifying points of failure in the substation and how to reach them. And then how the components can be fixed by a robot.

![image](https://github.com/user-attachments/assets/6f3ba6cf-7a4f-4a24-9f66-4d95025f799a)

For ROS/HELICS we finally resolved the open source contribution dilemma and came up with the idea to serve our integration as a standalone ROS package. We debated between lifting the header files and link libraries only but it seemed wiser to include HELICS as a submodule in the package source and then use CMake to include them and build HELICS first.

Furthermore, we discussed a Docker build environment to make it easy for other developers to ramp up and quickly contribute to the HELICS/ROS integration. We would build HELICS and Gridlab-D with appropriate flags in that image and include a ROS Humble installation. The image would be hosted on our Github container registry for cps-vip. How to: https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry 


# Entry 39 - 9/19/2024

We discussed bugs from last semester. Sabina was tasked with a better cleanup script. Additionally, in her docker image files were not copied with correct permissions. I recommended using CHMOD in Docker to set permissions while copying.

![image](https://github.com/user-attachments/assets/79d8fab7-e09a-4a3f-8cb2-561b0e8574aa)

I began work on the Dockerfile, following installation instructions from Sabina's Notion: https://girlsinquantum.notion.site/ROS2-HELICS-GridLAB-D-Integration-Running-the-simple_gld_example-2ff07d8bae104e6b9989f0d3d21a6f57?pvs=4

Additionally, Sabina and I decided to shift from our initial device-robot interaction model using the magnetometer. I decided to discuss with Sam how faults are detected in the real world. Turns out that usually a device has some fault detection mechanism and sends it to a centralized command and control model. Sam recommended injecting faults into Gridlab-D using a fault injection module that is already available. We finally came up with a plan to have a python command and control federate that will receive data from gridlab-D, parse it to detect faults and then send commands to a ROS federate either through a ROS topic itself or through HELICS again.


# Entry 40 - 9/23/2024

I was not able to make it to the meeting due to a high fever. However, we came to the consensus to move forward with last week's work. I began facing unresolvable issues with building Gridlab-D. Mainly that it was completely unable to find HELICS headers despite using the verbatim command 
```
cmake -DCMAKE_INSTALL_PREFIX=~/software/GridLAB-D -DCMAKE_BUILD_TYPE=Release -DGLD_USE_HELICS=ON -DGLD_HELICS_DIR=~/software/HELICS/build/lib -G "CodeBlocks - Unix Makefiles" ..
```
I checked paths and everything seemed correct. It was sourced from the official documentation: https://gridlab-d.shoutwiki.com/wiki/CMake_Build#Enable_building_with_HELICS

![image](https://github.com/user-attachments/assets/26f83c9e-e45c-4b33-bc78-4e450e19fe55)


# Entry 41 - 9/26/2024

We met in class and discussed better diagramming with the paper draft coming up. I was introduced to mermaid.live, a tool to make such diagrams. I normally used draw.io so it was interesting to learn. Additionally, I shared the previous semester final paper with the team and instructed them to use it to ramp up before the paper draft deadline next week

# Entry 42 - 9/30/2024

I came up with the outline of our midterm paper.

![image](https://github.com/user-attachments/assets/e397ed4a-fa89-4780-b1d5-47a4c2498b9f)

I finalized the pseudocode for the two interface options we had to allow HELICS and ROS integration

![image](https://github.com/user-attachments/assets/f4227993-a70f-4344-a276-2486c6c9e102)


# Entry 43 - 10/3/2024

Found another method to build Gridlab-D via Github. Ran into the same error of being unable to find HELICSConfig.cmake.

![image](https://github.com/user-attachments/assets/e079a1df-e44c-4654-834d-05666efcce17)


# Entry 44 - 10/7/2024

Prepared slides for the midterm presentation. Proposed the container images and mentioned the challenge of getting permission to use Github packages and the Container registry.

![image](https://github.com/user-attachments/assets/8d893aae-f932-42b9-82d7-83d7441c05ce)


# Entry 45 - 10/10/2024

In the midterm presentation, I explained that we infact do have a container registry in Github although it is not very visible. Plans to get permission once we figure out how to push our images.

# Entry 47 - 10/17/2024

Addressed various areas of our command and control model. With mission planning we came up with the idea that the ROS/HELICS team will insert a fault into the Gridlab-D substation which will be processed by our command and control that will send a command to ROS. The ROS robot will then move in Gazebo. 

We would use an IF ELSE statement to detect erroneous values from the Gridlab-D data within the command and control center. The command will trigger a movement to a point X in the substation. This will be our basic proof of concept. Additionally we had Mission and Trajectory Planning prepare a questionnaire for the Device Modelling team:

What is the device?
Outputs of the device (voltage, current)
Data type (complex, value, string, floating)
Simulation configuration
Potential faults and how we can produce them
Communication protocols
Physical structure and location ( a rough idea)


# Entry 48 - 10/21/2024

Proposed the idea of using JIRA to track our team's progress and use agile techniques to speed up our prototype development. Added all team members. Created a board akin to this:

![image](https://github.com/user-attachments/assets/cf774054-83e2-40a0-bdbd-1e1c36495823)
Example from official JIRA website.

Reviewed questionnaire completed by Hussain and sent to Device Modelling.

# Entry 49 - 10/24/2024 

Met the Device Modelling team and introduced the questionnaire. They also mentioned they will be sending their progress in the form of glm files.
Decided to have a robot design team in the future for the physical robot.

Also picked up on Sabina's work with fault injection as she had limited bandwidth.

# Entry 50 - 10/28/2024

Reviewed Gridlab-D reliability user guide: https://gridlab-d.shoutwiki.com/wiki/Reliability_User_Guide

The main feature is being able to deterministically induce faults using an eventgen object. Faults can be induced in specific nodes in Gridlab-D and at specific times

![image](https://github.com/user-attachments/assets/0b7ed8cb-69b1-4e4e-b9c0-4a42bc7309b2)


# Entry 52 - 11/4/2024
Worked on injecting faults but Gridlab-D kept crashing as it could not find the reliability module. I used code from this example (https://github.com/gridlab-d/gridlab-d/blob/master/reliability/autotest/test_fault_current_4_node.glm):

```
module powerflow{
	solver_method NR;
};
module tape;
module assert;
module reliability {
	maximum_event_length 1800;
	report_event_log TRUE;
};

clock {
	timezone PST+8PDT;
	starttime '2001-01-01 00:00:00';
	stoptime '2001-01-01 00:00:22';
}

//setup reliability
object fault_check {				//Fault check object - required to make powerflow properly handle faults
	name test_fault;
	check_mode ONCHANGE;			//Fault check mode - should be in ONCHANGE - reliability will change it
	eventgen_object SLG_A;		//Link to eventgen object - used to handle "unscheduled" events - fuses and switch openings
	output_filename testout.txt;	//"unsupported node" dump file
};

object metrics {
	name testmetrics;
	report_file testmetrics.txt;						//Name of the output file
	module_metrics_object pwrmetrics;					//Module-specific "metrics" object - a powerflow metrics object is specified here
	metrics_of_interest "SAIFI,SAIDI,CAIDI,ASAI,MAIFI";	//Metrics to output into the report file
	customer_group "groupid=METERTEST";					//Search criteria for determining "customers" of the system - similar to collectors - this group is both three-phase and triplex meters
	//customer_group "class=meter";						//"Customers" are only 3-phase meters on the system
	//customer_group "class=triplex_meter";				//"Customers" are only triplex meters on the system
	metric_interval 5 h; 								//Interval to run metrics - (separate from "simulation-long" metrics) - set to 0 for no metric updates (defaults to no interval updates)
	report_interval 5 h;								//Interval to dump metric updates to the output file.
}

object eventgen {				//Event generation object - induces actual faults on the system - this one is a manual object
	name SLG_A;
	parent testmetrics;			//Parent it to the reliability metrics object
	fault_type "SLG-A";			//Type of fault for the object to induce
	manual_outages "overhead_line_34,2001-01-01 0:00:01,2001-01-01 00:00:02";
}
```

Modifying for my Gridlab-D example and using OC (open conductor) faults. The problem was that the reliability module could not be found.

# Entry 53 - 11/7/2024
In class I debugged this issue. The problem was that the powerflow module was being redeclared as it was already there. I fixed it but then realized that it was not working as we used a FBS solver which was not compatible. So I modified it to use the Newton Raphson solver which was compatible

```
module powerflow {
    solver_method NR;
    default_maximum_voltage_error 1e-4;
    line_limits TRUE;
}
```

Also created the eventgen object to induce the faults:

```
object eventgen {
	name RandEvent;
	parent testmetrics;
	//target_group "class=overhead_line_conductor";
	fault_type "OC-X";
    manual_outages "linobj12, 2013-08-28 0:00:00,2013-08-28 01:00:00";
}
```

# Entry 54 - 11/11/2024

Analyzed the values produced by the fault injection module.
![image](https://github.com/user-attachments/assets/dd54035b-51eb-41ce-b109-7f5f865b32c8)

TotalLoad showed the most visible discrepancy. But it turned out I was interpreting the values incorrectly. TotalLoad was a power value and had to be in Watts. But due to the Relay script, it was being simply represented as Amperes. However, I noticed that the fault created very small values for TotalLoad compared to without the fault:

![image](https://github.com/user-attachments/assets/b42fc402-2686-419c-9d58-a2dde6ee3133)

So I decided to set the threshold for the real part to 10 in order to detect faults 

# Entry 55 - 11/14/2024

Finally figured out how to build the docker image. Had tried using Sabina's initially after she pushed to the container registry but it failed as it was of an unsupported architecture. Spent some time figuring out how to build the images and finally found the correct command:
```
RUN cmake -DCMAKE_INSTALL_PREFIX=/software/GridLAB-D -DCMAKE_BUILD_TYPE=Release -DGLD_USE_HELICS=ON -DGLD_HELICS_DIR=/software/HELICS/build -DCMAKE_CXX_FLAGS="-I/software/HELICS/include" -G "CodeBlocks - Unix Makefiles" .. && \
cmake --build . -j8 --target install
```

Additionally, I built on top of `tiryoh/ros2-desktop-vnc:humble` as it allowed me to access the container via VNC:

![image](https://github.com/user-attachments/assets/dc06e03d-d1dd-46a9-854a-a32d51bea08a)

To run the command is ` docker run -p 6080:80 --security-opt seccomp=unconfined --shm-size=512m helics-image-ros`

# Entry 56 - 11/18/2024

Followed Sabina's instructions to build the HELICS-CC-ROS integration. I pushed my own branch that has a working control loop: https://github.com/fizzyforever101/ros2-helics/tree/SAFIY/fault_injection

Here is the modifications to the command and control:

```
        fault_detected = False
        for i in range(0, subkeys_count):
            sub = subid["m{}".format(i)]
            name = h.helicsInputGetTarget(sub) 
            current = h.helicsInputGetComplex(sub)

            if name == "IEEE_123_feeder_0/totalLoad":
                vals.append(current.real)
            if name == "IEEE_123_feeder_0/totalLoad" and current.real < 10:
                logger.info("Fault detected {} A!".format(current))

                fault_detected = True
                #print("Fault detected {} A!\n".format(current))
            logger.info("{}: Substation {} to Distribution System = {} A".format(federate_name, name, current))


        for i in range(0, pubkeys_count):

            if fault_detected:
                pub = pubid["m{}".format(i)]
                status = h.helicsPublicationPublishString(pub, "Fault detected!")

            else:

                pub = pubid["m{}".format(i)]
                status = h.helicsPublicationPublishString(pub, "All clear!")
```

Also used matplotlib to save a plot of the totalLoad values throughout the execution of the cosimulation. Now the only item left is getting ROS to connect to Gazebo and move the robot there. Discussions with Joseph indicated that we would have to publish integers to the keyboard controller topic to move the robot in order to complete our proof of concept. Asked Joseph to push his code at his convenience so I can pick it up. 

# Entry 57 - 11/21/2024

Pushed the container image to Github:

![image](https://github.com/user-attachments/assets/01754cb8-2479-47f8-903b-07ef3b7c89fa)

Presented slides for the final presentation detailing our progress with fault detection and explaining it:

![image](https://github.com/user-attachments/assets/05cde60f-d444-40de-8a69-e0a494e00b82)

# Entry 58 12/3/2024

Wrote sections of the final paper for fault injection and docker. Learned to use verbatim in Latex to display code and terminal output:
![image](https://github.com/user-attachments/assets/5c1866cc-fd2a-468c-a81d-1f006326c762)

# Entry 59 1/17/2024

Held the first standup of the semester. I had new members list preferences and skills in order to help them decide their subtasks within helics-ros subteam. We also merged mission and trajectory, and nodes/sensors to mission and navigation to better allocate resources and reduce redundancy in subtasks. Additionally, I asked for goals for each subtask by their assignees. Only ROS/HELICS had a clear idea during the meeting, which was to build a physical robot.

# Entry 60 1/21/2024

Wrote my parts for and recorded for my kickoff presentation. I scrapped all the magnetic field information as it is no longer relevant to our goal. I came up with a clear plan for fault injection: to continue last semester's work and get the command and control to move the robot in Gazebo.

# Entry 61 1/24/2024

We had our retrospect about the presentation. We had a comprehensive discussion on goal setting and milestones for each subtask.
Here were our goals and progress:

![image](https://github.com/user-attachments/assets/9dbb6674-b94d-4c27-8448-53a145d0568c)

We also changed our docker images to internal visibility

![image](https://github.com/user-attachments/assets/8e65a542-9fb8-4d30-bfad-827809f9cc7b)










