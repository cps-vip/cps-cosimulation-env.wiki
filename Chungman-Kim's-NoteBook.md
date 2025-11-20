# Week 15
## Final paper due
-[] paper
***
# Week 14
Thanks giving week
***
# Week 13
## Final Presentation
[Final PPT](https://docs.google.com/presentation/d/1F1VOlSale3GkGuQPczsEq1fOd0A_tCRBnUky0UzP3l8/edit?slide=id.g3a770d2b7cb_3_31&pli=1#slide=id.g3a770d2b7cb_3_31)

***
# Week 12
[x] Using docker for NIX
Try to run Nix on the docker container but continuing having a problem.
`c++: fatal error: Killed signal terminated program cc1plus`
according to the community [GitHub](https://github.com/soedinglab/hh-suite/issues/280) This is normal due to c compiler has insufficient memory. I relocated docker memory limit upto 8GB and set the make -j 1 flag so that no more parallel jobs overloading. However, it kept giving same error. My Mac only have 8GB so I think I don't have much solution other than changing the laptop...?

[x] Designed Simple Distribution Substation
This diagram represents a simple distribution substation modeled for co-simulation with GridLAB-D and basic protection & control logic.
	•	The left side (GridModel) is the upstream grid model (transmission or higher-level distribution), implemented in GridLAB-D.
	•	The middle is the substation, split into:
	•	a power transformer bay (PT bay) with its protection and bay controller, and
	•	a feeder bay (F1) with feeder protection and bay controller.
	•	The right side shows the substation controller (RTU) and the control center (Master Station).
	•	Solid arrows (-->) represent power flow / primary circuit.
	•	Dashed arrows (-. ->) represent measurement, status, or control signals.

	GridModel
	•	Upstream grid modeled in GridLAB-D (source side).
	•	CBTR1 (Breaker)
	•	High-side breaker for the power transformer bay.
	A_TR1 (PT)
	•	Simplified power transformer (transmission / HV side → distribution side).
	•	In this simple diagram we let the PT feed directly into the feeder breaker.
	CBF1 (F1 Breaker)
	•	Feeder breaker for Feeder 1.
	Feeder1
	•	Aggregated representation of the downstream feeder and loads.
	Local (End User 1)
	•	A simplified end-user / load connected to Feeder1.
<img width="3307" height="485" alt="image" src="https://github.com/user-attachments/assets/d3c75a3b-6fb6-458d-a552-e375e060a0bf" />
<img width="1234" height="223" alt="image" src="https://github.com/user-attachments/assets/effaf27c-5c2d-4a7e-8249-e2a2e6e6c103" />
<img width="1766" height="346" alt="image" src="https://github.com/user-attachments/assets/0ec6a2b0-9932-4649-8d9e-886c850e9507" />
<img width="1970" height="392" alt="image" src="https://github.com/user-attachments/assets/0deee739-25cf-4691-b4a1-3006dd5eaeb6" />
<img width="1013" height="575" alt="image" src="https://github.com/user-attachments/assets/5cd2ba02-555a-445f-a281-a11fe3a7d9b1" />
<img width="994" height="401" alt="image" src="https://github.com/user-attachments/assets/82aed5c9-b95b-4c20-b09c-83c885468b6c" />
<img width="698" height="544" alt="image" src="https://github.com/user-attachments/assets/e35023e0-5290-4b6a-8268-406d6550823d" />
<img width="3497" height="440" alt="image" src="https://github.com/user-attachments/assets/e3886ce2-3d25-44e6-8e4d-8d88ffbf18dc" />


***
# Week 11
[x] Debugging for Nix
Continuing figure out the problem of NIX with my M2 MacBooK.
Look like I can able to install HELICS but the Gridlab-d. Also, Kaden's DNP is not correctly working on my NIX develop environment.
Reinstalled and reset up multiple times but not able to make any progress. 
<img width="1179" height="849" alt="Screenshot 2025-10-23 at 4 15 07 PM" src="https://github.com/user-attachments/assets/7b58cf98-68ad-4176-b0c9-a348b28b69ef" />
<img width="1660" height="1101" alt="Screenshot 2025-10-24 at 3 07 22 PM" src="https://github
<img width="1660" height="1101" alt="Screenshot 2025-10-24 at 3 11 31 PM" src="https://github.com/user-attachments/assets/53749395-be32-48e5-a9f3-45bee958a869" />
.com/user-attachments/assets/0661cf2d-35b3-4c86-a414-446c8c0990bb" />

During the Friday's meeting, Kaden attempted to create Docker for nix.

***

# Week 10
After updated to MacOS26, Nix gave me another problem. Nix is currently installed but not running on the terminal. 
<img width="200" height="200" alt="Screenshot 2025-10-21 at 12 32 29 PM" src="https://github.com/user-attachments/assets/e9c1cf87-8509-4535-806f-4443bed4a148" />

I completely remove nix on my laptop and reinstalled.

<img width="300" height="400" alt="Screenshot 2025-10-21 at 12 36 30 PM" src="https://github.com/user-attachments/assets/d17114d7-d791-4416-a330-1714c758f70c" />

<img width="300" height="400" alt="Screenshot 2025-10-21 at 12 39 52 PM" src="https://github.com/user-attachments/assets/c368dd37-5d10-4f76-a415-3fd8266f6589" />

After successful nix reinstallation, I followed new DNP3 guidelines [WIKI](https://github.com/cps-vip/cps-cosimulation-env)

- having lots of error while `make all-install `
- got 3 log while running example.sh but giving error. 
<img width="400" height="200" alt="image" src="https://github.com/user-attachments/assets/2808d321-01e1-4ce3-b5a7-ed6184c73b80" />
<img width="400" height="200" alt="image" src="https://github.com/user-attachments/assets/eda27d89-9461-4ba1-91f9-d215616a1e3a" />

- Kaden will look over on Thursday

***


# Week 9

- <img width="757" height="752" alt="image" src="https://github.com/user-attachments/assets/7a6bdef2-27c0-4232-b813-833b1a89787e" />
- we found this is useful for the simple substation.

- <img width="123" height="127" alt="Screenshot 2025-10-16 at 5 01 29 PM" src="https://github.com/user-attachments/assets/887c3d40-0dbb-45c7-93f5-173b05296b61" />
power transformer 


- <img width="80" height="130" alt="Screenshot 2025-10-16 at 5 01 37 PM" src="https://github.com/user-attachments/assets/8e77c180-5b92-46e1-95ec-747aa49d223c" />
 disconnecting switch


- <img width="88" height="124" alt="Screenshot 2025-10-16 at 5 01 41 PM" src="https://github.com/user-attachments/assets/5e3fc781-44bd-4b96-91dd-58b487b033dc" />
Circuit breaker


- <img width="127" height="172" alt="Screenshot 2025-10-16 at 5 01 51 PM" src="https://github.com/user-attachments/assets/bb9b5d8f-981d-4a5a-a4f3-2395314de69d" />
air break switch ?


- <img width="113" height="267" alt="Screenshot 2025-10-16 at 5 02 03 PM" src="https://github.com/user-attachments/assets/19a62245-faa6-4eb6-960e-75d0cab0a5b8" />
 power line


***
# Week 8
During the meeting on Friday, Maria and Arya will concentrate on the DNP3 side, while I’ll focus on setting up the simple substation setup and utilizing GridLabD.

However, I have three midterms coming up this week, so I believe I need to prioritize studying.
 
***
# Week 7
Mid Presentation

<img width="1138" height="636" alt="Screenshot 2025-10-16 at 4 15 53 PM" src="https://github.com/user-attachments/assets/ad5d911e-e127-47b2-9af1-d17e931f40a8" />


***

# Week 6
- task [x] : Midterm paper
<img width="429" height="568" alt="Screenshot 2025-10-01 at 2 00 11 PM" src="https://github.com/user-attachments/assets/79d56790-8a1d-43c7-aff6-f14a48451bf8" />
<img width="436" height="70" alt="Screenshot 2025-10-01 at 2 00 16 PM" src="https://github.com/user-attachments/assets/58b61580-6a30-4240-80c7-e147cccc40e3" />

***
# Week 5
## This week
- Researched about PMU (phasor measurement unit)

### AC, frequency, and synchronization
Why does frequency exist?
- Traditional generators have a rotor (magnet/electromagnet) spinning inside a stator coil.
- As N/S poles sweep past the coils, magnetic flux changes periodically, inducing AC voltage (Faraday’s law).
- The number of oscillations per second is frequency (US: 60 Hz, Europe: 50 Hz).
### Frequency = a shared clock
- All grid resources must operate at the same frequency to remain synchronized.
- Supply–demand imbalance nudges generator speed → frequency deviates (key real-time signal).
- Relation to phase angle:
$$f = \frac{1}{2\pi} \frac{d\theta}{dt}$$ 
- Frequency is “how fast the phase angle changes.”

### Phasors and voltage angle (θ)
#### What’s a phasor?
- Think of a 60 Hz AC voltage as a spinning arrow.
- The arrow’s length = how strong the voltage is (RMS size).
- The arrow’s direction (how far it’s turned) = the voltage angle (θ).
- Instead of drawing the full wavy sine curve in time, we just keep this one arrow
- Why do this? Because one arrow is much easier to compare and calculate with than a whole wavy line.
#### What does voltage angle (θ) mean?
- It tells you how “early” or “late” that spinning arrow is compared to a reference.
- Example: 120 V ∠ −10° means “same 120 V strength, but it’s 10 degrees behind the reference.”
#### Angle difference
- What operators actually watch is the difference between two places: δ = θ₁ − θ₂
- Bigger δ → more active power tends to flow along the line between those places.
- If δ ≈ 0° (and the line is mostly inductive, voltages similar), very little active power flows.
#### How do we measure angles at different substations fairly?
-We must compare the same instant in time.
-PMUs use GPS/PTP so clocks are synced; then we can compare arrows directly.

### Why larger δ ⇒ larger active power P
- Larger angle separation → larger voltage vector difference → more current → bigger in-phase component → larger P.

### Possible project suggestion for device team?
- Deploy PMUs at transmission substations to collect synchronized phasor data, then use corridor angle-difference, frequency, and residual-based checks to detect anomalies and isolate the bad measurement channel.

***

# Week 4
## What I did this week
- set up the Co-simulation again
<img width="1385" height="845" alt="Screenshot 2025-09-18 at 2 32 05 PM" src="https://github.com/user-attachments/assets/98ebf7b5-0063-4e5b-a555-2a0b2f461737" />

- Used Docker to run the official GridLAB-D image (gridlabd/master).
- Cloned the PNNL Taxonomy Feeders repository (standard U.S. distribution feeder models).
- Selected R1-12.47-1.glm as a test case.

STEP for run gradLAB-D in docker
- Install Docker Desktop for Mac and sign in (docker login).
In terminal type 
`docker pull gridlabd/master`
`docker run --platform linux/amd64 -it --rm gridlabd/master gridlabd --version`
| Using --platform linux/amd64 silences the Apple-Silicon warning.

- Go to whatever your cosimulation folder in mine 
`cd /Users/chungmankim/Documents/GitHub/cps-cosimulation-env`
- from there clone the feeder from git
`git clone https://github.com/gridlab-d/Taxonomy_Feeders.git`
- move into the Taxonomy_Feeders folder that you just cloned it
- Pick a feeder (we’ll use R1-12.47-1.glm as an example).
- now mount this feeder to docker
`docker run --platform linux/amd64 -it --rm \
  -v "$PWD:/models" -w /models \
  gridlabd/master gridlabd R1-12.47-1.glm`

<img width="1567" height="817" alt="Screenshot 2025-09-18 at 3 26 10 PM" src="https://github.com/user-attachments/assets/50a823a0-54e9-4bc4-adfe-873d6b973790" />
<img width="1567" height="817" alt="Screenshot 2025-09-18 at 3 26 01 PM" src="https://github.com/user-attachments/assets/5c09d375-5881-4854-ae7b-d5566f01027d" />

***


# 2025 FALL Week 3
## At class Meeting
- [x] Had Kickoff presentation [link](https://docs.google.com/presentation/d/1T-Q0t8YLdoDOw-8hNiewXtLhhwVjK0E2/edit?slide=id.p2#slide=id.p2)

## SubTeam Meeting
Device sub team set up 3 tasks for this week
- Inventory out current Device model : For me 
- Find basic / broad outline of Substation architecture : All of our sub team
- Current research in industrial systems and network security : All of our sub team secure protocols

Task Board [Link](https://docs.google.com/document/d/1rt7V-mQ0SyRYZ4e-tqxHLTiPGvwz7ZiRfgg3_sYByHk/edit?tab=t.0#heading=h.ihj0w9ixcsit)

## Task
### Inventory
- [x] [link](https://www.notion.so/Device-Modeling-Inventory-26b7bca6603280a69ad4eca2885ccb16?source=copy_link) 
###  Outline of Substation Architecture 
- [x] 
[text](https://en.wikipedia.org/wiki/Substation)

#### **Type of Substations**
Substation serve at least one of the following purpose
1. Increase the voltage produced by Power generation, using step up transformer 
2. Interconnection of different power grids
3. Reducing Voltage
4. Coverting AC to DC

#### **Example of Substation**
##### 1. Transmission Substation [link](https://electranet.com.au/safety/transmission-substations/)
<img width="600" height="300" alt="image" src="https://github.com/user-attachments/assets/9c22d403-e051-41d8-9cf7-0add7811b904" />

##### 2. Distribution Substation [link](https://www.sciencedirect.com/topics/engineering/distribution-substation)
<img width="600" height="200" alt="image" src="https://github.com/user-attachments/assets/80307777-9b3b-4551-9066-3da769283ed4" />

3. Collector Substation
4. Converter Substations
5. Switching Station


***


# Week 13
**TASK**

- [x] Final paper

**During Team Meeting**
- Device team will take introduction of final paper

**During Class meeting**
- DID final presentation. 

**Final Paper**


![Screenshot 2025-04-21 at 2 25 08 PM](https://github.com/user-attachments/assets/30944dad-d7af-4f8e-a16e-160f4bdd52cc)
![Screenshot 2025-04-21 at 2 25 17 PM](https://github.com/user-attachments/assets/e43e39e3-b6d8-4bec-b983-0e52d235c25a)


![Screenshot 2025-04-21 at 2 24 32 PM](https://github.com/user-attachments/assets/06a81ab2-910b-4c91-ad09-a8ba0c2d48c8)

![Screenshot 2025-04-21 at 2 22 48 PM](https://github.com/user-attachments/assets/44d9be10-3d0f-4a38-af0a-5775de9369f8)



***

# Week 12
**TASK**

- [x] Final presentation
- [x] API diagram
- [ ] Final paper

**During Team Meeting**
- Device team will take introduction
- I will make a diagram for API using draw.io

**During Class meeting**
- Maria and I talked about API. Since Maria researched and made a document for API , I will make a diagram for final ppt.

**Technical Note**
Final Presentation 
1. Master Station
Role: Central controller/supervisory system.
Communication: Receives measurements (INPUTs) from outstations and sends commands (OUTPUTs) to them over DNP3.

2. Outstation
Role: A field device or gateway that interfaces with actual equipment (e.g., switchgear, circuit breakers, sensors).
Communication: Sends measured data up to the master station (INPUT) and receives commands from the master (OUTPUT).

3. DNP3 Protocol
Role: Main industrial protocol used for real-time, event-driven communication between the Master Station and field devices (Outstations).
INPUT vs. OUTPUT: In DNP3 terminology, “INPUT” means the field device is sending data to the master (e.g., measured values, statuses). “OUTPUT” means the master is sending control commands to the device (e.g., open, close, setpoint changes).

4. IPC Protocol
Role: Internal communication channel for configuration or non‑time‑critical data. For example, configuration updates or advanced diagnostics that do not require the guaranteed reliability or timing of DNP3.

![Screenshot 2025-04-14 at 3 45 50 PM](https://github.com/user-attachments/assets/861126bb-0d61-46eb-915b-3c7158fc578c)
![Screenshot 2025-04-14 at 3 46 53 PM](https://github.com/user-attachments/assets/48d8c850-5f77-450e-83be-17670200d50a)


***
# Week 11
**TASK**

- [x] Learning DNP3 database structures

**During Team Meeting**
- I will keep research and learn about DNP3 data structures.

**During Class meeting**

- Sam gave us a lecture on the INPUT and OUTPUT of DNP3 structures. I understood that the INPUT is a signal from devices to the SCADA, and the OUTPUT is a command from the SCADA to the devices.

**Technical Note**

I have not done anything due to upcoming midterms but I will make diagram from the [Device API](https://docs.google.com/document/d/1RiFal0eXuAlBVKFcvcqrIHhF3KzVLacWo_0qn9VBkiM/edit?tab=t.0) that Maria already made. 

According to Kaden's explanation, each outstation in a DNP3 system maintains a database which stores device data like voltage or current. This data is organized into points.

Components of Points
1. index : identification
2. value : measurement (e.g. 120volts)
3. type : group
4. variation : input, output , bits
5. class: priorities
 
The Master nations sends periodic polls to request data by class. Higher the class -> frequent update.

***
# Week 10

**TASK**

- [x] Learning DNP3 data structure

**During Team Meeting**
Since Kaden shared the link to the documentation, Maria and I will begin reading it.

**During Class meeting**
- We’ve already implemented devices in the substation. Kaden suggested we begin integrating the DNP3 protocol into our substation. Our networking team is currently working on DNP3, while our device team will develop an API to integrate with DNP3. Based on Kaden’s research, we need to gather all information (data types, priorities, input/output) about each device.


**Technical Note**

Read through the document for DNP protocol from [DataBase](https://docs.stepfunc.io/dnp3/1.6.0/guide/docs/api/outstation/database/)
[DNP3 Protocol Primer](https://www.dnp.org/Portals/0/AboutUs/DNP3%20Primer%20Rev%20A.pdf)


***
# Week 09
Spring break


***
# Week 08

**TASK**

- [x] Push our branch repo
- [ ] Read DNP3 document

**During Team Meeting**
- Since we have spring break next week, we skipped the meeting.

**During Class meeting**
- Kaden shared a document with us, and I’ll begin reviewing it now.

**Technical Note**

Maria and I finished all devices in the substation. Now, we will collaborate with Networking team and try to implement device API for the DNP3.

We will gather some more information at [Device API](https://docs.google.com/document/d/1RiFal0eXuAlBVKFcvcqrIHhF3KzVLacWo_0qn9VBkiM/edit?tab=t.0)

We will sort out what kind of information should be transferred in-between devices or through the network.

***
# Week 07
**TASK**

- [x] Intrim presentation

**During Team Meeting**
- Device team will do Introduction of ppt.


**Interim Presentation**

Our device modeling team is on the track and almost finished modeling.
<img width="1074" alt="Screenshot 2025-04-10 at 3 56 53 PM" src="https://github.com/user-attachments/assets/fd103411-b1be-449f-9653-22e5fd0061b6" />
<img width="887" alt="Screenshot 2025-04-10 at 3 58 28 PM" src="https://github.com/user-attachments/assets/5b4964d7-e6bd-4798-83a4-eb713ddd1f76" />
<img width="880" alt="Screenshot 2025-04-10 at 3 58 53 PM" src="https://github.com/user-attachments/assets/0c89c283-a269-4102-bf49-6bfcb3cabb2e" />
<img width="881" alt="Screenshot 2025-04-10 at 3 59 02 PM" src="https://github.com/user-attachments/assets/7d8a5869-1769-4eb8-8569-8cc0f9ae06aa" />



***
# Week 06
**TASK**

- [x] Mid-term Paper

**Technical Note**

This week is for mid research paper due. So I focused on writing this.


Last semester, we implemented a transformer device within the process level station. During that time, we did not identify the voltage and current transformation but instead made a brief idea that the transformer changes the voltage up and down. However, in further study this semester, we discovered a significant difference between voltage transformers and current transformers. Therefore, we decided to divide these two transformers into a child class of 'transformer.py' so that we can select the appropriate transformer at the appropriate time.

There are several types of transformers, but we can categorize them into two main groups: voltage transformers and current transformers. Voltage transformers are the most common type of transformer, as they convert voltage levels. They are primarily used to transform voltage from the power generation source (such as thermal, nuclear, hydraulic, or wind energy) to substations and then distribute it to end users (businesses and individuals). The primary reason for using voltage transformers is to reduce energy waste. Over long distances from the power source to the end user, energy is likely to be lost during transmission. Therefore, it is more efficient to increase the voltage to send more energy while minimizing losses. On the other hand, at the distribution point, we need to maintain the correct voltage level to ensure that the end user can use the energy safely. This is why voltage transformers are essential.

We didn’t research the current transformer last semester, and We are interested in delving deeper into its mechanism. We’ll likely discuss the research we conducted in the next section.

Unlike a voltage transformer, a current transformer(CT) reduces the primary current in high-current equipment to a much lower, standardized secondary current (5A or 1A). This serves two primary purposes: accurate measurement for metering and reliable input for protection relay. Directly measuring the high currents found in substations would overload most devices, so the CT's magnetic coupling safely steps down the current and provides isolation from unsafely high voltages.

Just like Voltage transformer, CT also relies on the electromagnetic induction. the primary conductor passes through magnetic core, creating a magnetic field. The secondary winding, wrapped around the same core, picks up this magnetic field and carries a reduced current as determined by the ratio of turns between the primary and secondary. 

\begin{figure}[ht]
    \centering
    \includegraphics[width=1\linewidth]{single.png}
    \caption{Mechanism of CTs}
    \label{fig:sensorDeviceParent}
\end{figure}

The ratio of primary winding and secondary winding convert primary current inversely proportional to the secondary current. 
$$
Current_{secondary} = Current_{primary}*\frac{Ratio_{primary}}{Ratio_{Secondary}}
$$

In most cases, a CT has a fixed ratio (like 600/5), but multi-ratio CTs also exist and allow selection of different ratios through secondary taps. This flexibility lets operators match the CT to varying current ranges without replacing the entire unit. However because a CT's produces high voltage if left open-circuited under load, it must always be connected to a proper 'SHORT' to ensure safe operation.

\begin{figure}[ht]
    \centering
    \includegraphics[width=1\linewidth]{Multi.png}
    \caption{Multi-ratio CTs}
    \label{fig:sensorDeviceParent}
\end{figure}

For multi-ratio CTs, a single secondary winding with multiple tap points is used. By selecting which tap operator connects to the secondary terminals, the current ratio can be switched.



***

# Week 05
**TASK**

- [x] Keep implementing Current Transformer

**During Team Meeting**
- We don't have much thing to share to other teams but keep working on the current task.

**During Class meeting**
- Maria and I talked about transformer and its Sensor because both devices are closely interacting each other. 

**Technical Note**

Current Transformers (CTs) operate similarly to Voltage Transformers (VTs) based on the principle of magnetic field induction. Inducing a primary current into the core generates a secondary current that is induced in the primary winding and then transmitted to the secondary winding. Unlike VTs, CTs are designed to provide a small current to other measurement devices and have a fixed current value. Consequently, they do not require a tap changer for adjustment. However, I have discovered the existence of multi-ratio CTs, which operate similarly to tap changers. Notably, this multi-ratio mechanism is integrated into the CT, and the entire CT must be shut down before changing the ratio of the CTs. While the precise purpose of this feature remains unclear, I intend to conduct further research to gain a deeper understanding of its functionality.
To alter the ratio in multi-ratio CTs, the operator must first deactivate the transformer. Subsequently, either shorting the screw or joining the screw to the shorting bar can be performed to manually adjust the ratio.
<img width="723" alt="Multi" src="https://github.com/user-attachments/assets/63504860-51ee-408a-ab23-6dd307f3d14c" />
<img width="480" alt="single" src="https://github.com/user-attachments/assets/8e509fc1-aa32-4ac5-8068-736f7b74502d" />


***


# Week 04

**TASK**

- [x] Start deeper research about Transformers

**Technical Note**

We have two type of transformer.
1. Voltage
2. Current

Since last semester's research was purely about voltage (general) transformer, I will focus on current transformers (CTs).

We know there is tap changer in voltage transformer to change the ratio during operation. However, while I researched about CTs, there is no such thing tap changer in CTs. I wonder there should be similar one that work as tap changer in CTs.

***

# Week 03

_Jan 24 2025_

**TASK**

- [x] Kickoff presentation

**Note**

This week, we concluded our kickoff presentation. Our goal for the device sub-team is to complete at least five substation devices by the end of this semester. I will continue with the transformer sub-devices, as I completed the transfer device last semester. We will initiate research on these devices and discuss them in our class meetings.


***

# Week 14
_NOVEMBER 14_ - _NOVEMBER 20_

Working on Final presentation


***
# Week 13
_NOVEMBER 07_ - _NOVEMBER 13_

Made Class diagram
![Screenshot 2024-11-20 at 9 39 08 AM](https://github.com/user-attachments/assets/b70a9257-cdb7-4845-81f6-8e9d02d7920f)
-We have made minor changes to the communication networking implementation. Instead of implementing for DNP3, Modbus, and IEC protocols, we will now hardcode DNP3 as the hierarchical outstation protocol.

***
# Week 12
_OCTORBER 31_ - _NOVEMBER 06_

-nothing much done due to midterms.

***
# Week 11
_OCTORBER 24_ - _OCTORBER 30_

Implemented tap's turning ratio in transformer_device.
The tap regulate the secondary voltage depending on Tap position/ which is turning ratio
![Screenshot 2024-11-20 at 9 25 56 AM](https://github.com/user-attachments/assets/ae2e0902-9138-4282-8d75-d61f829cf872)
![Screenshot 2024-11-20 at 9 26 10 AM](https://github.com/user-attachments/assets/0b704ab4-a25e-4df1-a99f-bc67694ded88)


***

# Week 10
_OCTORBER 17_ - _OCTORBER 23_


- [x] Main focus and Task: 3-5 devices within a substation that we want to model. Include API for functionality we want each device to perform

[NOTE FOR DEVICE MOEDEL](https://docs.google.com/document/d/1F-XDZCsXktj_jr7KyYqICD4wD1_gaZnHSRVTQO5T8dg/edit?tab=t.0)

- Since we do not have concrete models for substation. We start developing device models. We need to narrow down further in Thursday meeting however now we have
1. Transformers
2. Circuit breakers
3. Busbars
4. Disconnectors
5. Protective Relays
6. Capacitor banks and reactors
7. Transmission Lines
8. CTs and Pts
9. SCADA

# Week 09
_OCTORBER 10_ - _OCTORBER 16_

Fall Break

# Week 08
_OCTORBER 02_ - _OCTORBER 09_

This week we have Mid-Term Progress Report
<img width="973" alt="image" src="https://github.com/user-attachments/assets/9b00c730-bbc4-425b-aa9b-faedee7790a9">
<img width="961" alt="image" src="https://github.com/user-attachments/assets/64a6126d-dba4-46b3-98fb-0f8c25c63360">
<img width="855" alt="image" src="https://github.com/user-attachments/assets/14bfd43e-0b5e-4567-8c1b-12f3c8ba9624">
<img width="977" alt="image" src="https://github.com/user-attachments/assets/f1ef4871-c8a5-4d2e-8d98-9ea594c38daf">


***



# Week 07

_SEPTEMBER 26 - OCTORBER 02_

This week I mainly focus on the midterm research paper. 

<img width="472" alt="Screenshot 2024-10-03 at 3 42 07 PM" src="https://github.com/user-attachments/assets/55583960-adde-44d8-95b6-e66d4fb7069a">

<img width="470" alt="Screenshot 2024-10-03 at 3 42 12 PM" src="https://github.com/user-attachments/assets/b7bf5554-d23e-466a-ba88-636606e16b31">

<img width="482" alt="Screenshot 2024-10-03 at 3 41 47 PM" src="https://github.com/user-attachments/assets/eb8efe0e-2825-4427-b7b2-5bb0dea6e29a">

<img width="467" alt="Screenshot 2024-10-03 at 3 42 20 PM" src="https://github.com/user-attachments/assets/c2bfb26f-a71b-475c-8344-9931244d763b">

<img width="479" alt="Screenshot 2024-10-03 at 3 42 25 PM" src="https://github.com/user-attachments/assets/becc252c-bb1d-4cea-a145-fa65a587fba7">


***

# Week 06
_SEPTEMBER 19 - SEPTEMBER 25_


Here is DNP3 network model we need to design
DNP3 Network model


1. Master (SCADA)
- Issue commands and receiving data from outstation

   1-1. Data Polling and Event Handling Model
- master stations can poll outstations for data or respond to event-driven messages

2. Outstation
- Outstation devices - send data back to the master

   2-1. RTU (remote Terminal Unit)
- a type of outstation that interfaces with sensors and transmits data such as voltage or temperature measurements to the master station.

   2-2. IED (inteligent Electronic Device)
- IEDs are specialized devices that both control and monitor equipment like circuit breakers, offering more complex functionalities than typical outstations.
3. Communitcation Model
- communication between the master station and outstations (RTUs, IEDs)


* Found git repo for DNP3 modeling
> https://github.com/VOLTTRON/dnp3-python/blob/main/examples/master.py




***


# Week 05
_SEPTEMBER 19 - SEPTEMBER 25_

* I haven't made much progress on the project due to academic overload, but I will get back to working on it after this wee's tests and assignments are done.
* My development environment isn't running properly after installing macOS Sequoia. I'll bring up the issue with the TA during Thursday's meeting
* The Ta discovered that the new macOS update caused a crash when trying to find nix develop in zsh. The TA also suggested I use Docker due to potential memory issues on my M2 MacBook. I'll follow up on the issue and address it later.


**Upcoming Task**
- Midterm paper due on October 10

***


# Week 04
_SEPTEMBER 12 - SEPTEMBER 18_

**Meeting Note**
* Will focus on DNP3 instead of MODBUS
* Made 3 tasks on Trello Board
* Network members take each task
* Research assigned task by Thursday
* team meeting will split into Monitor, Network, and Device modeling

**Task**
- [x] Research Substation Networking Structure
- [x] Study Python

**Task Note**
* Studied Python

Since the primary programming language I learned was Java, I spent time learning Python. 
>Referring to the [Python Tutorial](https://docs.python.org/3/tutorial/index.html)

* Researched about Substation Networking Structure

**DNP3**

Substation use DNP3 protocol to control system such as **Supervisory Control and Data Acquisition (SCADA) systems**

DNP3 enables communication b/t master station and substation and external devices

DNP3 has seven layers
1. Physical Layer
2. Data Link Layer 
3. Application Layer 

![image](https://github.com/user-attachments/assets/470ff874-9c0d-4669-8bd6-f5382ffab11b)

> References: [openDNP3](https://dnp3.github.io) , [OpenDNP3 Code Archive](https://code.google.com/archive/p/dnp3/)




**IEC 61850**
Most modern substations follow the **IEC 61850** standard

> Here is [Wiki](https://en.wikipedia.org/wiki/IEC_61850) about IEC 61850

1. IEDs (Intelligent electronic Device): IEC61850 integrates IEDs through Ethernet-based communication.
2. Process Bus : handles realtime data and measure from the field device such as **Voltages* and **Currents** . This datas are transmitted to the IEDs.
3. Station Bus : Manages communications b/t devices. Uses TCP/IP protocols to integrate w/ external systems and operators
4. Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR) : maintaining the substation's operation integrity (security).

![](https://www.automation.com/getmedia/5b7610bf-9d70-4473-a4ce-495f8613bacf/ElectricalIntegration-outline-01_560.jpg?width=500&height=317&ext=.jpg)

> [Reference](https://www.automation.com/en-us/articles/2003-1/iec-61850-power-industry-communications-standard#:~:text=IEC%2061850%20uses%20object%2Doriented,engineering%20process%20and%20conformance%20testing.)



**Comparison to DNP3**
1.  DNP3 is more commonly used for older communication system.
2.  Monitoring and Controlling -> DNP3
3.  Networking b/t device -> IEC 61850
4.  Can be hybrid


* Next Step

Find the way to integrate DNP3 with Python

***



# Week 03

_SEPTEMBER 05 - SEPTEMBER 11_

**Class Meeting**

* Presented the kickoff presentation
* Invited to the GitHub repo for our project and joined

**Team meeting**

* Team discussed the installation of developing tools and environment set up (co-simulation, Helics, gridlab-d)

**TASK**

- [x]  Set up developing environment via reading 
- [x]  Review the documentations on Github (especially README)
- [x]  Start writing NOTEBOOK on GitHub wiki

**Challenges**

1.  Went though the installation steps in the README of the GitHub repo (co-simulation) However, not sure if the installation was successful. There were error , but seemed to complete somehow
![Screenshot 2024-09-09 at 10 39 13 AM](https://github.com/user-attachments/assets/0452e4c5-ea36-4175-bf10-465ff70b4761)
> _Potential Solutions_ : I will confirm that all necessary components are installed correctly in the next class meeting.

2. To build gridlab-d, CMAKE installation is necessary but MacOS doesn't support raw CMAKE.
> Solution : Installed CMAKE through the Homebrew

`/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`



***

# Week 02

_AUGEST 29 - SEPTEMBER 4_

**Class meeting**

* During this week, we were divided into sub-teams. I chose to join the **Device Modeling** team.
* Set up a sub team meeting time: every Sunday at 15:30. This will help our communication.
* We have to present the kickoff presentation at the next class meeting. We will discuss further about this topic at upcoming sub team meeting and prepare the contents.

**Team meeting**

* Brainstormed the key points to cover in the presentation.
* Tasks were delegated to each members

**TASK**

- [x] Prepare for the kickoff presentation: Road map slide.

> [HERE](https://docs.google.com/presentation/d/1Lok1Im81wGqyypiGqCegNMvYp-YFHbz8/edit?rtpof=true&sd=true) is copy of the kickoff PPT 

***

# Week 01

_AUGEST 22- AUGUEST 28_

**Class meeting**

* Attended the introduction meeting for the VIP project. The instructor provided an overview of the project goals and expectation for the semester.
* Jointed the project Discord server to communicate with team member and get updated on upcoming tasks.

**Next Step**

* Start familiarizing myself with the project materials (cosimulation, Helics, gridlab-d).

***
