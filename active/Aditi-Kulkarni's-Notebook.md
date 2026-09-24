## Week 1

### Entry 1
* First week, went over the different teams and the responsibilities that they entail:
* Current focus of the team is simulation/analysis of substation equipment, robot coordination with substation equipment, and securing the data that controls the substations.
* Key components to get familiar with are sensors, actuators, and Control systems.
* Did background research on the fundamentals of ROS and HELICS:
  * ROS:
    * Not actually an operating system.
    * It's a middleware framework for robotics.
    * Nodes are independent processes.
    * Nodes talk to each other over topics.
    * Communication follows a publish/subscribe pattern.
    * Comes with pre-built packages for common robotics problems.
    * Most relevant one for us: Nav2, for path planning/navigation.
    * We use ROS2, not ROS1.
    * ROS2 swapped ROS1's custom transport for DDS.
    * DDS gives better real-time behavior.
    * DDS also gives better multi-robot support.
  * HELICS:
    * Stands for Hierarchical Engine for Large-scale Interoperable Co-Simulation.
    * Lets separate simulators run together.
    * Each simulator can model a different physical domain.
    * Simulators trade data with each other as they run.
    * Core vocab:
      * Federate: a simulator instance connected to HELICS.
      * Federation: the group of federates running together.
      * Broker: coordinates timing and message passing between federates.
      * Publications/Subscriptions: how federates actually exchange values.
    * For our project specifically:
      * GridLAB-D federate models the substation/grid physics.
      * ROS federate handles the robot.
      * They trade fault/command data through a broker.
      * They are not directly coupled to each other.

### Entry 2
* Covered CPS fundamentals and course logistics.
* CPS definition:
  * A physical system controlled by networked computers.
  * Sensors observe system state.
  * Actuators modify system state.
  * Together this forms a feedback control loop.
* Controller types used across CPS platforms:
  * CPUs: full OS, any programming language.
  * MCUs: RTOS or bare metal, programmed in C/C++/Rust.
  * PLCs: ruggedized MCUs for industrial settings.
  * FPGAs: reconfigurable hardware, programmed in VHDL/Verilog, used for precise timing.
* Class is split into three teams:
  * Device Modeling: builds the HELICS device/network models.
  * ROS/HELICS (ours): robot + cosim integration.
  * Device Security: protects the devices/data.
* Instructors:
  * Hayden Cook, research engineer at GTRI's CIPHER Lab.
  * Samuel Litchfield, research engineer at GTRI's CIPHER Lab.
* Grading logistics:
  * Notebook checks: 5% of grade.
  * Attendance: 5% of grade.
  * AI policy: allowed for code review/learning verification only.
  * AI policy: not allowed for writing notebook entries or presentations.

## Week 2

### Entry 3
* Got placed on the ROS/HELICS team.
* Teammates: Favour Adekola, Txaber Doria, Rishika Vunnama.
* Rest of the week: dug into the cosimulation stack in more depth.
* Power system simulator breakdown:
  * PyPower: handles power flow equations.
  * GridLAB-D: handles physics modeling of the distribution network.
  * Custom device models + ROS: our side of the simulation.
  * HELICS: ties all of the above together.
* Federate config:
  * Lives in a JSON file.
  * Sets coreName/coreType.
  * Sets timing: offset, period, timedelta.
  * Establishes pub/sub keys and their types.
* GridLAB-D's `.glm` file:
  * Sets up the whole distribution network.
  * The piece that matters for integration is `helics_msg`.
  * `helics_msg` points to that federate's own JSON config.
