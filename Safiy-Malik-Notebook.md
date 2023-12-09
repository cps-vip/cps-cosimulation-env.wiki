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



