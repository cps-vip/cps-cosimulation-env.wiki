# Entry 1 - 9/21/2023

Today, I mainly spent in understanding the GridLAB-D model<br>

Understanding the GridLAB-D model:


1. GridLab-D has its own clock. Each of its simulation steps is time-synchronized. Flow, Residential, etc...
2. There are 3 main things in GridLabD - Clock, modules, and objects. 

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/d3bd1189-858d-4053-a5dd-45d583eb5740)
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/2fce0b9d-aebc-4214-a4c7-47f5ba7cf827)

1. Each line in GridLab-D has different objects. This has information like: If they are underground, or overground. It takes care of the physics as well. 
2. This is why it is written in an object-oriented programming language (C++). All of these objects work together in a co-simulation while being time-synchronized as well. 
3. Objects provide tremendous modularity as well. It makes the code to easy to edit, as well as deal with. 

<img width="452" alt="image" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/3861e007-ffae-4e54-beae-9745c28c5fd8">

1. You can have Direct objects, and you can have supporting objects
   - Examples of Direct objects: A load, a node, an overhead line, etc...
   - Examples of supporting objects: A line configuration. 
2. Supporting objects complete the definition of other objects. 
   - Example: We need a line configuration object in order to complete a line. If we don't use a line spacing 
   object as a supporting object, we might run into several errors. 

<img width="452" alt="image" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/cc2a3d39-e0bc-4c91-964b-cbdbbf1f142e">

1. Child objects cannot exist without a parent object. 

Citation: 
YouTube. (2017). YouTube. Retrieved October 4, 2023, from https://www.youtube.com/watch?v=_B0q_Fj0A_E

# Entry 2 - 9/28/2023

While using the cps-cosimulation-env README file, I found it important to understand the workings of the NIX package manager, since we use it. Hence, here is the research that I did:

Benefits of using NIX as a package manager:
1. In a normal package manager, the files are in the package, which is installed on the local system. Whenever the package manager is updated, the old files or packages are overwritten by the upgraded files or packages. This is what makes nix different. In nix, the packages are not installed on the local machine. Instead, there are files that contain memory address locations to the actual files on the laptop, called a symlink file. So, whenever NIX is upgraded, the new memory locations of the packages are changed on the symlink file. This way, the old packages don't get corrupted if there is a problem with the upgrade. 

<img width="500" alt="image" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/58532c3e-daee-4e0c-8249-4119699440e6">

<img width="500" alt="image" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/b78dc932-0525-425b-8190-ddf4ae8e3a9c">

1. The configuration file ends with ".nix", and it is present in the NixOS. It is written in a functional languages. What packages are installed, what Desktop, Applications, and Services are running, etc...
2. This config file is used to set up your system and dictates how you want to use it, and the several changes that you make afterwards. 
3. With the help of this file, you can set up your system just as you want it. 
4. If 2 machines have the same configuration file, this means that there are identical packages on the machines. 

Citation: YouTube. (2020). YouTube. Retrieved October 4, 2023, from https://www.youtube.com/watch?v=oPymb2-IXbg. 

Understanding the flake.nix file before running "nix develop" on my system. 

```
description = "HELICS";

inputs = {
  nixpkgs.url = "github:nixos/nixpkgs";
  flake-utils.url = "github:numtide/flake-utils";
};

outputs = { self, nixpkgs, flake-utils }:
  flake-utils.lib.eachSystem [
     "aarch64-linux"
     "aarch64-darwin"
     "x86_64-darwin"
     "x86_64-linux" ]
  (system:
   let
     pkgs = import nixpkgs {
       inherit system;
     };

     packageName = "vip-cosim";

  in {
    devShells.default = pkgs.mkShell {
       LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.zlib.outPath}/lib";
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

         poetry
         python310
        ];
       };
      }
    );
}
```

1. This is a nix flake config file.
2. The package description is the package used, which is: "HELICS". 
3. The "inputs" are the external dependencies that the file relies on. Which, in this case, are the 2 urls: "nixpkgs.url" and "flake-utils.url". These point to the Nixpkgs repository on the Git, and the Flake-utils repository respectively. 
4. The "outputs" are "self", "nixpkgs", and "flake-utils". 
5. There are a bunch of target systems as well: "aarch64-linux", "aarch64-darwin", "x86_64-darwin", and "x86_64-linux". these are macos versions that can be used. 
6. That package that is being imported by the system is: "vip-cosim". 

All in all, this Nix flake configuration is designed to build the HELICS package for multiple target systems using NIX package manager. The inputs section specifies external dependencies, and the outputs section defines how to build HELICS for different systems, setting up the development environment and necessary dependencies for each. 

This research helps me comprehend what exactly I am installing on my local machine. 

I got the following message after running the "nix develop" command: 

<img width="526" alt="Screenshot 2023-10-03 at 2 20 18 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/7aee133c-d94d-415c-b86d-ed416dce509a">

<img width="468" alt="Screenshot 2023-10-03 at 2 55 55 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/ddb445f5-6881-45a1-8702-5ea78c2edf84">

This was the nix garbage collector that was inbuilt:

<img width="558" alt="Screenshot 2023-10-03 at 2 20 31 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/0f544b34-5a0d-4f59-aa11-c3c911b4a778">



# Entry 3 - 10/09/2023

I attended office hours today to help debug the following problem I was facing:

1. Trying to run "./run_example.sh" in the directory, the code was stopping at the following point:

<img width="627" alt="Screenshot 2023-10-09 at 5 23 18 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/61666245-1350-487d-bf5c-fdeb9ed2b5d2">

2. After suspending the process with "control + Z", and checking the foreground with "fg", I realized that I was getting a segmentation fault due to the file, "IEEE_123_feeder_0.glm". As you can see below:

<img width="1332" alt="Screenshot 2023-10-09 at 5 26 44 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/ab99c457-15e3-45b0-a25c-f8dec29c752a">

3. I attempted to rebuild gridlab-d and rerun these commands. All objects built and installed by gridlab-d were going to the correct place. However, we realized that I was facing this issue because of an error in running gridlab-d on M1 & M2 Macbooks. 

4. I have submitted an issue on GitHub regarding this problem:

<img width="694" alt="Screenshot 2023-10-09 at 5 28 18 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/99051473/db0d26f4-dd22-4d3e-bf97-e04c103e2b61">

# Entry 4 - 10/12/2023
We structured the paper and assigned different roles to different members of our team. 
We tried to use lldb in order resolve the bug faced on 10/09/2023. 

# Entry 6 - 10/19/2023
Today essentially went into delegating parts of the paper to the team members. After delegation, we came up with the following sections:

1. Executive Summary - Isabella

2. Introduction - Rahil

3. Background Research:
- Case Studies - Hussein
- HELICS rundown - Raj
- Working of the line inspection robot - Suraj

4. Research Sections - 
- ROS & HELICS simulation integration with Gazebo - Safiy
- Sensing Team -
   - Sensors on the robot and interaction - Suraj
   - Pros of using renewable energy on the robot - Raj
   - Testing the model on lines with different voltages and simulating damage on the       
     robot - Rahil
- Future Solutions to challenges in our MVP and physical environment - Hussein

5. Conclusion - 
- Roadmap - Rahil

6. References - 
- Everyone includes 2 citations down here. Make sure that one citation is an academic article. 







