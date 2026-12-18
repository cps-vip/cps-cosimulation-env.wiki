# Fall 2026
## Week 1

### Entry 1
**Goal:** Get oriented with the VIP teams and learn the fundamentals of ROS and HELICS.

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
* Example of the ROS pub/sub pattern (one publisher, multiple subscribers on a topic):

```mermaid
flowchart LR
  N1["Node: lidar_driver"] -->|publishes| T(["/scan topic"])
  T -->|subscribes| N2["Node: slam"]
  T -->|subscribes| N3["Node: nav2"]
```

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
* Diagram of how our federation is structured:

```mermaid
flowchart LR
  GLD["GridLAB-D federate<br/>(grid physics)"] <-->|pub/sub| B((HELICS broker))
  ROS["ROS federate<br/>(robot)"] <-->|pub/sub| B
```

### Entry 2
**Goal:** Understand CPS fundamentals and the controller platforms used across the course.

* Covered CPS fundamentals and course logistics.
* CPS definition:
  * A physical system controlled by networked computers.
  * Sensors observe system state.
  * Actuators modify system state.
  * Together this forms a feedback control loop.

```mermaid
flowchart LR
  P["Physical system"] -->|state| S["Sensors"] --> C["Controller"] --> A["Actuators"] -->|modify state| P
```

* Controller types used across CPS platforms:

| Controller | Software | Languages | Typical use |
|---|---|---|---|
| CPU | Full OS | Any | General compute, high-level logic |
| MCU | RTOS or bare metal | C/C++/Rust | Low-level device control |
| PLC | Ruggedized MCU | Ladder logic/C | Industrial settings |
| FPGA | Reconfigurable hardware | VHDL/Verilog | Precise timing, parallel I/O |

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

## Week 2

### Entry 3
**Goal:** Learn how the cosimulation stack is configured and launched.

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
* General structure of a federate config (illustrative, not copied from our repo):

```json
{
  "name": "ros_federate",
  "coreType": "zmq",
  "period": 1.0,
  "offset": 0.0,
  "timeDelta": 1.0,
  "publications": [{ "key": "robot/status", "type": "string" }],
  "subscriptions": [{ "key": "control_center/fault_location", "type": "string" }]
}
```

* GridLAB-D's `.glm` file:
  * Sets up the whole distribution network.
  * The piece that matters for integration is `helics_msg`.
  * `helics_msg` points to that federate's own JSON config.

```
object helics_msg {
    name gld_federate;
    configure gld_config.json;
}
```

