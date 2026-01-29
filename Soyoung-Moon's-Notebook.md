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