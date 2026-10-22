# Fall 2026

## 08/31/2026
### Entry 1
* Completed the welcome quiz and sub-team selection quiz
* Attended class
* Met teammates and worked on setting a meeting outside of class

## 09/07/2026
### Entry 1
* Spoke with Hayden and Sam about getting more info about the hardware that was procured for the side-channels sub-team of the device security team
* Coordinated a time for meeting outside of class
* <img width="1500" height="820" alt="image" src="https://github.com/user-attachments/assets/06f2f508-cdbb-4e92-8320-a1c74746d881" />

### Entry 2
* Followed up with Hayden Cook for information about the ChipWhisperer and any other hardware procured for the team
* <img width="1122" height="431" alt="image" src="https://github.com/user-attachments/assets/4502f31c-5aa8-4d35-a415-1681f79664aa" />

* Accidentally emailed the William Stuckey by mistake about the prior topic
* Completed and submitted the Notebook Self-Evaluation

## 09/14/2026
### Entry 1
* Worked on Slides for Kickoff Presentation
* Recorded audio for Kickoff Presentation
* Joined side-channels sub-sub-team
* <img width="55" height="53" alt="image" src="https://github.com/user-attachments/assets/6e542c17-ef61-47dc-945e-dbcc00bc0e37" />

## 09/21/2026
### Entry 1
* Decided on a time for the full group to meet outside of class
* Had a discussion with the team about what we want to get started on next

### Entry 2
* Working on picking up from where last semester's team left off
* No image or tool for this week as we were gearing up for getting started this week and really syncing up. We will start in earnest next week

## 10/05/2026

### Entry 1
* Reviewed Hayden’s suggestions about collecting repeated timing measurements, investigating variation, and accounting for CPU core selection and context switching
* Created a deliberately vulnerable password checker that returns when it encounters an incorrect character
* Used the synthetic password `cabd` and alphabet `abcd` for a controlled experiment
<img width="1500" height="920" alt="image" src="https://github.com/user-attachments/assets/11f52318-8842-4596-b761-b52142d6cd3b" />

### Entry 2
* Implemented a native C measurement backend for Windows, with Python handling the experiment and saving results
* Recorded TSC ticks, Windows thread cycle counts, and elapsed nanoseconds as separate measurements
* Pinned the experiment to logical CPU 0 to reduce migration and recorded endpoint migration indicators
* Learned that TSC ticks are not necessarily actual CPU execution cycles
<img width="1500" height="920" alt="image" src="https://github.com/user-attachments/assets/f39d17f9-2798-4b2c-8b0b-d284d1fe9f92" />

### Entry 3
* Implemented an attack that tests each possible character and selects the one with the highest median timing
* Collected 400 batches per candidate, with 1,000 checker calls per batch
* Successfully recovered `cabd` without artificial timing amplification
* Measured `ca` at 16.334 median TSC ticks per call, compared with approximately 12.01 for `cb`, `cc`, and `cd`
<img width="1500" height="920" alt="image" src="https://github.com/user-attachments/assets/904fa7d1-afa6-45a1-a8d5-73c6308e1048" />


### Entry 4
* Tested a fixed-work comparison checker that examines every character instead of returning at the first mismatch
* The comparison attack guessed `adcc`, which failed verification; both correctness tests passed
* Compared timing distributions and saved the raw measurements for further analysis
* Planned repeated experiments with different passwords and sessions before investigating a machine-learning model
* Mac support and explicit context-switch measurement remain future work
<img width="1500" height="920" alt="image" src="https://github.com/user-attachments/assets/6b49fda8-6591-44ee-a565-52e271359c2e" />

## 10/12/2026

### Entry 1
* Expanded the experiment to support synthetic passwords containing lowercase letters and digits, with lengths of 4–16 characters
* Built a collection pipeline that records repeated native timing measurements and saves raw data with experiment settings
* Collected 7,488,000 candidate timing batches across 260 unique synthetic passwords and two collection rounds
* Split passwords into 182 training, 39 validation, and 39 test passwords
* Kept all positions and repeated measurements of each password in the same split to prevent data leakage
<img width="1800" height="1125" alt="image" src="https://github.com/user-attachments/assets/da2342c7-3491-4333-add2-20af424ce4cb" />


### Entry 2
* Implemented the v1 machine-learning model to rank candidate characters using timing measurements
* Used 18 features derived from timing percentiles for TSC ticks, elapsed time, and Windows thread cycle accounting
* Compared regularization settings using validation data while leaving test measurements untouched
* Achieved approximately 97.8% validation character accuracy, compared with 97.2% for median timing ranking
* Ran collection and training locally on the CPU without requiring a GPU or Colab
<img width="1800" height="1125" alt="image" src="https://github.com/user-attachments/assets/174b4a65-a556-4df8-9984-400e86ba13bf" />

