# Entry 1 - 9/20/2023<br>
## HELICS Installation on Ubuntu
Installed HELICS on Ubuntu by building from source. In order to access and run HELICS examples, the BUILD_EXAMPLE option should be set to ON using the cmake GUI during build steps outlined [here](https://docs.helics.org/en/latest/user-guide/installation/linux.html)<br>
Running it gave this output: <br>
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/d6e4ae22-016f-401b-90f5-80efc6b3457f)
I do not understand what it means yet.<br>
## Realized I had to follow the cps-cosimulation instructions<br>
Proceeded by following the instructions to install nix and set up the environment on my Windows Subsystem for Linux Ubuntu<br>
Ran into libstdc++.so.6 error when running the gridlab example. <br>
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/49ab4c13-41f1-49af-ad2c-6e04709f77e3)
After applying a temporary fix by using <br>
```
shellHook = ''
    # fixes libstdc++ issues and libgl.so issues
    LD_LIBRARY_PATH=${stdenv.cc.cc.lib}/lib/
  ''
```
<br>
I received this error: <br>
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/1ca1e0f0-6783-44a9-9c21-8110dc514681)
After checking online, I came up with the following fix that involves adding the path for both libraries to LD_LIBRARY_PATH and importing the zlib package for nix. <br>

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
<br>
Now the simulation worked but this error came up: <br>
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/eeb6ad54-1bc2-4c1e-9c5f-d36f37b5d634)
Simply performed 
```
mkdir results
``` 
to fix it. <br>
Now the example functions correctly: <br>
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/e3b8435f-afd5-4933-b94d-b9d64016492f)

# Entry 2 - 9/30/2023<br>
## Research on simulations for our ROS robot
Had a session where we mapped out important questions for our research and attempted to visualize how our simulation would co-exist with HELICS and gridlab-d. Decided to simulate a ROS Turtlebot using Gazebo to understand our robot's simulation environment using this [tutorial](https://ubuntu.com/blog/simulate-the-turtlebot3)<br>
# Entry 3 - 10/4/2023<br>
## Creating a working ROS simulation
I initially installed ROS and Gazebo directly within my WSL Ubuntu environment but due to a forced exit of Gazebo, the installation broke and the turtlebot was no longer being loaded into the simulation. So I decided to run in an LXD container instead. <br>
The first step was installing the container on my WSL Ubuntu environment. I used the commands:<br>
```
sudo apt install lxd-installer
sudo snap install lxd
```
<br>
The next step was setup. I created ROS profile for LXD from this [link](https://ubuntu.com/blog/installing-ros-in-lxd). Then I followed the rest of the instructions from this [link](https://ubuntu.com/blog/simulate-the-turtlebot3). However, I was unable to download the ROS package from the repositories as the container could not connect to the internet.<br>
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/cc98e8db-5c67-4f54-9ebb-56f9738c245c)<br>
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/26594058/9b0108e4-a7f1-46a4-b5b2-848a932f230a)<br>
So I decided to stick with installing everything directly to my WSL Ubuntu instance. This [link](https://ubuntu.com/blog/simulate-the-turtlebot3) works, however do not use LXD. Also, ros-foxy does not seem to be available anymore, so replace 'foxy' with 'humble' in all commands. The turtlebot now runs successfully.<br>