* Two ways to launch a HELICS run:
  * A shell script that starts each program separately, each program has to know how to talk to HELICS itself.
  * A single `cosim_runner.json` that lists all federates and their exec commands (we don't use this one).

### Entry 4
* ROS deep dive.
* Not actually an OS.
* It's a framework where nodes talk via publishers/subscribers.
* Comes with pre-packaged algorithms, e.g. Nav2 for navigation.
* Robot architecture:
  * RPi talks to an STM32.
  * STM32 reads LIDAR, IMU, and odometer data.
  * An EKF handles localization.
  * Nav2 handles navigation.
  * STM32 drives the motors.
* Semester task list:
  * Finish the custom PCB (maybe add an FPGA).
  * Get Pi/STM32 comms working.
  * Get the Pi talking to sensors.
  * Implement a Kalman filter for state estimation.
* Also sat through device security basics, as background for securing the robot's comms:
  * Side channel attacks:
    * Unintentionally leaked info, correlated to data.
    * Can come from timing, voltage, EM, even fan noise.
    * Can be used to steal the underlying data.
    * Example: a timing attack against a naive string comparison in a password check.
  * PUFs (Physical Unclonable Functions):
    * Use transistor variation to generate a random number.
    * That number is reproducible for a given chip.
    * That number is unique to that chip.
    * Used for key generation/storage.
    * Used for device authentication.

## Week 3

### Entry 5
* Background research for the kickoff presentation.
* Pulled from last semester's (Spring 26) final presentation.
* Last semester's project: SUPERGHECTTI, a substation patrol robot.
* Motivation:
  * The grid is vulnerable to weather, cyber threats, and physical attacks.
  * Human maintenance labor risks injury/electrocution.
* Last semester's architecture:
  * ROS2 robot in Gazebo simulation with NAV2.
  * Synced to HELICS + GridLAB-D through a broker.
  * A Control Center Python federate reads relay/transmission/distribution faults.
* Mission 1 (done):
  * GridLAB-D generates a fault.
  * Control Center detects it, messages ROS via HELICS.
  * Robot navigates to the fault location in Gazebo.
* Mission 1.5 (done):
  * Extended Mission 1 to overheating transformers.
  * Thermal Monitor federate estimates temperature from current draw.
  * Robot does a 360° thermal scan once it reaches the fault.
* Mission 2 (in progress last semester):
  * Moving from simulation to a physical robot.
  * Chassis revamp.
  * Custom STM32H723 PCB.
  * Pi/STM32 serial comms over cmd/vel.
  * LIDAR + IMU added for SLAM.
  * Kalman filtering via ROS2's `robot_localization` package.
  * EKF combines IMU + quadrature encoder data.

### Entry 6
* Presentation prep with the team.
* Divided up sections with Favour, Txaber, and Rishika.
* Agreed to carry forward Mission 2's unfinished pieces:
  * Finishing the PCB.
  * Pi/STM32 comms.
  * Sensor fusion.
* Built the "where we left off" slides using the Entry 5 research.
* Reviewed the grading rubric on Canvas ahead of next class.

### Entry 7
* Spent some time on the device modeling team's repo (`cps-cosimulation-env`).
* This is outside our team's scope, but wanted to see the build through.
* Setup steps followed:
```bash
sh <(curl -s -L https://nixos.org/nix/install) --daemon
sudo nano /etc/nix/nix.conf   # add: experimental-features = nix-command flakes
git submodule update --init --recursive
nix develop
make all-install
```
* Build results:
  * HELICS built clean.
  * GridLAB-D compiled, only legacy-code warnings.
  * `gridlabd` crashed at runtime: `dyld: missing LC_UUID load command`.
* Debugging steps:
  * Ran `otool -l gridlabd | grep LC_UUID`, confirmed the UUID was genuinely missing.
  * Tried `codesign -f -s -`, didn't fix it, that regenerates a signature, not linker metadata.
  * Forced the link through Apple's native linker (`-fuse-ld=/usr/bin/ld`) instead of nix's bundled one.
  * Confirmed via verbose build output that the flag was actually applied.
  * Still no UUID.
  * Traced it to a stray beta SDK: `MacOSX26.5.sdk`.
  * nix's clang was resolving to that instead of the real `MacOSX.sdk`.
  * Likely caused by being on the macOS 26 beta.
  * Manually relinked against the correct SDK path.
  * Got further, but UUID still isn't showing up.
* Status: unresolved for now, parking it since it's not our team's branch.
## Week 4

### Entry 8
* Kickoff presentation.
* [What you presented.]
* [Feedback/questions that came up.]
* ROS/HELICS team focus moving forward:
  * [Priority 1.]
  * [Priority 2.]
  * [Priority 3.]
* Mission 2:
  * [What part you are continuing.]
  * [What was already completed.]
  * [What is still missing.]
* [Your individual responsibility or task.]

### Entry 9
* Started working on [your assigned Mission 2 task].
* [Relevant component]&#58;   * [What it does.]
  * [How it connects to the rest of the robot.]
  * [Why it matters.]
* Work completed:
  * [Thing you did.]
  * [Thing you tested.]
  * [Thing you researched.]
* Issues:
  * [Problem/error.]
  * [Likely cause.]
  * [Debugging attempt.]
* Status: [where you left off].