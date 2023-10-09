# **Xin Zhao Design Notebook**

- [Schedule](#schedule)
- [Power System](#power-system)
- [Smart Grid](#smart-grid)
- [Substation](#substation)
- [IEC 61850](#iec-61850)
    - [IEC 61850 Communication Protocols](#iec-61850-communication-protocols)
- [References](#references)

---

## **Schedule**

**8/24 - 8/27**
- Based on the initial presentation from the first week, I conducted preliminary research on various topics, including substation components, ROS development, and the Cyber-Physical System.

**8/28 - 9/3**
- Watched some HELICS tutorial videos from: https://www.youtube.com/@tdc-helics9643

**9/4 - 9/10**
- Following the provided instructions, I have completed the initial setup of the environment on my Ubuntu guest system.

**9/11 - 9/17**
- Conducted preliminary research on substation hierarchy and IEC 61850.
- When I first ran the provided ```run_example.sh``` script, an error message appeared, indicating "No such file or directory." In response to this initial error, I proceeded to modify the ```run_example.sh``` shell script:

```sh
#!/bin/bash

# Set the root directory of your repository
REPO_ROOT="/home/xzhao/Desktop/cps/cps-cosimulation-env"

mkdir -p "$REPO_ROOT/results"
TIMESTAMP=$(date +%s)

BROKER_LOG="$REPO_ROOT/results/broker_$TIMESTAMP.log"
TRANSMISSION_LOG="$REPO_ROOT/results/TransmissionSim_$TIMESTAMP.log"
DISTRIBUTION_LOG="$REPO_ROOT/results/DistributionSim_$TIMESTAMP.log"

touch "$BROKER_LOG"
touch "$TRANSMISSION_LOG"
touch "$DISTRIBUTION_LOG"

# Start the HELICS broker in the background
"$REPO_ROOT/install/bin/helics_broker" -t="zmq" --federates=3 --name=mainbroker > "$BROKER_LOG" 2>&1 &

# Start Transmission simulation
cd "$REPO_ROOT/simple_gridlabd_example/Transmission"
python3 Transmission_simulator.py > "$TRANSMISSION_LOG" 2>&1 &
cd "$REPO_ROOT"

# Start Distribution simulation with gridlabd
cd "$REPO_ROOT/simple_gridlabd_example/Distribution"
gridlabd IEEE_123_feeder_0.glm > "$DISTRIBUTION_LOG" 2>&1 &
cd "$REPO_ROOT"

# Start Relay simulation
cd "$REPO_ROOT/simple_gridlabd_example/Relay"
exec python3 Relay_simulator.py
cd "$REPO_ROOT"

```

When I execute the modified ```run_example.sh``` script once again, I am able to successfully execute the example:
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/30533752/38b41666-f333-47cb-8512-aaa2ca910a93)

**9/18 - 9/24**
- Compiled the Research Documentation (https://shorturl.at/alQRY), which consists of some research questions related to `Co-simulation`, `Substation`, `IEC 61850`, `Project Architecture`, `Directory Hierarchy`, and `Design Proposals`.

**9/25 - 10/1**
- Drafted the [project directory structure](https://github.com/cps-vip/cps-cosimulation-env/blob/main/device_modeling/documentation/directory_structure.txt) for a three-level substation, without considering the Object-Oriented Programming (OOP) paradigm.
- Concluded the general process to implement co-simulation in HELICS:
    1. Define Federates:
        - Identify substation devices (e.g., Protection Relays, Bay Controllers).
        - Create Python programs for each with JSON configurations.
    2. Configure Communication:
        - Determine data exchange needs (values) between devices.
        - Specify publications (pubs) and subscriptions (subs) in federate JSONs.
    3. Create HELICS Runner JSON:
        - Develop a runner file (e.g., ```helics-config.json```) to specify:
            - HELICS broker setup.
            - Federate launch commands.
    4. Launch the Co-Simulation:
        - Run the co-simulation using the HELICS runner.
    5. Monitor and Analyze:
        - Observe device interactions and collect data.
        - Analyze results for research insights.
    6. Refine as Needed:
        - Adjust models or co-simulation setup based on findings.

- Drafted typical networked devices in a substation in Python:
```py
class NetworkedDevice:
    def __init__(self, device_name, device_type, communication_protocol):
        self.device_name = device_name
        self.device_type = device_type
        self.communication_protocol = communication_protocol
        self.status = "Inactive"  # Default status

    def activate(self):
        self.status = "Active"

    def deactivate(self):
        self.status = "Inactive"

    def get_status(self):
        return self.status

    def get_device_name(self):
        return self.device_name

    def get_device_type(self):
        return self.device_type

    def get_communication_protocol(self):
        return self.communication_protocol
```

**10/2 - 10/8**
- Revised the code to implement a three-level substation hierarchy in Python using OOP:

```py
class Device:
    def __init__(self, name: str, communication_protocol: str):
        self.name = name
        self.communication_protocol = communication_protocol
        self.status = "Inactive"  # Default status

    def activate(self):
        self.status = "Active"

    def deactivate(self):
        self.status = "Inactive"

    def get_status(self) -> str:
        return self.status

    def get_device_name(self) -> str:
        return self.name

    def get_communication_protocol(self) -> str:
        return self.communication_protocol

# Process Level Device:
class ProcessLevelDevice(Device):
    def __init__(self, name, communication_protocol):
        super().__init__(name, communication_protocol)

class Sensor(ProcessLevelDevice):
    def __init__(self, name, communication_protocol, parameter_measured):
        super().__init__(name, communication_protocol)
        self.parameter_measured = parameter_measured

    def measure(self):
        # Implement code to measure the parameter and return the value
        pass

# Bay Level Device:
class BayLevelDevice(Device):
    def __init__(self, name, communication_protocol):
        super().__init__(name, communication_protocol)

class Relay(BayLevelDevice):
    def __init__(self, name, communication_protocol, protection_function):
        super().__init__(name, communication_protocol)
        self.protection_function = protection_function

    def perform_protection(self):
        # Implement code to perform the protection function
        pass

class BayController(BayLevelDevice):
    def __init__(self, name, communication_protocol, bay_number):
        super().__init__(name, communication_protocol)
        self.bay_number = bay_number

    def control_equipment(self, equipment):
        # Implement code to control equipment in the bay
        pass

# Station Level Device:
class StationLevelDevice(Device):
    def __init__(self, name, communication_protocol):
        super().__init__(name, communication_protocol)

class StationGateway(StationLevelDevice):
    def collect_data(self, devices):
        # Implement code to collect data from multiple devices
        pass

class HumanMachineInterface(StationLevelDevice):
    def display_data(self, data):
        # Implement code to display data on the interface
        pass
```

Conduct some research on how to apply formal verification to the ```Sensor``` class:
1. **Specification**: Define expected behavior, properties, and safety criteria.
2. **Formal Model**: Create a mathematically precise model.
3. **Verification Tools**: Use formal tools to check if the model meets specifications.
4. **Testing**: Perform comprehensive testing for various scenarios.
5. **Security**: Ensure secure communication and address vulnerabilities.
6. **Concurrency**: Verify proper handling of concurrency.
7. **Safety**: Comply with safety standards if necessary.
8. **Documentation**: Maintain clear records of specifications and results.
9. **Tools**: TLA+, Z3, SPIN

- On Thursday, our group presented the [IPR 1 Presentation](https://shorturl.at/bnuA1). We aim, from the perspective of the Pacific Northwest National Laboratory, to address critical challenges at the intersection of smart grids and national security. How can we integrate cyber-physical security into the smart grid to enhance resilience while ensuring efficient collaboration among various components and safeguarding against defects in the smart grid ecosystem? Therefore, the upcoming phase of my development and research will be more focused on MITRE ATT&CK ICS and formal verification.
- Reconstructed the Gantt chart using the Jira platform, incorporating a detailed schedule organized by teams.
- Formulated several potential scenarios based on our ongoing research, and I'll be discussing their feasibility with Samuel for confirmation:
    - **Devices**: ```Circuit Breaker```, ```Transformer```, ```Bay Controller```, ```Protection Relay```
    - **Scenarios**:
        - **Fault Detection and Clearing**:
            - Simulate a fault in the power system, such as a short circuit or overcurrent event.
            - The protection relay detects the fault and sends a protection trip signal to the circuit breaker via the IEC 61850 network.
            - The circuit breaker opens to isolate the faulted section of the network.
            - The bay controller supervises the operation, collects data, and sends status updates.
        - **Transformer Overloading**:
            - Simulate increased load demand or a transformer malfunction.
            - Monitor the transformer's loading conditions and temperature.
            - When the transformer approaches overload conditions, the bay controller can send a signal to a load-shedding scheme to reduce the load.
        - **Voltage Regulation**:
            - Introduce variations in the voltage levels within the grid.
            - The bay controller monitors the voltage levels at the substation and adjusts the transformer tap settings to maintain voltage within acceptable limits.
- Structured the [research paper](https://www.overleaf.com/read/mfdzbvdmbbxz) in Overleaf and assigned tasks.

---

## **Power System**
A **power system**, also known as an **electrical grid**, is a complex network that delivers electrical energy from various sources to end-users efficiently and reliably. It consists of several key components and functions, including generators, substations, transmission lines, distribution lines, service transformers, and loads:
- **Generators** play a crucial role in generating electrical energy from various sources, including fossil fuels, nuclear reactions, hydroelectric dams, wind turbines, and solar panels. These devices utilize **the principles of electromagnetic induction** to convert mechanical energy into electrical energy. This process involves rotating a coil of wire within a magnetic field to produce an electrical current.
- **Substations** serve as essential components of the electrical grid, acting as intermediary points that facilitate voltage level transformations, circuit switching, and the interconnection of different grid segments. Within substations, various critical components are housed, including transformers, circuit breakers, and switches. These components are responsible for modifying voltage levels, redirecting electricity, and ensuring the safe and efficient flow of power within the grid.
- **Transmission lines** are responsible for transporting high-voltage electricity over long distances, connecting power generation sources to substations located closer to population centers. To minimize energy losses during transmission, these lines operate at high voltages, which reduce current and resistive losses. They are typically constructed using durable materials capable of supporting the weight of the conductors across lengthy spans.
- **Distribution lines** play a vital role in delivering electricity from substations to homes, businesses, and other end users. Operating at lower voltage levels compared to transmission lines, distribution lines employ transformers to further decrease voltage, ensuring safe electricity distribution in residential and commercial areas.
- **Service transformers** are strategically placed on utility poles or within pad-mounted enclosures near homes and businesses. These transformers serve the purpose of further reducing voltage from distribution lines to levels suitable for individual consumers. Service transformers consist of a primary winding connected to the distribution line and a secondary winding that provides the appropriate voltage required for powering buildings and appliances.
- The term ```load``` refers to the electrical appliances, equipment, and devices that consume electricity in homes, businesses, and industrial settings. **Loads** are responsible for converting electrical energy into various forms of work, such as lighting, heating, cooling, mechanical motion, or electronic functions, to meet the diverse needs of consumers.

![power_system](https://github.com/cps-vip/cps-cosimulation-env/assets/30533752/6e451fd5-396b-42f6-b025-82860fd34e30)

---

## **Smart Grid**
A **smart grid** is a modern electrical grid system that incorporates digital technology, communication, and automation to enhance the efficiency, reliability, and sustainability of electricity generation, distribution, and usage. It includes elements such as smart meters, distribution boards, renewable energy sources, and real-time data monitoring to optimize grid operations, minimize energy waste, and improve overall grid performance. Smart grids enable more effective management of electricity supply and demand, facilitate the integration of renewable energy sources, and bolster reliability through self-healing mechanisms.

---

## **Substation**
A **substation** plays a crucial role in the electrical generation, transmission, and distribution system. It serves various vital functions, such as voltage transformation from high to low (or vice versa), among others. As electric power travels from the generating station to the end consumer, it often passes through multiple substations, each operating at different voltage levels.

These substations may incorporate transformers to facilitate voltage conversion between the high transmission voltages used for long-distance power transport and the lower distribution voltages suitable for homes and businesses. Additionally, substations may also serve as points of connection between two distinct transmission voltage systems. They are an integral and widely prevalent part of our electrical infrastructure.

---

## **IEC 61850**
IEC 61850 defines a hierarchy consisting of **three** distinct levels:
- **Process Level**: At this level, various devices such as switchgears, including circuit breakers, switches, current transformers, and voltage transformers, are located. The Process Level forms the foundation of the IEC 61850 hierarchy.
- **Bay Level**: The Bay Level is home to Intelligent Electronic Devices (IEDs). IEC 61850 introduces the concept of a **process bus** at this level, facilitating communication between IEDs and intelligent instruments and switchgears. This enables efficient data exchange within the substation.
- **Station Level**: The Station Level comprises SCADA (Supervisory Control and Data Acquisition) and HMI (Human-Machine Interface) systems. These systems are essential for substation control and monitoring. To interact with IEDs located at the Bay Level, the Station Level utilizes a **station bus**, ensuring seamless communication and coordination across the entire substation.

![iec61850_1](https://github.com/cps-vip/cps-cosimulation-env/assets/30533752/08a925c8-17d0-4c22-be50-fcf2e7ce8d6f)

---

### **IEC 61850 Communication Protocols**
While Internet protocol structures offer secure data transmission, they may not always meet the speed requirements of real-time systems. To address this issue, IEC 61850 standardizes various protocols tailored for different applications:
- **MMS (Manufacturing Messaging Specification)**: MMS is widely employed for facilitating communication between Intelligent Electronic Devices (IEDs) and SCADA systems. It serves as the backbone for exchanging application-specific, configuration, and monitoring data.
- **GOOSE (Generic Object-Oriented Substation Events)**: GOOSE plays a vital role in transmitting status-related messages between IEDs. This protocol is frequently utilized for teleprotection applications, ensuring rapid tripping of protective devices when necessary.
- **SMV (Sampled Measured Values)**: SMV is designed for the swift and dependable communication of measurement, protection, and control values within power systems. It primarily handles data originating from Current Transformers (CT) and Voltage Transformers (VT), enhancing situational awareness and control.

---

## **References**
- [IEC 61850 Communication Networks and Systems In Substations: An Overview for Users](https://www.gegridsolutions.com/multilin/journals/issues/spring09/iec61850.pdf)
- [CS 6263: Intro to Cyber-Physical Systems Security Course Videos](https://omscs.gatech.edu/cs-6263-intro-cyber-physical-systems-security-course-videos)

- [CS 7639: Cyber-Physical Design and Analysis Course Videos](https://omscs.gatech.edu/cs-7639-cyber-physical-design-and-analysis-course-videos)
- [Reverse Engineering 3201: Symbolic Analysis](https://p.ost2.fyi/courses/course-v1:OpenSecurityTraining2+RE3201_symexec+2021_V1/about)