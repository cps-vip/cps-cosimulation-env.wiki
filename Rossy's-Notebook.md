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

-Installed ubuntu virtual machine my windows PC. Managed to get nix and HELICS built on my machine. Initially, there was some awkwardness due to me not fully knowing how git submodules worked, but I figured out and managed to get the entire project built.

The next steps for me are to look into the example gridlab-d stuff and see what they do, and how to use gridlab-d. 

Currently, I am watching this video in an attempt to understand more gridlab-d stuff:
https://www.youtube.com/watch?v=YFg8ISDhlAg&t=36s


3/6/2024

I attempted to run run_simulation.py in the device modeling subfolder. For some reason, it doesn't seem to work, and I suspect the issue is how I'm getting nix to work with it. I decided to spend some time looking into nix and seeing what it actually was and how to use it. 

In the process, I learned that nix helps configure systems to run and build software. What makes it special compared to other ways of creating development environments is its declarative syntax used for specifying dependencies and other commands to configure a system. After playing around for a bit, I found a way to run run_simulation.py, only to get this error: 

[2024-03-07 10:17:22.277] [console] [error]  (1)[connected]::mainbroker sent abort message: 'Traceback (most recent call last):

  File "/home/ross/cps-cosimulation-env/device_modeling/simulations/run_simulation.py", line 147, in <module>

    fed, endpoint_bc, endpoint_mt, endpoint_pr, endpoint_cb = setup_federate()

TypeError: cannot unpack non-iterable NoneType object'

[2024-03-07 10:17:22.277] [console] [error] mainbroker (1)[connected_error]::mainbroker sent abort message: 'Traceback (most recent call last):

  File "/home/ross/cps-cosimulation-env/device_modeling/simulations/run_simulation.py", line 147, in <module>

    fed, endpoint_bc, endpoint_mt, endpoint_pr, endpoint_cb = setup_federate()

TypeError: cannot unpack non-iterable NoneType object'

Traceback (most recent call last):

  File "/home/ross/cps-cosimulation-env/device_modeling/simulations/run_simulation.py", line 147, in <module>

    fed, endpoint_bc, endpoint_mt, endpoint_pr, endpoint_cb = setup_federate()

TypeError: cannot unpack non-iterable NoneType object


I'm guessing this file needs a bit more work.

I also kept continuing to look at gridlab-d. Mainly trying to understand how the power grid works and how gridlab-d simulates it. The concept of power flow equations is really intimidating to me, and while I know understanding them would require learning about differential equations, I still think there is value in looking at how gridlab-d works internally. 








