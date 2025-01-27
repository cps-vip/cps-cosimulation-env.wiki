# Spring 2025
## Week 1
* 1st meeting on Thursday, 1/9
> Introduction to team; joined the Discord Server and completed the welcome quiz
> Learned basics about power grid and maintenance
* Individual time
> Read through syllabus; added important dates to calendar

## Week 2

* 2nd meeting on Thursday, 1/16
> Joined the Device Modeling sub-team, chose extra meeting date (Firdays, 4pm)
* Introduction to kick-off presentation requirements
> Learned more about specific tasks within Overall team
> ROS (robot operating system simulator)
> HELICS (program that coordinates and interfaces other simulation programs)
> Gridlab D (physics simulator)
> Gazebo (physical visualization simulator)
> Individual time
 
## Week 3
* Task 1 - DNP3 Documantation
> Kaden provided a reading for DNP3, to gain better understanding of DNP3 protocol, library, and usage.


### DNP3 Documantation 

* Goal - Model how networking works in a substation (and potentially between multiple substations). The long term goal is to do security research on substation networking, but that will come after we've established an accurate simulation.

Quick run down on OSI layers

<img width="354" alt="image" src="https://github.com/user-attachments/assets/6e3668ae-0ddc-4a6a-b389-ae99b176f639" />

### DNP3

DNP3 is a specialized networking protocol made for communication within a substation. We use DNP3 over the TCP/IP stack, but DNP3 can also run independently of TCP/IP, using its own link layer and transport layer. DNP3 packets still contain this link and transport layer information as a historic relic.

* Important Links
> Networking branch - https://github.com/cps-vip/cps-cosimulation-env/tree/Networking_team
<img width="400" alt="image" src="https://github.com/user-attachments/assets/abbf307a-cc55-436a-9923-5a6397747b44" />

> Master file - https://github.com/cps-vip/cps-cosimulation-env/blob/Networking_team/device_modeling/src/station_level/master.py
<img width="304" alt="image" src="https://github.com/user-attachments/assets/2d0dd403-e9a6-45b0-8f2b-cdd4a64d17ca" />

> Outstation - https://github.com/cps-vip/cps-cosimulation-env/blob/Networking_team/device_modeling/src/dnp3/dnp3_outstation.py
<img width="322" alt="image" src="https://github.com/user-attachments/assets/66c44dad-de71-4a86-9888-0b198f495dca" />

There are two ways to call the Rust library from Python:

1) Use a third-party library like PyO3 and Maturin to directly call Rust from Python, or
2) Utilize one of the existing foreign function interfaces (FFI)

Kaden used the 2nd option

The Rust library exposes functions that you can call from C, which we then call from Python. Kaden created an [example repo](https://github.com/cps-vip/dnp3-example) to demonstrate this working.

<img width="876" alt="image" src="https://github.com/user-attachments/assets/b441df43-5d2f-49d4-9791-b1b3cd4f10d8" />

* Where to Start

** While not necessary for what we are doing, get the simple_gridlabd_example working (see the instructions on the main README for this repo) - WORKING
** Read up on the OSI model and TCP/IP basics if you aren’t already familiar - DONE
** Learn the basics of DNP3 Take a look at the [Rust library's documentation](https://docs.stepfunc.io/dnp3/1.6.0/guide/docs/dnp3/) - WORKING
** Understand what's happening in the DNP3 [example repo](https://github.com/cps-vip/dnp3-example) - 


**Potential Areas of Work**

**Understanding DNP3 better** - Most of the stuff we’ve worked on so far hasn’t required knowing how you use DNP3 in practice since the Rust library handles all of that for us. Having someone proficient in DNP3 would be extremely useful, even if it’s just to explain details to the people who will be implementing it.

**Python API and Implementation** - We need to determine how a substation device will interface with the Rust library. This involves creating more methods in the [Outstation class](https://github.com/cps-vip/cps-cosimulation-env/blob/Networking_team/device_modeling/src/dnp3/dnp3_outstation.py) that individual devices can call.

**C work** - Since we call the Rust library through the C FFI, we need to do some work in C. This mostly involves wrapping the existing C functions in a way that’s easier to call from Python.

**HELICS integration** - Somehow, the substation needs to communicate with the rest of the cosimulation through HELICS. We need to determine how to do this. For example, does every substation device publish to HELICS, or does everything go through the Master station? Another problem here is timing - we want **DNP3 timestamps** to be consistent with the rest of the cosimulation.

**Human-Machine Interface** - Real substations have GUIs to interact with the devices in the substation. Currently, we have no progress or even a starting point for this, but it will need to be done at some point.

**Inter-substation and inter-protocol communication** - So far, we are building code around one substation and one communication protocol. In the future, we may want to be able to model multiple substations and other protocols. The current design accommodates inter-substation communication by having the Master inherit from the Substation class, and inter-protocol communication can be done through a data concentrator device. This is long-term and so lower priority.