* Two ways to launch a HELICS run:
  * A shell script that starts each program separately, each program has to know how to talk to HELICS itself.
  * A single `cosim_runner.json` that lists all federates and their exec commands (we don't use this one).
* General pattern of the shell script approach (illustrative):

```bash
helics_broker -f 2 &          # broker expects 2 federates
gridlabd model.glm &          # GridLAB-D federate
python3 ros_federate.py &     # ROS federate
wait
```

### Entry 4
**Goal:** Understand the physical robot's architecture and the semester task list.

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

```mermaid
flowchart LR
  PI["Raspberry Pi<br/>(Nav2 + EKF)"] -->|wheel commands| STM["STM32"]
  STM -->|sensor data| PI
  L["LIDAR"] --> STM
  I["IMU"] --> STM
  E["Wheel encoders"] --> STM
  STM -->|PWM| M["Motors"]
```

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

```python
def naive_check(guess, secret):
    for g, s in zip(guess, secret):
        if g != s:
            return False   # exits early, so runtime leaks how many chars matched
    return len(guess) == len(secret)
```

  * PUFs (Physical Unclonable Functions):
    * Use transistor variation to generate a random number.
    * That number is reproducible for a given chip.
    * That number is unique to that chip.
    * Used for key generation/storage.
    * Used for device authentication.

## Week 3

### Entry 5
**Goal:** Research last semester's work to prepare for the kickoff presentation.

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

```mermaid
flowchart LR
  R["Relay"] <--> B((Broker))
  T["Transmission"] <--> B
  D["Distribution"] <--> B
  B <--> CC["Control Center<br/>(Python)"]
  B <--> RF["ROS2 federate"] --> G["Gazebo robot"]
```

* Mission 1 flow:

```mermaid
sequenceDiagram
  participant GLD as GridLAB-D
  participant H as HELICS broker
  participant CC as Control Center
  participant R as ROS/NAV2
  GLD->>H: open line fault
  H->>CC: fault data
  CC->>H: fault location
  H->>R: navigation goal
  R->>R: drive to fault in Gazebo
```

* Summary of last semester's missions:

| Mission | Description | Status |
|---|---|---|
| 1 | GridLAB-D generates a fault, Control Center detects it and messages ROS via HELICS, robot navigates to the fault in Gazebo | Done |
| 1.5 | Thermal Monitor federate estimates transformer temperature from current draw, robot does a 360° thermal scan at the fault | Done |
| 2 | Move from simulation to a physical robot | In progress |

* Mission 2 details:
  * Chassis revamp.
  * Custom STM32H723 PCB.
  * Pi/STM32 serial comms over cmd/vel.
  * LIDAR + IMU added for SLAM.
  * Kalman filtering via ROS2's `robot_localization` package.
  * EKF combines IMU + quadrature encoder data.

### Entry 6
**Goal:** Research last semester's work to prepare for the kickoff presentation (continued).

* Presentation prep with the team.
* Divided up sections with Favour, Txaber, and Rishika.
* Built the "where we left off" slides using the Entry 5 research.
* Reviewed the grading rubric on Canvas ahead of next class.
* Mission 2 items we agreed to carry forward:

| Unfinished item | What's left |
|---|---|
| Custom PCB | Footprints, layout, expansion headers |
| Pi/STM32 comms | Define serial protocol, implement both sides |
| Sensor fusion | Fuse IMU + encoder odometry in the EKF |

* Order these depend on each other:

```mermaid
flowchart LR
  A["Finish PCB"] --> B["Pi to controller comms"] --> C["Sensor fusion (EKF)"] --> D["NAV2 on physical robot"]
```

## Week 4

### Entry 7
**Goal:** Build the `cps-cosimulation-env` repo locally on an M2 Mac.

* Spent some time on the device modeling team's repo (`cps-cosimulation-env`).
* This is outside our team's scope, but wanted to see the build through.
* Setup steps followed:

```bash
sh <(curl -s -L https://nixos.org/nix/install) --daemon
sudo nano /etc/nix/nix.conf   # add the line below
git submodule update --init --recursive
nix develop
make all-install
```

* Line added to `/etc/nix/nix.conf` to enable flakes:

```
experimental-features = nix-command flakes
```

* Build results:
  * HELICS built clean.
  * GridLAB-D compiled, only legacy-code warnings.
  * `gridlabd` crashed at runtime:

```
dyld: missing LC_UUID load command
```

### Entry 8
**Goal:** Debug the `LC_UUID` runtime crash in the GridLAB-D build.

* Debugging steps:
  * Ran `otool` to check the binary's load commands:

```bash
otool -l gridlabd | grep LC_UUID
```

  * No output, confirmed the UUID was genuinely missing.
  * Tried `codesign -f -s -`, didn't fix it, that regenerates a signature, not linker metadata.
  * Forced the link through Apple's native linker instead of nix's bundled one:

```
-fuse-ld=/usr/bin/ld
```

  * Confirmed via verbose build output that the flag was actually applied.
  * Still no UUID.
  * Traced it to a stray beta SDK: `MacOSX26.5.sdk`.
  * nix's clang was resolving to that instead of the real `MacOSX.sdk`.
  * Likely caused by being on the macOS 26 beta.
  * Manually relinked against the correct SDK path.
  * Got further, but UUID still isn't showing up.
* Approaches tried so far:

| Attempt | Result |
|---|---|
| `codesign -f -s -` | No change, only affects signature |
| `-fuse-ld=/usr/bin/ld` | Flag applied, still no UUID |
| Relink against correct SDK | Got further, still no UUID |

* Status: unresolved for now, parking it since it's not our team's branch.

## Week 5

### Entry 9
**Goal:** Present the semester plan and define my role on the Robot Design subteam.

* Gave our ROS/HELICS kickoff presentation and finalized the direction for the semester.
* Main semester goal: move the existing work from simulation onto a physical inspection robot that can navigate around the classroom.

```mermaid
flowchart LR
  SIM["Gazebo robot<br/>(works)"] --> PHYS["Physical robot<br/>(this semester)"] --> AUTO["Auto deploy on fault<br/>(future)"]
```

* Team split:

```mermaid
flowchart TD
  T["ROS/HELICS team"] --> RD["Robot Design<br/>Txaber, Rishika, Aditi"]
  T --> NF["Navigation + Fault Detection<br/>Favour, Ryo"]
  RD --> A["Chassis + electronics"]
  RD --> B["Custom PCB"]
  RD --> C["Pi to controller comms"]
  NF --> D["Simulation + Nav algorithms"]
  NF --> E["Port navigation onto physical robot"]
```

* My subgroup (Robot Design) is responsible for designing, building, and testing the physical substation inspection robot.
* The current robot design is a ground traversal robot:
  * Wheeled platform that can move around a substation environment.
  * Intended to allow remote inspection of faults.
  * Eventually should be automatically deployed after a fault is detected.

### Entry 10
**Goal:** Review the current PCB design and identify what's left to finish.

* Went through the current PCB design and what still needs to be completed.
* PCB status:

| Item | Status |
|---|---|
| First design review | Done |
| Encoders (wheel motion) | Added |
| Motor drivers | Added |
| Buck converters (power regulation) | Added |
| Switches + status LEDs | Added |
| Footprint assignment | Remaining |
| PCB layout | Remaining |
| Expansion headers | Remaining |

* Block diagram of what the board connects:

```mermaid
flowchart LR
  BAT["Battery"] --> BUCK["Buck converters"] --> RAIL["Regulated rails"]
  RAIL --> MCU["Controller"]
  MCU --> MD["Motor drivers"] --> MOT["Motors"]
  ENC["Encoders"] --> MCU
  SW["Switches"] --> MCU
  MCU --> LED["Status LEDs"]
  MCU --> HDR["Expansion headers (to add)"]
```

* One important goal is making the board flexible enough to connect the sensors and other components that will be needed later in the semester.

## Week 6

### Entry 11
**Goal:** Map out the control data flow between NAV2, the Pi, and the motor controller.

* Looked more closely at how the Raspberry Pi and STM32 will communicate.
* Planned control flow:
  * NAV2 outputs the robot's desired forward and rotational velocity.
  * The Raspberry Pi receives those velocity commands.
  * The commands have to be converted into individual wheel velocities.
  * Those wheel commands are then sent to the STM32 through serial communication.
  * The STM32 handles the lower-level motor control.

```mermaid
flowchart LR
  N["NAV2"] -->|/cmd_vel| P["Pi bridge node"]
  P -->|UART wheel speeds| S["STM32"]
  S -->|PWM| M["Motors"]
  S -->|encoder ticks| P
```

* One command cycle step by step:

```mermaid
sequenceDiagram
  participant N as NAV2
  participant P as Pi bridge
  participant S as STM32
  N->>P: /cmd_vel (v, ω)
  P->>P: convert to wheel speeds
  P->>S: UART packet
  S->>S: PID loop, PWM to motors
  S->>P: encoder ticks
  P->>N: odometry (through EKF)
```

* This creates a bridge between ROS2/NAV2 on the Raspberry Pi and the physical motors controlled by the STM32.

### Entry 12
**Goal:** Understand how localization will work on the physical robot.

* Reviewed the localization side of the system:
  * Kalman filtering combines noisy sensor measurements with a model/prediction of the robot's state.
  * ROS2's `robot_localization` package will handle the filtering.
  * Sensor data has to be provided in the correct ROS2 message format.
  * The filter updates TF transforms that NAV2 uses for localization and navigation.

```mermaid
flowchart LR
  PRED["Predict<br/>(motion model)"] --> UPD["Update<br/>(fuse odom + IMU)"] --> EST["State estimate<br/>(x, y, θ)"] --> PRED
```

* Example starting config for fusing wheel odometry and IMU (illustrative, needs tuning). Each `_config` array is x, y, z, roll, pitch, yaw, vx, vy, vz, vroll, vpitch, vyaw, ax, ay, az:

```yaml
ekf_filter_node:
  ros__parameters:
    frequency: 30.0
    two_d_mode: true
    odom0: /odom
    odom0_config: [false, false, false, false, false, false,
                   true,  true,  false, false, false, true,
                   false, false, false]
    imu0: /imu
    imu0_config:  [false, false, false, false, false, true,
                   false, false, false, false, false, true,
                   true,  false, false]
```

* Remaining localization/control work:
  * Tune the Extended Kalman Filter measurement and process covariances.
  * Fuse wheel odometry with IMU data.
  * Tune SLAM to generate a more stable classroom map.
  * Tune the PID control loop used for wheel velocity.
* Main challenge for this semester is translating everything that already works in simulation into reliable behavior on the physical robot.

## Week 7

### Entry 13
**Goal:** Work out how NAV2 velocity commands become individual wheel commands.

* Continued work on the Robot Design side with Txaber and Rishika.
* Differential drive kinematics:
  * NAV2 publishes on `/cmd_vel` as a `geometry_msgs/Twist` message.
  * Only two fields matter for a ground robot: `linear.x` (forward velocity, m/s) and `angular.z` (rotation rate, rad/s).
  * Need to convert these into individual left/right wheel velocities.
  * L = track width (distance between the two wheels), r = wheel radius.
  * Robot parameters we still need to measure on the physical chassis: track width and wheel radius.

```python
def cmd_vel_to_wheels(v, omega, L, r):
    v_left  = v - omega * L / 2   # m/s
    v_right = v + omega * L / 2   # m/s
    return v_left / r, v_right / r  # wheel angular velocity, rad/s
```

* Worked example with placeholder dimensions (real L and r still need measuring):

```
v = 0.5 m/s, ω = 1.0 rad/s, L = 0.40 m, r = 0.08 m
v_left  = 0.5 - (1.0 × 0.40 / 2) = 0.30 m/s  →  3.75 rad/s
v_right = 0.5 + (1.0 × 0.40 / 2) = 0.70 m/s  →  8.75 rad/s
```

* Positive ω (turning left) makes the right wheel spin faster, which matches what we'd expect.

### Entry 14
**Goal:** Plan the Pi to controller serial protocol and the feedback path.

* Pi runs a ROS2 node that subscribes to `/cmd_vel`, does the conversion, and sends wheel speeds over UART.
* Proposed packet format (not finalized):

| Byte(s) | Field | Notes |
|---|---|---|
| 0 | Start byte | Fixed value so the receiver can find the packet start |
| 1–2 | Left wheel speed | Fixed-size signed value |
| 3–4 | Right wheel speed | Fixed-size signed value |
| 5 | Checksum | Catches corrupted packets |

```
packet = [START, L_hi, L_lo, R_hi, R_lo, CHK]
CHK    = L_hi XOR L_lo XOR R_hi XOR R_lo
```

* Also need a timeout on the controller side: if no command arrives within a set window, stop the motors.
  * Safety measure so the robot doesn't keep driving if the Pi crashes or the cable disconnects.

```
on valid packet: last_rx = now
every control tick:
    if now - last_rx > TIMEOUT:
        set both motor speeds to 0
```

* Feedback path (controller → Pi):
  * Controller reads the quadrature encoders and sends wheel ticks/velocities back to the Pi.
  * Pi converts these into a `nav_msgs/Odometry` message.
  * This odometry is what feeds into `robot_localization`'s EKF along with the IMU.
* PCB progress:
  * Working on getting a ready made PCB.
  * Hardware side of things going to add header and see if any new parts need to be printed to accommodate for our new PCB.

## Week 8

### Entry 15
**Goal:** Draft a PCB design based on last year's board and current specs.

* Working on drafting a PCB design based on last year's PCB and current specifications.
* Do research on making an STM32 blank and keeping it inactive until the module is further developed.
* Use Sabina's notebook for PCB reference. See reference images below.

<img width="1002" height="1042" alt="image" src="https://github.com/user-attachments/assets/78c9f14f-e166-438b-8a58-22dfc12afcac" />

<img width="932" height="896" alt="image" src="https://github.com/user-attachments/assets/74007c1f-0c5b-4ac5-82a3-f26fbc2a60c3" />

### Entry 16
**Goal:** Modify the chassis for the updated wheel arrangement.

<img width="2160" height="2880" alt="image" src="https://github.com/user-attachments/assets/e90d9c6e-cde9-4d5a-8b59-9a2ce0b2ad8a" />

* Worked on the physical robot chassis, focusing on wheel placement and the changes needed for the updated wheel arrangement.
* Repositioned the wheels so that we could use the existing rod without cutting it.
  * Instead of shortening the rod, we adjusted where the wheels sit on the chassis to accommodate its current length.
  * This allowed us to keep the rod intact while changing the wheel placement.
* Drew two new mounting hole locations for the front wheels.
  * These markings account for the planned changes to the wheel arrangement.
  * So far, we have drawn the hole locations; drilling and installing the replacement wheels are still pending.
* Planned to remove the existing wheels on one side and replace them with smaller wheels.
  * The smaller wheels will require different mounting positions, which is why we had to redraw the holes.
  * The updated markings are intended to accommodate the replacement wheels rather than reuse the original mounting locations.
* Next steps:
  * Confirm the dimensions of the smaller wheels.
  * Check the marked hole locations against the replacement wheel assemblies.
  * Verify the fit and clearance before drilling the holes and mounting the wheels.

## Week 9

### Entry 17
**Goal:** Decide between reusing last year's PCB design or drafting a new one.

* Continued brainstorming PCB options for the robot alongside the ongoing chassis modifications.
* Currently leaning toward using last year's design, but the decision is not finalized until it's checked against current hardware requirements.
* Earlier notebook work identified motor drivers, encoder connections, buck converters, switches, and status LEDs as parts of that design.

```mermaid
flowchart TD
  A["Last year's PCB"] --> B{"Meets current specs?"}
  B -->|yes| C["Reuse, add expansion headers"]
  B -->|no| D["Modify affected sections"]
  D --> E{"Changes too large?"}
  E -->|no| C
  E -->|yes| F["Draft a new board"]
```

* Checklist before committing to the previous design:

| Area to check | Question | Status |
|---|---|---|
| Pi ↔ controller connection | Does the existing connector/pinout still fit? | To check |
| Motor drivers + encoders | Do they match our current motors/encoders? | To check |
| Expansion headers | Room for sensors/additional hardware? | To check |
| Power | Are the regulators sized for everything we're adding? | To check |

### Entry 18
**Goal:** Figure out where the PCB will mount on the updated chassis.

* Need to consider how the PCB will be mounted on the chassis.
  * The updated wheel arrangement should be taken into account when choosing a board location.
  * We need enough space for the board, mounting hardware, and wiring to the motors and other components.
* Rough top-down layout of the current chassis (approximate, from the build photo):

```
+-------------------------------------------------+
| (W)  shaft + pulley    encoders    pulley  (W)  |
|            motor drivers x2                     |
|           [RIGHT motor][LEFT motor]             |
|                               buck converter    |
|  controller | breadboard | terminal blocks      |
| (W)                                       (W)   |
+-------------------------------------------------+
  (W) = wheel
```

* The bottom section (controller, breadboard, terminal blocks) is the most likely spot for the PCB, since the board would replace most of that wiring.
* Mounting considerations:

```
- board footprint must fit between rear wheel pulleys
- leave clearance for belt paths on both sides
- short wire runs to motor drivers and encoders
- standoffs so the board isn't flat on the wood
```

* Next step is to compare the previous design with our current specifications and identify any changes needed before moving forward.

## Week 10

### Entry 19
**Goal:** Present midterm progress and document the switch from the STM32 to the PYNQ-Z2.

* Gave the ROS/HELICS midterm presentation (Fall 26).
* Biggest change since kickoff: the STM32 is being replaced with an AMD PYNQ-Z2 (Zynq-7000 SoC).
  * Zynq = ARM Cortex-A9 processing system (PS) + FPGA programmable logic (PL) on one chip.
  * The PL will implement the hardware interfaces (encoders, PWM) and expose them as memory-mapped registers.
  * The PS runs our Rust firmware, using the Embassy HAL and the Zynq 7000 embedded Rust crates.
  * The Rust side handles sensor data, timing, PID control, and Pi communication.

```mermaid
flowchart LR
  PI["Raspberry Pi<br/>(ROS2 + NAV2)"] <-->|link TBD| PS["Zynq PS<br/>(Rust, Embassy HAL)"]
  PS <-->|memory-mapped registers| PL["Zynq PL<br/>(FPGA logic)"]
  PL --> MD["Motor drivers"]
  ENC["Encoders"] --> PL
```

* Updated architecture vs. what was planned at kickoff:

| Layer | Kickoff plan | Current plan |
|---|---|---|
| High-level nav | Raspberry Pi (ROS2 + NAV2) | Raspberry Pi (ROS2 + NAV2) |
| Motor controller | STM32H723 | PYNQ-Z2 (Zynq-7000) |
| Low-level I/O | STM32 peripherals | Custom FPGA logic in the PL |
| Firmware | C on STM32 | Rust (Embassy HAL) on the Cortex-A9 |
| Pi link | Pi ↔ STM32 serial | Pi ↔ PYNQ-Z2 (to be established) |

* Robot hardware status as of the midterm:

| Item | Status |
|---|---|
| Shaft | Fixed |
| Wheel reprints | Done |
| Shaft holder CAD model | Done, needs printing |
| McMaster wheels | Need to assemble |
| PCB | Must be finished to test the old setup |

* Updated Mission 2 order:

```mermaid
flowchart LR
  A["Add wheels"] --> B["Tidy wiring"] --> C["Print PCB"] --> D["Test old setup"]
  D --> E["Firmware for PYNQ-Z2"] --> F["Pi to PYNQ-Z2 comms"] --> G["LIDAR + IMU for SLAM"] --> H["NAV2 in classroom"]
```

### Entry 20
**Goal:** Define the FPGA peripherals the Rust HAL needs: two quadrature encoder interfaces and two PWM generators, all memory-mapped.

* Txaber sent over the FPGA requirements for the HAL. Two peripheral types are needed, one per motor (so 4 blocks total):
  1. **Quadrature encoder interface:** read the wheel encoder signals, filter out bounce/noise, and keep a running count in a register.
  2. **PWM generator:** turn numeric speed commands from the CPU into timed PWM signals for the motor drivers, forward and reverse, without damaging hardware.
* Both need to be mapped to registers that the Rust code can read/write through memory.

```mermaid
flowchart LR
  subgraph PS["Zynq PS (Cortex-A9)"]
    R["Rust HAL"]
  end
  subgraph PL["Zynq PL (FPGA fabric)"]
    REG["AXI4-Lite register file"]
    QL["Quadrature IF (left)"]
    QR["Quadrature IF (right)"]
    PWL["PWM gen (left)"]
    PWR["PWM gen (right)"]
  end
  R <-->|AXI4-Lite| REG
  EL["Left encoder A/B"] --> QL --> REG
  ER["Right encoder A/B"] --> QR --> REG
  REG --> PWL --> DL["Left motor driver"]
  REG --> PWR --> DR["Right motor driver"]
```

#### Quadrature encoder interface
* Encoder: Taiss 600 P/R optical encoder, two channels (A and B) 90° out of phase.
* Counting every edge on both channels (4x decoding) gives 600 × 4 = **2400 counts per revolution**, which matches the "600 counts = quarter turn" spec.

```mermaid
stateDiagram-v2
  direction LR
  s00: AB = 00
  s01: AB = 01
  s11: AB = 11
  s10: AB = 10
  s00 --> s01: +1
  s01 --> s11: +1
  s11 --> s10: +1
  s10 --> s00: +1
```

* Going around the cycle the other way counts -1. Which direction is "forward" depends on wiring, so it gets checked on the robot.
* Processing pipeline per encoder:
  1. **2-FF synchronizer** on A and B, since they're asynchronous to the FPGA clock (prevents metastability).
  2. **Glitch filter:** a new level is only accepted once it has been stable for N consecutive clocks. This handles bounce and noise.
  3. **State decoder:** compare previous AB to current AB.
  4. **Signed 32-bit up/down counter**, exposed as a read-only register.

```
prev = {A_prev, B_prev};  curr = {A, B}
00→01, 01→11, 11→10, 10→00      : count += 1
00→10, 10→11, 11→01, 01→00      : count -= 1
no change                       : hold
00↔11 or 01↔10 (both bits flip) : illegal, set error flag, don't count
```

* Sizing the filter window: counts/sec = (RPM / 60) × 2400.
  * Example: at 600 RPM that's 24,000 counts/s, about 42 µs between edges.
  * At a 100 MHz PL clock, a 1 µs filter (N = 100) is still ~40x shorter than the time between edges, so real edges aren't lost.
  * TODO: measure the actual max wheel RPM and confirm N.
* Hardware note: these encoders are typically open-collector outputs, so they need pull-up resistors. PYNQ-Z2 I/O is 3.3 V, so the pull-ups must go to 3.3 V, not 5 V. Verify against the datasheet before wiring.

#### PWM generator
* Counter runs from 0 to PERIOD-1. Output is high while counter < DUTY.
* At a 100 MHz clock, PERIOD = 5000 gives **20 kHz** PWM. That's above audible range, so no motor whine.
* Safety features so we don't fry the hardware:
  * **Duty clamp:** duty can never exceed a configured MAX_DUTY.
  * **Shadow register:** new duty values only take effect at the start of a period, so no glitchy partial pulses.
  * **Direction-change brake:** when the direction bit flips, force duty to 0 for a short interval before reversing. This avoids current spikes in the driver.
  * **Watchdog:** if the CPU doesn't write a command within a timeout, the outputs disable. Same idea as the serial timeout from Entry 14.
  * **Enable bit:** outputs stay off at reset until software enables them.

```
counter = (counter == PERIOD-1) ? 0 : counter + 1
if counter == 0: duty_active = min(duty_shadow, MAX_DUTY)
pwm_out = enable && !watchdog_expired && (counter < duty_active)
```

* TODO: confirm the motor driver's input style (PWM + DIR pin vs. IN1/IN2 pair) so the output stage matches.

#### Proposed register map (draft, needs agreement with Txaber/Rishika)

| Offset | Name | Access | Description |
|---|---|---|---|
| 0x00 | ENC_L_COUNT | R | Left encoder count (signed 32-bit) |
| 0x04 | ENC_R_COUNT | R | Right encoder count (signed 32-bit) |
| 0x08 | ENC_CTRL | W | bit0 = clear left, bit1 = clear right |
| 0x0C | ENC_STATUS | R | Illegal-transition error flags |
| 0x10 | PWM_PERIOD | RW | PWM period in clock cycles |
| 0x14 | PWM_L_DUTY | RW | Left duty (clamped to MAX_DUTY) |
| 0x18 | PWM_R_DUTY | RW | Right duty (clamped to MAX_DUTY) |
| 0x1C | PWM_CTRL | RW | bit0 = L enable, bit1 = L dir, bit2 = R enable, bit3 = R dir |
| 0x20 | WATCHDOG | RW | Timeout in cycles, any write kicks it |

* The base address comes from Vivado's Address Editor once the custom AXI4-Lite IP is added to the block design.
* How the Rust side would access it:

```rust
const BASE: usize = 0x43C0_0000; // placeholder, real value from Vivado Address Editor

fn reg(off: usize) -> *mut u32 { (BASE + off) as *mut u32 }

let left_ticks = unsafe { core::ptr::read_volatile(reg(0x00)) } as i32;
unsafe { core::ptr::write_volatile(reg(0x14), 2500) }; // left motor at 50% duty
```

#### Splitting the work

| Piece | Notes |
|---|---|
| Quadrature encoder IF (×2) | Same module instantiated twice |
| PWM generator (×2) | Same module instantiated twice |
| AXI4-Lite wrapper + register map | Shared; whoever finishes first integrates |

* Txaber offered to take one of the two pieces.
* Next steps:
  * Decide the split with Rishika and Txaber.
  * Measure max wheel RPM and check the motor driver datasheet.
  * Finalize the register map so the Rust HAL and the FPGA logic agree.

## Week 11

### Entry 21
**Goal:** Get the chassis rebuild closer to done so the robot can be tested with the new board.

* Spent the week on the physical robot with Txaber and Rishika.
* Done so far:
  * Added the McMaster wheels.
  * Designed new back wheels and the shells that go around them.
  * Prints and the new assembly are on their way.
  * Rewired the robot.
  * Printed supplemental shafts.
* Hardware status compared to the midterm (Entry 19):

| Item | Midterm | Now |
|---|---|---|
| McMaster wheels | Need to assemble | Added |
| Back wheels + shells | Not started | Designed, prints on the way |
| Shafts | Holder CAD done, needs printing | Supplemental shafts printed |
| Wiring | Needs tidying | Rewired, still needs reorganizing |
| PCB | Must be finished | First design review done, not printed yet |

* Still left on the chassis:
  * Remove unused parts.
  * Fix the remaining parts onto the board.
  * Build out the chassis (maybe add some design on it).
  * Reorganize the wiring.
  * Test on the robot.
* Why the wheel change matters for the software side:
  * The kinematics from Entry 13 depend on wheel radius r and track width L.
  * New wheels mean the placeholder values (r = 0.08 m, L = 0.40 m) definitely need to be remeasured.
  * The encoder count to distance conversion also depends on r:

```
distance per count = 2πr / 2400
example with placeholder r = 0.08 m:
2π(0.08) / 2400 = 0.503 / 2400 ≈ 0.21 mm per count
```

  * So even a few mm of error in r shows up as drift in odometry, which then feeds bad data into the EKF (Entry 12).
* PCB side:
  * First design review is done.
  * Motor drivers and buck converters are on the board.
  * Next is testing the circuit on a breadboard to validate it before printing.
  * Encoder section still needs to be finished and validated.
* Breadboard validation plan before printing:

| Check | What we're looking for |
|---|---|
| Buck converter output | Correct rail voltage under load, no big ripple |
| Motor driver | Responds to PWM, both directions work |
| Encoder inputs | Clean A/B edges at 3.3 V (pull ups to 3.3 V, not 5 V, per Entry 20) |
| Grounding | Common ground between battery, drivers, and the PYNQ-Z2 |

```mermaid
flowchart LR
  A["Breadboard test"] --> B["Finish encoder section"] --> C["Print PCB"] --> D["Mount on chassis"] --> E["Test on robot"]
```

### Entry 22
**Goal:** Wrap up the FPGA peripherals from Entry 20 and check them against the requirements.

* Both peripheral types from Entry 20 are now done in the PL.
* Quadrature encoder interface:
  * Filters noise and bounce before decoding.
  * Decodes at 2400 counts per wheel revolution (4x decoding of the 600 P/R encoder).
  * Keeps a signed count in a register the CPU can read.
* Motor PWM channels:
  * Each wheel takes a signed duty command, so the sign carries direction.
  * This is simpler for the HAL than the separate direction bit in the Entry 20 draft register map.
  * Built in protection: motors are off at reset, duty is clamped, plus the other safety features from Entry 20.
* How a signed duty command turns into a PWM output (pseudocode):

```
cmd       = signed duty from CPU          // e.g. -2500 to +2500
dir       = (cmd < 0)                     // sign → direction
magnitude = min(|cmd|, MAX_DUTY)          // duty clamp
if dir changed: magnitude = 0 for brake interval
pwm_out   = enable && (counter < magnitude)
```

* Worked example at 20 kHz (PERIOD = 5000 from Entry 20):

```
cmd = +2500 → forward, 2500/5000 = 50% duty
cmd = -1250 → reverse, 1250/5000 = 25% duty
cmd = +6000 with MAX_DUTY = 4500 → clamped to 4500 = 90% duty
```

* How the CPU gets wheel speed from the signed count:
  * Read the count twice, Δt apart, and take the difference.
  * Because the count is signed 32-bit, subtracting with wrapping arithmetic still gives the right Δ even if it rolls over.

```
ω_wheel = (Δcount / 2400) × 2π / Δt      // rad/s
example: Δcount = 120 over Δt = 0.02 s
ω = (120 / 2400) × 2π / 0.02 ≈ 15.7 rad/s
```

  * This ω is what goes back to the Pi to build `nav_msgs/Odometry` (Entry 14).
* Requirements check against Txaber's list:

| Requirement | Status |
|---|---|
| Read encoder A/B and filter bounce/noise | Done |
| Running count in a register | Done (signed) |
| Speed command to PWM, forward and reverse | Done (signed duty) |
| Don't damage hardware | Off at reset, duty clamp |
| Memory mapped for the Rust HAL | Registers done, PS access still to be confirmed |

```mermaid
flowchart LR
  ENC["Encoder A/B"] --> F["Filter + decode"] --> CNT["Signed count register"] --> PS["Rust HAL reads"]
  PS2["Rust HAL writes"] --> DUTY["Signed duty register"] --> CLAMP["Clamp + reset safety"] --> PWM["PWM to motor driver"]
```

## Week 12

### Entry 23
**Goal:** Present our final progress and document where the processor side ended up.

* Gave the ROS/HELICS final presentation (Fall 26).
* Main goal stayed the same: run a line inspection robot using ROS in the classroom.
* Zynq-7000 processor side:
  * Processor logic is completed.
  * Ran local tests to verify the HAL functions on the board.
  * The program persists on the board after a power cycle, so it doesn't need to be reloaded every time.
* How a Zynq normally keeps a program across power cycles (general pattern, illustrative):
  * The boot ROM loads a first stage bootloader (FSBL) from the SD card or flash.
  * The FSBL configures the PS, loads the FPGA bitstream into the PL, then jumps to the application.
  * These get packaged together into one boot image.

```mermaid
flowchart LR
  ROM["Boot ROM"] --> FSBL["FSBL"] --> BIT["Load bitstream<br/>into PL"] --> APP["Rust application<br/>on Cortex-A9"]
```

* What "verifying the HAL locally" looks like, testing each function on its own before connecting anything (illustrative):

```rust
// set a small duty, read it back, then disable
hal.set_duty(Wheel::Left, 500);
assert_eq!(hal.get_duty(Wheel::Left), 500);
hal.disable_all();

// clear the count and make sure it reads zero
hal.clear_count(Wheel::Left);
assert_eq!(hal.read_count(Wheel::Left), 0);
```

* Navigation + Fault Detection side (Favour, Ryo):
  * The robot can move to a specific location commanded from ROS2.
  * More testing is planned so it can move to any location.
  * Next step for them is integrating with the lower level hardware (the FPGA).
* Where everything stands at the end of the semester:

```mermaid
flowchart LR
  ROS["ROS2 + NAV2<br/>(goal to location works)"] -->|link not tested yet| PS["Zynq PS<br/>(HAL done, tested locally)"]
  PS -->|register access to confirm| PL["Zynq PL<br/>(encoder + PWM done)"]
  PL --> HW["Motors + encoders<br/>(chassis being rebuilt)"]
```

### Entry 24
**Goal:** Lay out what's left for Mission 2 going into next semester.

* Mission 2 order from the midterm (Entry 19) with progress marked:

| Step | Status |
|---|---|
| Add wheels | Done |
| Tidy wiring | Rewired, still reorganizing |
| Print PCB | Design reviewed, breadboard test next |
| Test old setup | Not yet |
| Firmware for PYNQ-Z2 | Processor logic + FPGA peripherals done |
| Pi to PYNQ-Z2 comms | Next |
| LIDAR + IMU for SLAM | Not started |
| NAV2 in classroom | Works in ROS2, not on hardware yet |

* Zynq-7000 next steps:
  * Make sure the processor can actually access the FPGA registers.
  * Establish and test Raspberry Pi to board communications.
  * Tune PID for the motors.
* First check for register access: write a known value to a RW register and read it back (illustrative):

```rust
unsafe { core::ptr::write_volatile(reg(0x10), 5000) }; // PWM_PERIOD
let p = unsafe { core::ptr::read_volatile(reg(0x10)) };
// p == 5000 means the AXI path and base address are right
// p == 0 or garbage usually means wrong base address or the IP isn't in the bitstream
```

* Pi to PYNQ-Z2 comms:
  * The packet format from Entry 14 (start byte, left/right speed, XOR checksum) can carry over.
  * The command timeout from Entry 14 stays, and it lines up with the PWM watchdog in the PL as a second layer.
* PID for wheel velocity, one loop per wheel (illustrative, gains still need tuning):

```
error    = ω_target - ω_measured        // ω_target from Entry 13 kinematics
integral = integral + error × Δt
deriv    = (error - prev_error) / Δt
duty     = Kp×error + Ki×integral + Kd×deriv
duty     = clamp(duty, -MAX_DUTY, +MAX_DUTY)
```

  * Tuning order: Kp first until it responds without oscillating, then Ki to remove steady state error, then Kd only if there's overshoot.
* Open items carried over from Entry 20:
  * Measure the actual max wheel RPM and confirm the glitch filter window.
  * Check the motor driver input style against the PWM output stage.
* Final step for Mission 2: Control Center finds the fault location and sends it to ROS, and the physical robot navigates there with NAV2.

```mermaid
flowchart LR
  A["PS reads/writes PL registers"] --> B["Pi to PYNQ-Z2 comms"] --> C["PID tuning"] --> D["LIDAR + IMU, SLAM"] --> E["NAV2 in classroom"] --> F["Fault triggered deploy"]
```