### Entry 3
* Evaluated v1 on 39 held-out passwords using fresh timing measurements
* The learned model recovered 31/39 complete passwords, or 79.5%, compared with 28/39, or 71.8%, for median ranking
* Neither method recovered a complete password against the fixed-work control
* Investigated unsuccessful attempts and found that five of the model’s eight failures differed only in the final character
* Distinguished character accuracy with a correct prefix supplied from complete-password recovery, where an earlier mistake can affect later guesses
* Documented that the attack assumes a known password length and alphabet
<img width="1800" height="1125" alt="image" src="https://github.com/user-attachments/assets/25853a62-5c84-422f-bf61-1a2ea6beabc1" />

## 10/19/2026

### Entry 1
* Preserved the original naive checker and v1 implementation in separate folders and developed v2 as an independent experiment
* Expanded the timing model from 18 to 42 features, including timing variability, measurements centered within collection rounds, and candidate consistency
* Implemented adaptive sampling, beam search with bounded backtracking, and a detector trained using deliberately incorrect prefixes
* Added final-character verification to both model and median methods, with separately recorded verification calls and equal query limits
* Added experimental library-comparison, trie, and staged SHA-256 component-verification checker modes
* Retained the original naive checker as the main benchmark and excluded previously used passwords from new datasets
* Added tests for query-budget enforcement, backtracking, prefix detection, and keeping test features out of training
<img width="1800" height="1125" alt="image" src="https://github.com/user-attachments/assets/ed90e4c6-17b4-4a6f-b5c2-3c09a1fe2fa7" />

### Entry 2
* Evaluated v2 on 39 held-out passwords using the naive checker and fixed-work control
* The adaptive learned model, including final-character verification, recovered 32/39 passwords, or 82.1%, compared with 24/39, or 61.5%, for adaptive median ranking
* Adaptive model recovery averaged approximately 3.95 million checker calls per password, about 56% fewer than fixed sampling
* On the same recorded calibration groups, the 42-feature model achieved 92.4% character accuracy, compared with 81.5% for the 18-feature model
* Found that beam search exhausted its budget on every test password; the combined configuration recovered only 1/39
* Measured weak wrong-prefix detection: it identified 13.6% of incorrect prefixes while rejecting 2.8% of valid prefixes
* Neither ranking method recovered a complete password against the fixed-work control in any configuration
* Identified adaptive sampling as the strongest configuration in this run, with budget allocation and prefix detection remaining priorities for improvement
<img width="1800" height="1200" alt="image" src="https://github.com/user-attachments/assets/51e7ec18-d796-467c-a6ef-d0669aa870bf" />

# 04/23/2026
* Prepared for the final presentation.
* Made the slides. Practiced the slides.

# 04/16/2026
* I built a differential timing oracle in Rust that uses raw RDTSC cycle counting with _mm_lfence memory fences on both sides of the check, giving me cycle-accurate measurements instead of relying on system timers
* From there I implemented a z-score filter that throws out any samples beyond 3 standard deviations before taking the median, which strips out OS jitter and cache noise that would otherwise drown the signal
* I then built off that to do a character-by-character password recovery — for each position I measure every candidate in the charset against a baseline character, subtract the medians, and pick whichever character produces the largest positive timing delta, recovering the secret one byte at a time
<img width="665" height="418" alt="image" src="https://github.com/user-attachments/assets/ae11cf7e-8f07-474a-8d9f-03d568539345" />
* Alas it was not working correctly so I had to scrap it, but fortunately one of my other team members was able to get something similar working that we were able to use to get meaningful statistics from.

# 04/09/2026
* We discussed using the chip whisperer to work out another side channel attack. We weren't fully sure about what we would have to implement in order to pull off a side channel attack with the chip whisperer, so this meeting we decided that we would do research and then bring up the idea with the professors.
<img width="755" height="406" alt="image" src="https://github.com/user-attachments/assets/cb58414c-6455-41a3-814e-649d615f4577" />
* - ChipWhisperer is a fully open-source toolchain for hardware security research built around a capture board and a target board, made by NewAE Technology Inc.
- Focuses on power analysis using a device's power consumption as well as voltage and clock glitching attacks that briefly disrupt power or clock signals to cause unintended behavior like skipping a password check
- Primarily used to evaluate security of integrated circuits like microcontrollers and its open-source nature fosters collaboration across the hardware security community
- The Nano version uses a dedicated 8-bit ADC chip interfaced to a SAM4S microcontroller to sample the power rail and feed data back to the software for timing and frequency analysis while the target runs its algorithms
- A CPA attack on the Nano has been demonstrated to successfully extract a full AES 128-bit secret key by capturing power traces and correlating them with the Hamming weight of the S-box output, which ties directly into what we're doing with the code
- Ships with Jupyter-based documentation covering password bypass and AES attacks
- Modular design lets it run on other hardware like FPGA boards
- Power consumption model is based on Hamming distance of data being processed relative to a constant reference state
- SPA works when the leak is obvious enough for visual inspection, DPA and CPA use statistical analysis across many measurements
- Can also capture EM emissions from a target device which leak keys the same way power does
- Supports electromagnetic fault injection too where EM pulses are injected to induce faults
- The correlation attack in our code, computing SBOX[pt[i] XOR key_guess], grabbing Hamming weight, running Pearson correlation against timing — is the exact same methodology ChipWhisperer uses in hardware, just simulated in software instead of pulled physically off a real chip's power rail

