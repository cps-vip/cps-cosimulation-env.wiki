### TODO List For Spring 2024:

- [ ] Kickoff Presentation
- [ ] Get Cosimulation environment and GRIDLAB-D Working
- [x] Look into DNP3
- [ ] Look into MODBUS
- [ ] Begin CS 6263: Intro to Cyber-Physical Systems Security Course Videos


**Schedule:**

**Week 1: January 11th** \
During this week I was introduced to the team and class. 

**Week 2: January 18th** \

**Week 3: January 25th** \
This week, I helped create and present slides for the kickoff presentation. I assigned myself on the networking subteam because I felt that having taken computer networking 1 here at GT, I would be more familiar with the concepts in the subteam.

**Week 4: February 1s** \
This week I attempted to install the cosimulation environment. First, I tried using Docker to set up a Linux environment but couldn't quite get that working due to my own inexperience in Docker. So instead, I pivoted to setting up an Ubuntu Virtual Machine on my computer and getting the cosimulation environment working there. Currently, I am also reading up on DNP3 and what exactly GRIDLAB-D is. 

**DNP3** \
From what I can see, DNP3 seems to be mainly used in utility infrastructure. It is a master/slave protocol. In the context of powerlines, slave devices are outstations that send data either by request of the master control station, or by its own accord. DNP3 does not follow the traditional OSI model followed by most computer networking protocols I have read about. Instead, it takes a simple 3 layer approach. The physical layer is implemented through RS-232. 

It appears that currently, DNP3 is implemented in dnp3_interface.py, but this file seems to be empty? 


2/8/2024

-Installed ubuntu virtual machine my windows PC. Managed to get nix and HELICS built on my machine. For some reason, I am getting this error when I try to build gridlab-d

CMake Error at CMakeLists.txt:313 (add_subdirectory):

  The source directory



    /home/ross/cps-cosimulation-env/gridlab-d/third_party/jsoncpp_lib



  does not contain a CMakeLists.txt file.





CMake Error at CMakeLists.txt:314 (get_target_property):

  get_target_property() called with non-existent target "jsoncpp_lib".





CMake Error at connection/CMakeLists.txt:29 (FIND_PACKAGE):

  Could not find a package configuration file provided by "HELICS" (requested

  version 3) with any of the following names:



    HELICSConfig.cmake

    helics-config.cmake



  Add the installation prefix of "HELICS" to CMAKE_PREFIX_PATH or set

  "HELICS_DIR" to a directory containing one of the above files.  If "HELICS"

  provides a separate development package or SDK, be sure it has been

  installed.




