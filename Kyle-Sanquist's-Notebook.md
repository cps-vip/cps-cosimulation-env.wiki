# Fall 2024
## Week 1 (08/19–08/23)
### In-Class Meeting  
* I got to meet my instructors for the Cyber-Physical Systems (CPS) VIP, as well as the returning students from Spring 2024 and the other new students who are starting their VIP journey this semester.
* An overview of the project was presented. A summary of the week 1 intro presentation is as follows:
  * A **Cyber-Physical System** (CPS) is a physical system controlled by a single or set of networked computers.
  * The physical system is observed through **sensors** and _modified through **actuators** which form the **Control System**.
  * A **co-simulation** is a simulation in which models real-world separate, coupled, subsystems. For this VIP, the co-simulation we will be working with is a simulation of a **power system** as modeled below:  
    <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/Power%20System%20Simulator%20Breakdown.png" width="750">  
* The entire VIP team will be divided into two subteams:
  1. **ROS/HELICS subteam** — In charge of modeling robots made to maintain substations and building integration between ROS and HELICS frameworks
  2. **Device Modeling subteam** — In charge of developing device models of physical systems, handling network communications, and substation monitoring. 

## Week 2 (08/26-08/30)
### In-Class Meeting
* Further dive into how the co-simulation for the power system and how it works
* **Definitions**  
  * **Simulation** — Program that performs some analysis or simulates physics
  * **Federate** — Instances of the simulator that are running
  * **Model** — A simulated portion of reality managed by federate
  * **Signals/interface** — Method for passing info between federates about change in modeled reality
  * **Publication (Pub)** — Data from a federate that is passed to another federate to communicate a change
  * **Subscription (Sub)** — Data needed from a different federate for the current federate to function
* A diagram of the co-simulation:  
  <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/co-simulation.png" width="400">
* Information was also provided on various files and scripts used to operate and set up aspects of the co-simulation
  * **Helics Configuration** — HELICS can either be run using a bash or JSON file, both require the same information and function similarly but require different syntax
  * **Transmission_simulator.py** — Handles the transmission side of a power grid by loading "Transmission_json.json" and executing Powerflow periodically
  * **Transmission_json.json** — Sets various simulation parameters and establishes pubs and subs
  * **GRIDLAB-D Config** — .glm file setting up the entire distribution network, pulls out values from GRIDLAB-D Federate JSON file
  * **GRIDLAB-D Federate Config** — .json file similar to .glm file, establishes HELICS federate parameters and establishes pubs and subs.
  * Pubs and Subs are then referenced from the HELICS federate through a Python script; info is also published to GRIDLAB-D.
* VIP members were also divided into subteams and I chose the Device Modeling subteam as the network protocol work mentioned interests me and hopefully near the end of the semester I can get into the network security aspects of the subteam.
* The Device Modeling subteam also agreed to meet for a Discord call every Sunday; the topics discussed in these meetings will be documented at the end of the in-class meetings documentation.

### Device Modeling Meeting  
* **Topics discussed**
  * The Device Modeling subteam agreed to further divide into three, more concentrated subteams:
     1. **Device Modeling** — In charge of creating the simulated models of physical systems within a substation
     2. **Network Protocol Integration** — In charge of providing stable network communication between various aspects of the co-simulation
     3. **Monitoring** — In charge of real-time monitoring of substation data as well as error and problem adaptation within the simulation
  * Being interested in the networking aspects of the Device Modeling subteam, I chose to join the Networking Protocol Integration sub-subteam.
  * Being that the kickoff presentation was coming up, we divided the slides amongst ourselves to finish before we had to present. I was given the responsibility of the conclusion slide, in which I condensed a majority of the presentation into one easily digestible slide.

## Week 3 (09/02-09/06)
### In-Class Meeting
* No new information was introduced, being that the kickoff presentations for each subteam were today!
* The Device Modeling presentation went well, aside from a few key members not showing up to present. I presented my conclusion slide and I feel I delivered it effectively.
### Device Modeling Meeting
* Go through installation in README on GitHub repo. Will attempt before class and update notebook with progress under this note.
0. Installing WSL
    * Following [this tutorial](https://learn.microsoft.com/en-us/windows/wsl/install) I was able to successfully install WSL and set up my Unix account for my distribution.  
        <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/ubuntu success.png" width="400">    
1. Installing nix
    * Using the command `$ sh <(curl -s -L https://nixos.org/nix/install) --daemon`, nix was successfully installed without problem.  
        <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/nix success.png" width="400">  
2. nix Development Environment
    * I enabled `nix develop` in `nix.conf` using the `gedit` text editor
    * After cloning the repo, and attempting to run the `nix develop` command, I come across the following error  
        <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/nix dev error.png" width="400">  
    * Error subsided on its own
3. Pulling Submodules
    * HELICS and gridlab-d directories have been populated successfully  
        <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/helics ls.png" width="400">  
        <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/gridlab ls.png" width="400">  
4. Building HELICS and Gridlab-d
    * HELICS and Gridlab-d built successfully
  
## Week 4 (09/09-09/13)
### In-Class Meeting
* The Networking subteam created a Trello allowing us do divide ourselves among tasks.
* Still struggling to run the `run_example.sh`, getting a new error now, will hopefully find a solution next week.  
    <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/run_example error.png" width="600">  
### Device Modeling Meeting
* The Trello was populated with three tasks, I chose the task, "Research Rust-based DNP3 implementation," sounds to be the most interesting to me, however not sure how much research I'll get done considering I'm new and have no clue about DNP3.'

## Week 5 (09/16-09/20)
### In-Class Meeting
* The error mentioned in the In-Class Meeting for week 4 was caused by HELIC's inability to shut down after using CTRL+C to stop the simulation.
* This was solved with a simple `sudo kill -9 {pid}`.
* We have now encountered a new problem where the broker connects and the federate relay is registered, however, after registering the subscription, the example script freezes
    <img src="https://github.com/kSanquist/cps-notebook-res/blob/main/example freeze.png" width="600">
* Upon looking into the log files, I found that in the DistributionSim log file, I found an error stating: `./run_example.sh: line 22: gridlabd: command not found`
### Device Modeling Meeting
* Loren