* I have pasted my research into the wiki because that seemed like the easiest thing to do.

# 04/02/2026
<img width="649" height="407" alt="image" src="https://github.com/user-attachments/assets/63238efe-1bc5-4492-a3da-7e5b86ddae5d" />
* I looped over all 256 possible key byte candidates and for each one computed what the Hamming weight should be if that guess were correct.
* I then built off that to run a Pearson correlation between those predicted weights and the actual oracle timings I'd collected, scoring every guess.
* The guess with the highest correlation score I flagged as the recovered key byte — which collapses what would be a 2¹²⁸ brute-force search down to just 16 × 256 operations.

# 03/26/2026
* 
<img width="750" height="840" alt="image" src="https://github.com/user-attachments/assets/e90a572a-8e64-4229-9444-21a3d60219bc" />
* I built a timing oracle that XORs the plaintext byte with the key byte, then runs it through the S-box to extract the Hamming weight as my leakage signal.
* From there, I used that Hamming weight to construct a data-dependent timing delay, directly mimicking the cache-miss behavior you'd see in real hardware.
* I then layered in Gaussian noise on top of that to simulate CPU jitter, so the signal is realistic but still statistically recoverable with enough samples.

# 02/26/2026 - 03/19/2026
* I was busy with religious obligations in the month of Ramadan, I spoke with Sam about this in class briefly.

# 02/19/2026
* Met in the group meeting and discussed the possible side channel attacks against AES-128.
* We need to do some research into AES and how to compromise it and what we can do, as well as what would be an AES implementation that we can create that would be vulnerable to attack in a reasonable amount of time.
* Need to investigate black-box, block cipher, and other aspects of AES.

# 02/12/2026
* I ended up helping out for the Rust password checker. The Rust password checker was running and would assume that the password was a stored static string. It would check each character one after the next and would exit if there was anything that was not matching up. This was where the leak was present. 
<img width="539" height="399" alt="image" src="https://github.com/user-attachments/assets/bfe34009-70a0-438f-a0c3-20f44398eabf" />
* In the attack I helped in order to refine the attack script. The script generates a password based on the most likely character and appends it to the end of a best guess. The longer a password takes to return a fail means that more characters were correct. We ran into some issues with Rust types and updating variables in Rust since Rust variables are not mutable.
* The timer requires that after every check, the checker rest for several milliseconds (8 ms optimally) otherwise the attack executes on the order of nanoseconds and the timing implementation is unable to keep up. Future steps involve figuring out how to decrease the time, and possibly changing the implementation to counting clock cycles instead of measuring time elapsed.

# 02/05/2026
* We have decided to work on a password checker using a side-channel analysis of the time it takes to check a password and log in. We are splitting into two groups. One group, Carter and Estelle, will work on using Rust in order to execute this attack. Piper and I are using python to the same effect. The idea is to use a password checker that terminates when it finds a faulty character in a password. If we guess more correct values, it will take longer to terminate telling us that at least a few of our characters are correct.
* Did team-meeting to discuss preliminary ideas.

# 01/26/2026
* Finished up slides for Kickoff Presentation, divided the slides up and recorded the audio for the slides
* Set up meeting time for team and had our first meeting online, and decided on a time to meet in person each week
* Gave each person a responsibility to work on and started initial research

# 01/19/2026
* Divided into subteams and made a means of communications
* Worked on Kickoff Presentation

# 01/12/2026
* Did the Welcome Quiz and Team Selection quiz
* Went through the introduction presentation
* Joined the Security Team

# 08/21/2025
* Joined the Cyber-Physical Systems Discord
* Learned introductory information about power systems (i.e. substations, distribution systems)
* Learned about federates

# 08/28/2025
* Set up a time for the group to meet
* Submitted Welcome Quiz and Subteam Quiz
* Discussed initial plan for Security subteam

# 09/04/2025
* Presented kickoff presentation to class for network team
* Worked on Conclusions slide
* Listened to presentation of ROS/HELICS team

# 09/11/2025
* Met with Sam Litchfield regarding the future of the Security subteam

# 09/18/2025
* Began researching on existing device models in order to threat model.
* Initial step is to look at SEL-751 relay and find what exploits are currently in it

# 09/25/2025
* Researched on Masterpact MTZ circuit breaker. https://docs.google.com/document/d/1fMJtIl8VHr83QIbiypQGUMjSZ1i8g3dCZYMAzMZe8cg/edit?tab=t.0#heading=h.gdp9zy78n52o

# 10/02/2025
* Began to prepare for the Midterm Presentation and add slides

# 10/09/2025
* Was planning to present the slides, but was unable to due to personal circumstance

# 10/23/2025
* Spoke with Sam about different topics in cybersecurity to work on in the VIP project

# 10/30/2025
* Began research into DNP3 Secure and its applications
* Researched how it DNP3 is currently implemented in our project

# 11/13/2025
* Begin working on Final Presentation Slides
* Worked on making a script for the presentation

# 11/20/2025
* Presented the Final Presentation

# 11/27/2025
* Thanksgiving Break

# 12/01/2025
* Worked on and completed the Final Paper and ensured that it was submitted timely.