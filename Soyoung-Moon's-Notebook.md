# Week 1 (1/11 - 1/17)
## Meeting Summary
It was my first day of CPS - VIp. We covered the foundational structure of the Cyber Physical Systems VIP class. We learned the CPS problem domain and explained how cyber (software, firmware, networking) and physical (power systems, sensors, actuators) components integrate to form critical grid infrastructure.We went over the course agenda, project scope, expectations for GitHub-based notebooks, and how grading is based on. 
## Notes
I'm interested in Device Security Team.
## Technical Notes
I want to join Device Security Team, so I focused on the security-related parts of the Week 1 lecture:
* Device security in CPS involves protecting embedded devices such as Raspberry Pis used in substations.
* What we will explore this semester:
**  reverse engineering of binaries
** cryptographic algorithms
** side-channel attacks
** hardware trojans
** fault injection
** PUF-based device authentication
* Example beginner tasks mentioned include finding keys in a binary and implementing disk encryption on a Pi.
## Tasks
* Welcome quiz
* Join Discord

# Week 2 (1/18 - 1/24)
## Meeting Summary
We reviewed the key subsystems of the CPS co-simulation environment, including GridLAB-D, PyPower, and HELICS communication using publications/subscriptions. We also went over the kickoff presentation expectations and delivered the device security overview, covering side channels, PUFs, fault injection, and hardware trojans. 
This week was our first Device Security team meeting.
We introduced ourselves, shared our backgrounds, and discussed potential security topics for the kickoff presentation. We also scheduled the meeting for kickoff presentation. 

## Notes
Work on kickoff slides

## Technical Notes 
* PUFs rely on transistor-level manufacturing variations, producing unique and reproducible startup patterns.
* Their main applications in CPS devices include key generation, secure storage, and device authentication.
* I reviewed the PUF slide from lecture and noted how SRAM inverter strength determines the startup state.

## Tasks
Prepare kickoff presentation 

# Week3 (1/25 - 1/31)
## Meeting Summary 
We focused on preparing for the kickoff presentation. Our group met to combine individual sections, and review slides. We reviewed each person’s part (timing attack, PUFs, fault injection, etc.) and checked for overlap.
I refined my PUF section and added clearer explanations. 
<img width="908" height="502" alt="Screenshot 2026-01-29 at 1 39 21 PM" src="https://github.com/user-attachments/assets/e74fb488-b275-4afb-af55-274ac3735d2d" />
<img width="861" height="469" alt="Screenshot 2026-01-29 at 1 40 31 PM" src="https://github.com/user-attachments/assets/cd657d82-61d1-4f05-a27d-f433d35a8916" />
<img width="751" height="400" alt="Screenshot 2026-01-29 at 1 41 30 PM" src="https://github.com/user-attachments/assets/c6367fbe-5230-402f-bb7c-e7fc394792fc" />


## Technical Notes
* I reviewed the full PUF section of our kickoff slides, including the mechanism, authentication flow, and limitations, and refined the explanations for SRAM-based device identity and key generation.
* I also finalized the PUF Subteam Goals slide by checking the accuracy of each goal (authentication, key generation, reliability testing) and ensuring terminology and technical descriptions matched lecture content.

# Week4 (2/1 - 2/7)
## Meeting Summary
This week, I spent most of my time trying to understand what PUFs are and why they matter for our project. Hayden gave us some overall direction for the semester.
We also talked a bit about what kinds of experiments we might run later on, like collecting SRAM startup patterns or testing reliability under different conditions. 

## Technical Notes
https://www.synopsys.com/glossary/what-is-a-physical-unclonable-function.html
file:///Users/soyoungmoon/Downloads/s41597-023-02225-9.pdf
* A Physical Unclonable Function (PUF) uses tiny manufacturing differences in hardware to generate a unique fingerprint for each device.
* For CPS devices, we mainly use SRAM PUFs, where each SRAM cell powers on to a predictable but device-unique 0 or 1 due to transistor mismatches.
* These patterns can be used for:
** device authentication
** generating cryptographic keys
** checking device integrity

* The instructor outlined our direction:
** Understand SRAM PUF behavior first.
** Then look into how to stabilize PUF output (e.g., helper data, error correction).
** Eventually try simple experiments on embedded devices.




# Week5(2/8 - 2/14)
## Meeting Summary 
This week, our team moved past the basic understanding phase and started digging into more serious research on PUF implementations. I spent time reading through two key resources to get a clearer picture of practical PUF designs, real-world constraints, and what actually makes certain architectures more reliable than others.
During our meeting, we also discussed which specific chip we should use for our first round of experiments, and by the end of the week we decided to move forward with an SRAM-based chip for our PUF work.

https://data.embeddedcomputing.com/uploads/articles/whitepapers/14491.pdf
https://ieeexplore.ieee.org/document/8824887

** Planned Steps After Receiving the SMPT32
1. Write initial firmware for the SMPT32
* Implement code to read SRAM startup values.
* Ensure proper memory allocation for both the program and data buffers.
* Confirm that the linker file has enough space allocated for reading raw memory regions.
2. Randomness Generation & Collection
* Create a simple program that extracts the raw randomness (startup pattern) from the chip.
* Use a debugging cable to stream all captured bits from the SMPT32 to the laptop.
* Save the raw bitstrings for later analysis.
3. Statistical Analysis Pipeline
* Develop a Python script to perform randomness and uniformity checks.
4. Visual Analysis (Heatmap)
* Generate a heatmap of the SRAM array to visualize spatial patterns.
* Identify clusters where bits are consistently 0 or consistently 1, which may indicate manufacturing non-uniformity.
* Mark “fuzzier” or less reliable regions and compare across multiple samples.
5. Environmental Stress Testing
* Apply temperature variation using a hair dryer or heat gun.
* Observe whether specific bits flip under heat changes.
* Compare stability across temperatures to evaluate reliability and environmental sensitivity.

## Technical Notes
** The Embedded Computing whitepaper highlighted how SRAM PUFs provide strong device uniqueness without requiring additional circuitry, which makes them suitable for low-power CPS nodes.
** The IEEE paper provided a deeper look into PUF reliability metrics — such as intra-/inter-Hamming distance, environmental drift, and helper-data schemes — giving me a better understanding of what we’ll need to test later.
** Based on the research and availability, we selected an SRAM chip whose startup state can be read directly, making it appropriate for capturing power-on patterns for PUF evaluation.

# Week6(2/15 - 2/21)
## Meeting Summary
We focused on preparing for the midterm presentation. We discussed how to structure the flow of our presentation especially from PUF basics to the research we’ve done so far, our SRAM chip selection, and what we plan to test next.
We also planned to study Rust, since Hayden mentioned it will be useful later when we start working closer to the hardware with Ros-helics. Also, we are waiting for the Raspberry pi to arrive.

## Technical Notes
** Reviewed key Rust concepts: ownership, borrowing, lifetimes, match syntax, and memory-safe low-level code patterns.
** Looked into how Rust can be used in embedded environments and how it interacts with hardware.
** Drafted my midterm slide section on SRAM PUFs, prior research, and our planned experiments.
** Verified chip documentation again while we wait for the Raspberry Pi to arrive so we can begin actual measurements once hardware is available.