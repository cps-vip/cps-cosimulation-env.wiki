# **Xin Zhao Design Notebook**

- [Schedule](#schedule)
- [IEC 61850](#iec-61850)
    - [IEC 61850 Communication Protocols](#iec-61850-communication-protocols)
- [References](#references)

---

## **Schedule**

9/4 - 9/10
- Following the provided instructions, I have completed the initial setup of the environment on my Ubuntu guest system.

9/11 - 9/17
- Conducted preliminary research on substation hierarchy and IEC 61850.

9/18 - 9/24
- Compiled the Research Documentation (https://shorturl.at/alQRY), which consists of some research questions related to `Co-simulation`, `Substation`, `IEC 61850`, `Project Architecture`, `Directory Hierarchy`, and `Design Proposals`.

9/25 - 10/1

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