# Logs - Spring 2026
## Week 1
#### Meeting Summary
Went over Logistics + who and what Cyber Physical Systems are.
#### Notes
Interested in Security Team

## Week 2
#### Meeting Summary
Expanded on sub teams and foundational co-simulation code. Announced Kickoff presentation and divided into sub teams, where introductions were made.
met up with the rest of the security sub team to work on slides.

#### Tasks
- [X] Finish Kickoff Presentation
> 1/26 - added short and long term goals
> 1/28 - wrote script to explain the goals of the side channel attack team
#### Notes
Hope to use applicable tools like ghidra, wireshark, and also learn rust & best practices.

## Week 3
#### Meeting Summary
_Presenting_

#### Tasks
- [X] - Wrote script for goals slide
#### Notes
Decided that side channel attacks are what i want to work on. Specifically timing based ones.

## Week 4
#### Meeting Summary
Feedback on getting started side channel attacks. Hayden talked about how we should impl

#### Tasks
- [X] - Researched Side Channel Attacks. [Introduction to Side-Channel Attacks](https://link.springer.com/chapter/10.1007/978-0-387-71829-3_2)
- [X] - Implemented a naive Side Channel Attack in rust with Carter in person. 

## Week 5
#### Meeting Summary
presented the side channel attack to William. Look into AES.

#### Tasks
- [X] - Looked into AES. [AES](https://www.researchgate.net/profile/Ako-Abdullah/publication/317615794_Advanced_Encryption_Standard_AES_Algorithm_to_Encrypt_and_Decrypt_Data/links/59437cd8a6fdccb93ab28a48/Advanced-Encryption-Standard-AES-Algorithm-to-Encrypt-and-Decrypt-Data.pdf)
> 2/12 - Make a bunch of tests for characters and figure out which is more likely -> list
Hamming weight is simply the count of 1 bits in a binary number. For example, the number 13 in binary is 1101, so its Hamming weight is 3. This function takes an array of numbers and returns a same-shaped array where each value has been replaced by its bit count. In the context of the CPA attack, this is used to predict how much power the device consumed — more 1 bits generally means more power drawn.

## Week 6
#### Meeting Summary
Told to refine password checker. Think about black box and try to make it as realistic as possible. Make a binary files each and swap. Try to decrypt each other passwords using a script. Finish making up the slides on AES.

#### Tasks
- [ ] -  Make a more realistic password checker.

## Week 7
#### Meeting Summary
Presented on AES. Got feedback on providing actual statistics on the slides through graphs and charts. 

#### Tasks
Implemented single_byte_attack() and changed hamming_weight() in AES-128-CPA.py (our proof of concept on AES Correlation Power Analysis Attack):
<img width="873" height="410" alt="image" src="https://github.com/user-attachments/assets/9ac93ea9-5ed4-4d7f-a19b-86e2fa230280" />

Since each key byte is 8 bits, there are only 256 possible values (0–255). The single_byte_attack() tries all of them. First it makes a Hypothesis "guess". It XORs the known plaintext with the guess, then passes it through the AES S-Box (a fixed substitution table that's part of AES). This mimics what the real device is doing internally. Then it calculates the power usage by calculating the Hamming weight (number of 1-bits) of that intermediate result. More 1-bits typically means more power drawn, this is the physical assumption the whole attack rests on. We then compare this calculated power usage with the actual power used via pearson correlation. Where a high correlation means the guess is correct. After testing all 256 guesses, we return  the byte with the highest absolute correlation and its correlation value.


<img width="784" height="449" alt="image" src="https://github.com/user-attachments/assets/9b8c6811-f59d-45ff-9813-1d8cb4416ecf" />

​In the old code: np.array(dtype=np.int32) is invalid, np.array() requires actual data as its first argument, not just a dtype keyword.  Addditionally, calling np.append inside a loop is a well-known NumPy anti-pattern. Unlike a Python list's .append(), np.append doesn't modify the array in place. It instead creates a brand new array in memory on every single iteration. With thousands of traces, this means thousands of unnecessary memory allocations, making it very slow.

We solve these issues by flattening the input into a simple 1D sequence so it can iterate over individual numbers regardless of the input's original shape. We then uses a Python list comprehension to collect all the bit counts, building a plain Python list first is the right call here because lists actually do support efficient appending. Finally, we convert that completed list into a NumPy array in one shot and reshapes it back to match the original input's dimensions. One allocation instead of thousands.

## Week 8
#### Meeting Summary
Met with Piper on Wednesday and discussed what to do next. We were suggested to work on making separate password checker programs, exchanging binaries, and then reverse engineering them. But our first and foremost goal is to optimize the code so that sleep() isnt use, costing milliseconds of cost rather than the microseconds we should realistically be targeting at this level of analysis.

Relying on sleep() as a timing mechanism is a fundamental accuracy problem in side-channel work. It introduces arbitrary, OS-controlled delays that dwarf the actual signal you're trying to measure. Power traces and timing differences in real cryptographic operations happen on the scale of nanoseconds to microseconds. sleep() operates in milliseconds at best, and inconsistently at that, since the OS can delay or extend it depending on system load. This means the timing data collected while sleep() is present is essentially noise, making any correlation analysis unreliable before it even starts.

Removing it and replacing it with precise, hardware-level or cycle-accurate timing is a necessary first step before any of the more advanced work.
#### Tasks
Was preoccupied by school work.

## Week 9
#### Meeting Summary
Met with Carter, Piper, Aly and discussed tasks being implemented. I expressed intent on working on a blackbox version in Rust of the Password checker. Piper mentioned working on the password checker without using sleep and blackbox.

#### Tasks
Implemented attack_full_key() in AES-128-CPA.py:
<img width="1023" height="497" alt="image" src="https://github.com/user-attachments/assets/7b525ab9-0ab3-4038-aa81-f37da61a8ea9" />
attack_full_key() is the top-level function that ties everything together. AES-128 uses a 16-byte key, and since each byte is independent at this stage of encryption, we can crack each one separately. The function loops through all 16 byte positions and calls single_byte_attack() on each one. The best guess and its correlation value are returned, stored into recovered_key, and printed alongside the actual known byte so correctness can be verified at a glance. Once all 16 bytes are recovered, the full key is returned as a single array.

For each byte it shows the recovered value, the true value, a Y/N match indicator, and the correlation score. This makes it easy to spot which bytes the attack is confident about and which may have been weakly correlated, giving a quick diagnostic view of the attack's overall quality before doing anything further.

## Week 10
#### Meeting Summary
Busy from exams and deadlines right before break. Discussed via text on progress of subtasks.
#### Tasks
N/A

## Week 11
#### Meeting Summary
Spring Break
#### Tasks
N/A

## Week 12
#### Meeting Summary
Could not meet with teammates as I was out of the country until Tuesday night. They discussed focusing work more on AES and expressed interest in obtaining a Chipwhisper for actual power rather than generated. During the meeting was suggested to  work on chipwhisperer tutorials using simulated data. We were encouraged to gather lots of statistics for the final presentation.

#### Tasks
Looked into [ChipWhisperer](https://hackaday.io/project/956-chipwhisperer-security-research):
ChipWhisperer is an open-source hardware and software platform built specifically for side-channel attacks and fault injection research. From a security perspective it matters because it lowers the barrier to performing attacks that were previously only feasible in well-funded labs. Making it both a valuable research tool and a demonstration of how accessible hardware-level cryptographic attacks have become.

The platform is primarily used for two attack classes. Power analysis, which is what the CPA code in this project implements, and fault injection, where faults are deliberately induced in a target device's operation while simultaneously monitoring side-channel information to exploit potential vulnerabilities. A key hardware design decision that makes it effective is its synchronous capture method, this reduces the required sample rate, lowers data storage requirements, and improves trace synchronization, which directly addresses the noise and timing problems that make software-based side-channel work so difficult (O'Flynn, C., & Chen, Z. D. (2014)). [Source](https://www.semanticscholar.org/paper/ChipWhisperer:-An-Open-Source-Platform-for-Hardware-O'Flynn-Chen/4ba08aba88acc0b7045c4507bb41bc403a92457f)

## Week 13
#### Meeting Summary
We did not meet this week due to conflicting schedules and decided to just continue to work on our subtasks. 

#### Tasks
made an updated password checker to work on black box and no sleep implementation under timing attack refined: password_checker.rs

<img width="645" height="153" alt="image" src="https://github.com/user-attachments/assets/c5b6df14-c28b-497b-a936-407d6f817c9f" />

<img width="689" height="281" alt="image" src="https://github.com/user-attachments/assets/01042977-199c-45c2-b971-0402e91aabd8" />

<img width="846" height="413" alt="image" src="https://github.com/user-attachments/assets/63a346c2-24e2-4244-b0c4-35cea682a626" />
<img width="865" height="389" alt="image" src="https://github.com/user-attachments/assets/205f415e-e55e-49a1-97cd-1c37a0e8e45e" />


The function vulnerable_check_password() first checks length, which is an immediate and intentional leak. If your attempt is the wrong length it returns instantly, telling the attacker exactly how long the real password is. From there it compares bytes one at a time and returns false the moment it finds a mismatch. This early exit is the central vulnerability. A correct first character means the loop runs one iteration longer than a wrong one, and that extra iteration costs measurable time. Each additional correct character adds another iteration's worth of work, giving the attacker a clear signal to climb toward the correct password one character at a time.

We use black_box() to prevent Rust complier to optimize code. Without black_box(), it would look at the comparison loop, determine that SECRET is a compile-time constant, and potentially optimize away the entire character-by-character structure. Collapsing it into a single branch or even a constant. black_box() tells the compiler "treat this value as if it could be anything at runtime, don't optimize around it." It's applied to both the attempt bytes and the secret bytes during comparison, and also applied inside do_per_char_work() to keep the accumulator from being precomputed.
The main loop reads password attempts line by line from stdin and prints either "user authenticated!" or "password is incorrect" to stdout. The attacker runs this binary as a subprocess, writes a guess, starts a timer, and stops it when a response comes back. They never read the source, they just measure wall time. Correct characters produce longer response times because more iterations of do_per_char_work() execute before the early exit fires.
sleep() was the original stand-in for per-character cost but it has two fatal problems: OS-controlled so it's inconsistent, and millisecond delays are absurdly large compared to real cryptographic operations. do_per_char_work() replaces it with a tight arithmetic loop that runs 50,000 iterations of a linear congruential generator, a standard pseudorandom number formula.
## Week 14
#### Meeting Summary
Met with Carter, Aly, and Piper on Wednesday and discussed how we could get more statistics for Piper's volatile attack and then turning it into a two-file attack. I mentioned I was not done implementing my version of the attack and will need more time before I could implement statistics.

#### Tasks
Writing attacker, I started simple: Spawn the checker, send a guess, measure wall time, pick the slowest candidate. One measurement per character, move on. It didn't work. Most likely because a single timing measurement on a general-purpose OS carries too much noise (e.g. scheduler jitter, cache misses, pipe latency) which can trivializes the ~100–200ns signal I was after. I needed more data points.

I collected 800 samples per candidate and averaged them, hoping noise would cancel out. It helped, but looking it up, it seems OS jitter tends to cluster rather than cancel, a busy system biases entire batches of measurements in the same direction. Single outliers could also drag the mean far from the true value. The password was still wrong, but the same wrong answers started appearing consistently, which at least told me the noise had structure.
To fight outliers I wrote measure_candidate(): 
<img width="607" height="234" alt="image" src="https://github.com/user-attachments/assets/079caa4d-c3d8-4382-9b8d-e421e33071c7" />
it sorts all 800 samples, trims the top and bottom 40, and takes the median of what's left. More stable, but stability isn't accuracy. I still had no way to know whether the winner was genuinely faster or just got lucky.

<img width="711" height="427" alt="image" src="https://github.com/user-attachments/assets/edbb27ff-d6e8-4fb6-b812-f2852fb651b2" />
<img width="541" height="129" alt="image" src="https://github.com/user-attachments/assets/d4a610d0-7bdc-43f3-bbe8-c85dd780044c" />

I added CandidateStats to track each candidate's full distribution and wrote welch_t() to compute a Welch t-statistic between the top two candidates, essentially asking how likely the gap between them is to be real rather than chance. A t-value above 3.5 would mean I could commit confidently.
I restructured the attack into rounds. Each round checks the t-statistic between first and second place: if it's below the threshold, collect more samples for the top three and try again. crack_char() runs this loop up to MAX_ROUNDS times before committing to whoever is ahead.
<img width="800" height="636" alt="image" src="https://github.com/user-attachments/assets/f840ec78-a378-4ffe-981f-5bdd9fb0f1f2" />

The results:

round 0: best='1' mean=46364ns  runner-up='Z' mean=44964ns  t=0.77
round 1: best='W' mean=42854ns  runner-up='Y' mean=42066ns  t=0.28

The t-values never approached 3.5, and the best candidate kept changing each round. The framework was working: it seems there's nothing reliable to find.I added a calibration step upfront: 200 samples each of zero correct characters versus one correct character, compared directly:

Baseline median:    36400ns
1-correct median:   34300ns
Gap:                0ns

The one-correct measurement came back faster than baseline, which shouldn't be possible. The noise on individual measurements was simply larger than the signal itself. No amount of statistics recovers a signal smaller than the noise floor of the instrument.It recovered Zn#kM which is not r4ndomP@ss. As Piper mentioned before a general-purpose OS is just too noisy and a bad environment to measure nanosecond differences.

## Week 15
#### Meeting Summary
Presentation is on Thursday, presented the results and limitations of Piper's implementation of the timing attack where she amplifies Do_per_char_work() to see just how much is necessary to get the correct character.
#### Tasks
Our next goals is to do tutorials and be able to implement attacks and defenses using devices like the ChipWhisperer.

# Fall 2026
 
**Project:** PUF (Physical Unclonable Function) subteam, cyber-physical power grid security.
**Arc of the semester:** learned what PUFs are (Weeks 2-3) → reviewed and re-ran the previous team's SRAM PUF work (Weeks 4-5) → switched to FPGA ring-oscillator (RO) PUFs and learned Verilog (Weeks 6-9) → simulated an RO PUF (Week 10) → built it on a real ZC702 board and hit a readout problem (Weeks 11-12).
 
---
 
## Week 1
 
### Entry 1: Course introduction
 
I was absent this week because I had not yet signed up for the class. I went through the introduction slides afterward. They repeat the previous semester's material and describe the high-level picture: a power grid used as a cyber-physical simulation.
 
---
 
## Week 2
 
### Entry 1: Choosing a security subteam
 
I am interested in the security side, so I compared the four subteam topics.
 
* **PUFs (Physical Unclonable Functions).** Hardware "fingerprints": tiny manufacturing variations make each chip unique, and they cannot be copied, even by the manufacturer. They are used for device identity and authentication without storing a secret key that could be stolen. In a power grid they could authenticate sensors, meters or embedded controllers. [Wikipedia](https://en.wikipedia.org/wiki/Types_of_physical_unclonable_function)
* **Side channels.** Unintended information leaks from a running system, such as power use, timing, electromagnetic emissions or sound. Side-channel attacks use these leaks to extract secrets (for example encryption keys) without breaking the algorithm itself. The defensive side studies how to detect and prevent the leaks. [Wikipedia](https://en.wikipedia.org/wiki/Side-channel_attack)
* **FPGA (Field-Programmable Gate Array).** A reconfigurable chip whose logic can be rewired for a custom task. FPGAs are common in industrial control systems, including power grids, because they are fast and customizable. This subteam likely implements and tests security mechanisms (encryption, PUFs) on FPGA hardware, or studies FPGA-specific vulnerabilities. [Wikipedia](https://en.wikipedia.org/wiki/Field-programmable_gate_array)
* **Disk encryption.** Protecting stored data so it is unreadable without the key. In a grid it could secure data logs, firmware or control-system storage against tampering or theft. [Wikipedia](https://en.wikipedia.org/wiki/Disk_encryption)
 
**Next:** read more about PUFs.
 
---
 
## Week 3
 
### Entry 1: Reading about SRAM PUFs
 
I read more about PUFs and reviewed the previous semester's members' work. I read the [white paper](https://data.embeddedcomputing.com/uploads/articles/whitepapers/14491.pdf) they referenced, which describes an SRAM PUF.
 
Key points:
* **Unique:** every chip's SRAM cells settle differently at power-up, so no two chips behave the same.
* **Consistent:** each cell has a preferred start-up state, so the pattern is mostly repeatable.
* **Secure:** the key can only be extracted while the chip is powered on.
* **Noisy:** a small fraction of cells still change from boot to boot, so error correction is needed. This is done in two phases:
  * *Enrollment* (one time): the first response is mapped to a codeword, and the mapping is stored as the *activation code* (also called *helper data*). It does not reveal the key and is only valid for that chip.
  * *Reconstruction*: when the device authenticates, the PUF runs again and the noise-free key is recovered using the activation code.
 
<img width="675" height="195" alt="SRAM PUF enrollment and reconstruction" src="https://github.com/user-attachments/assets/812e484d-d8a5-4a3c-a5b0-860ed362968b" />
 
### Entry 2: Introductory slides
 
I worked on slides that explain what a PUF does to an audience with no prior knowledge, and that lay out the PUF subteam's short- and long-term goals.
 
---
 
## Week 4
 
### Entry 1: Analysis of the previous team's SRAM PUF
 
I studied how the previous team extracted and used SRAM start-up values.
 
**Extracting the data**
* They edited a configuration file (`memory.x`) to reserve a memory region the program was not allowed to use, so it stayed "blank" until they read it.
* They wrote Rust code that dumps half of one SRAM bank (65,536 bits) and streams it to a laptop over a debug cable.
* Two problems came up. The first ~130 addresses were corrupted because the debugger interfered with start-up, which a small delay fixed. Logging without the debugger attached produced garbage, so the debug probe must always be connected.
* They repeated the read 40 times per board on two boards, so there would be enough data to see patterns.
 
<img width="1474" height="913" alt="Previous team's SRAM extraction setup" src="https://github.com/user-attachments/assets/3e43f3de-7ec4-413d-a35a-ebc60c9dfdd9" />
 
**Measuring stability**
* Python scripts check each bit position across all 40 boots and give it a stability score.
* Averaged over the chip, about 4% of bits flip between boots (about 4 in every 100).
 
**Fuzzy extractor (key generation)**
* *Enrollment:* read the chip many times and take a per-bit majority vote to get a clean reference pattern. Generate a secret key and combine it with the reference using a BCH error-correcting code. The result is the helper data, which is safe to publish because it reveals nothing about the key.
* *Reconstruction:* on a later boot, the new noisy reading is combined with the helper data. BCH corrects the few bit errors and outputs the same key.
 
**Result:** the pipeline worked only partly. One board regenerated the key 22 of 40 times and the other 32 of 40. The failure rate matched what they had predicted mathematically, so the approach looks sound but needs tuning (correct more errors, or discard the least reliable bits before building the key).
 
---
 
## Week 5
 
### Entry 1: Re-running the SRAM analysis and checking it
 
I cloned the previous team's repo ([cps-vip/pufs](https://github.com/cps-vip/pufs/tree/main/puf_memory_analyzer)) and ran the whole pipeline myself: parse the raw SRAM dumps into bits, compute bit stability, find BCH parameters, and test key recovery.
 
**Correction 1: the pipeline works as described.** Last week I had described it without confirming it. Everything reproduced their numbers:
 
| Board | Average bit instability | Keys recovered |
|---|---|---|
| 1724 | 4.00% | 22 / 40 |
| 5223 | 4.12% | 32 / 40 |
 
**Correction 2: uniqueness was already checked.** I had assumed nobody compared the two boards, but their code does. 50.35% of bits differ between the majority patterns of boards 1724 and 5223, close to the ideal 50%. This only compares averaged patterns. A stricter check would compare all 40 readings of one board against all 40 of the other. I have not done that yet.
 
**New issue: the recovery test is biased.** They build the reference from all 40 readings, then test that same reference on the same 40 readings, which is testing on the data used to build the answer key. I expect the real success rate is lower than 22/40 and 32/40 once the test is fair (build the reference from some trials, test on unseen ones).
 
**Sanity check:** one reading is 49.7% ones, so the SRAM region is not contaminated by leftover program data.
 
**Next steps**
1. Compare every board 1724 reading against every board 5223 reading.
2. Rebuild the recovery test with a held-out set.
3. Use the per-bit stability scores to drop the least stable bits before building keys.
 
---
 
## Week 6
 
### Entry 1: Switching to FPGA PUFs
 
The team is moving from SRAM PUFs to PUFs on an FPGA (AMD PYNQ-Z2).
 
An FPGA is reconfigurable hardware. Unlike a CPU or GPU, whose circuits are fixed at manufacture, an FPGA is built from an array of programmable logic blocks joined by flexible interconnect, which can be configured to act as anything from simple gates to complex operations. Source: [IBM, FPGAs](https://www.ibm.com/think/topics/field-programmable-gate-arrays)
 
### Entry 2: Verilog basics, part 1
 
Verilog is a hardware description language (HDL). Without it, a design goes state machine → truth table with state transitions → K-map → optimized circuit. With Verilog it goes state machine → Verilog → optimized circuit.
 
**Module.** The basic building block, like a function: a "black box" with inputs, outputs and its own internal logic. Example: [Arbiter](https://www.asic-world.com/verilog/verilog_one_day1.html#Introduction).
 
<img width="319" height="153" alt="Verilog module example" src="https://github.com/user-attachments/assets/63d8d99b-6b82-43d2-b71d-10fdceeab5c8" />
<img width="434" height="355" alt="Verilog port declarations" src="https://github.com/user-attachments/assets/3ec2d7f3-4153-4914-a318-a0d233175661" />
 
Port direction can be written alongside the port in Verilog-2001. A third port type is bidirectional: `inout [msb:lsb] name`.
 
**Data types.** A `reg` stores a value. A `wire` only carries a signal between elements.
 
**Operators and control flow** match C (`if`, `else`, `repeat`, `while`, `for`, `case`). The difference is that the code must describe hardware that can actually exist.
 
**Unintended latches.** An `if` without an `else` (or a `case` without a default) leaves the output undefined for some inputs, so the synthesizer inserts a latch (a memory element) where combinational logic was intended. Every output must be defined for every input.
 
```verilog
always @(*) begin
    if (enable == 1'b1) begin
        data = 10;
    end
    // no else: data is not defined when enable is 0, so a latch is created
end
```
 
**Modeling styles** (from [asic-world](https://www.asic-world.com/verilog/verilog_one_day2.html)):
* Combinational logic can be written with `assign` or `always`.
* Sequential logic can only be written with `always`.
* `initial` blocks are used only in test benches.
 
**Initial blocks** run once at the start of a simulation. If there are several, they all start in parallel at time zero.
 
### Entry 3: Verilog basics, part 2
 
**Always blocks.** An `always` block runs whenever its *sensitivity list* triggers, for example `always @(posedge clk)` runs on each rising clock edge.
 
**Blocking vs non-blocking assignment.** `=` (blocking) updates immediately and is used for combinational logic. `<=` (non-blocking) reads all right-hand values before the clock edge and updates the left-hand variables in parallel, and is used for sequential logic. In the example below, `q1`, `q2` and `q3` each end up with the previous stage's value from before the edge, forming a 3-stage shift register.
 
```verilog
always @(posedge clk) begin
    q1 <= d;
    q2 <= q1;
    q3 <= q2;
end
```
 
<img width="430" height="180" alt="Shift register timing" src="https://github.com/user-attachments/assets/6af20194-413e-4aa0-b666-bcea789b97f5" />
 
**Assign statements** model combinational logic only and execute continuously.
 
**Impedance.** *Low impedance:* the output actively drives the wire to 0 or 1, so current flows easily and it controls the wire. *High impedance:* resistance is so high that almost no current flows, so the output has no influence on the wire, as if it were disconnected.
 
**Functions and tasks.** Both are like functions in other languages and have similar syntax. Functions are for combinational logic and can return a value. Tasks can contain delays but cannot return a value.
 
**Test benches** are used to test code. `$finish` ends the simulation. `$monitor` watches a list of signals and prints them in a chosen format when they change.
 
---
 
## Week 7
 
### Entry 1: Getting access to the server and Vivado
 
At this point I understood the goal as getting a ring oscillator running on an FPGA and reading its output. I still needed to read the paper more closely.
 
I connected to the server from my Linux VM following the [Linux Server Tutorial](https://github.com/cps-vip/cps-cosimulation-env/wiki/Linux-Server-Tutorial).
 
**Problem: no display.** Vivado would not open a window because the VIP server is headless and has no display of its own. X11 is a client/server system: Vivado is the X client and sends drawing requests to an X server. Adding `-X` or `-Y` to the `ssh` command forwards those requests to the display on my own machine (`-X` is untrusted forwarding, `-Y` is trusted forwarding).
 
```bash
ssh -X <user>@<server>
```
 
I then started testing Vivado with Digilent's [Getting Started guide](https://digilent.com/reference/vivado/getting_started/start). I paused there until I could find out which board I can access on the server.
 
---
 
## Week 8
 
### Entry 1: First attempt at a Vivado project
 
Prisha and I met and used one of the server's boards. We tried to create a project, but Vivado on the server lagged badly, so we postponed it.
 
### Entry 2: Midterm report and paper reading
 
I made the slides for the midterm report, which I will present. I also read more of the [Suh & Devadas FPGA PUF paper](https://ece-research.unm.edu/jimp/HOST/papers/Devadas_DAC07_PUF.pdf).
 
---
 
## Week 9
 
### Entry 1: Introduction to FPGA PUFs
 
To consolidate my learning, I wrote a short introduction to FPGA PUFs.
 
<img width="2880" height="8502" alt="Introduction to FPGA PUFs" src="https://github.com/user-attachments/assets/0aadb815-7eed-45af-ab83-6c4660ec4ec8" />
 
---
 
## Week 10
 
### Entry 1: RO PUF simulation and Vivado setup guide
 
Prisha and I met to work on our PUF implementation. We generated an RO PUF simulation that covers everything our goals involve, as a test run and mock case. For the real implementation we plan to write the design from scratch with limited AI use.
 
Below is the setup guide we wrote for running it in Vivado (board: PYNQ-Z1, chip Zynq-7020, part `xc7z020clg400-1`). No physical board is needed for any of it.
 
**The design**
* Each ring oscillator (RO) is 1 AND + 3 inverters = 4 LUTs = one slice, so every RO has identical routing. The design has 32 ROs.
* Ready: the PUF core (`ro.v`, `ro_counter.v`, `puf_core.v`, `puf_sweep.v`), testbenches, a placement script, and `ro_only.xdc` for a board-free build test.
* Not ready: a PYNQ-Z1 top level (pins, LEDs, reading results through the ARM processor). `top_basys3.v`, `uart_tx.v` and `puf.xdc` are for a different board (Basys 3) and must not be used for PYNQ builds.
 
**Part 1: files.** Unzip `ro_puf.zip` into a folder with no spaces in the path (Vivado can break on spaces), and remove any older copy. It contains:
* `rtl/`: the circuit files above, plus Basys 3 files that are not used yet
* `sim/`: `tb_puf.v`, `tb_top.v`
* `constraints/`: `ro_only.xdc`, `ro_placement.tcl` (and `puf.xdc`, Basys 3 only)
* `scripts/`: `puf_analyze.py`, `run_sim.sh`, `README.md`
 
**Part 2: Vivado.** The server already has it. On a personal Windows or Linux PC (not Mac), install Vivado ML Standard (free; covers the Zynq-7020) with only the Zynq-7000 device family, which takes 1-2 hours.
 
**Part 3: create the project**
1. Create Project → RTL Project, named `ro_puf_hw`, in a folder without spaces.
2. Add sources `ro.v`, `ro_counter.v`, `puf_core.v`, `puf_sweep.v` (leave "Copy sources into project" unticked). Do not add the Basys 3 files.
3. Add constraints: only `constraints/ro_only.xdc`.
4. Part: `xc7z020clg400-1`.
5. Set `puf_sweep` as the top module.
6. Settings → Implementation → Place Design → `tcl.pre` → select `constraints/ro_placement.tcl`.
 
**Part 4: behavioral simulation**
1. Add `sim/tb_puf.v` as a simulation source and set `tb_puf` as the simulation top.
2. Settings → Simulation → Compilation → `xsim.compile.xvlog.more_options` = `-d SIM`. This switches on the fake-chip RO model. Without it the counts stay 0 or X.
3. Simulation tab → `xsim.simulate.runtime` = `all`.
4. Run Behavioral Simulation. The Tcl console should print 10 lines of `board=1 run=N response=e3e7`.
5. To emulate other chips, set `xsim.simulate.xsim.more_options` = `-testplusarg board=2` (or 3), then relaunch.
 
| board | expected response |
|---|---|
| 1 | e3e7 |
| 2 | a797 |
| 3 | 9e5c |
 
6. For waveforms, add `state`, `pair_en`, `ch` and `response` from `tb_puf/dut/u_core`, plus `u_ro/out` and `u_cnt/count` for `g_ro[0]` and `g_ro[1]`. Restart, run all, and zoom in on a race: two RO outputs toggling and two counts climbing at slightly different speeds.
 
**Part 5: synthesis.** Run Synthesis, open the Synthesized Design, and look at the schematic under `u_core → g_ro[0] → u_ro`. Good: 4 LUTs in a loop (`u_and` as LUT2, `u_inv1/2/3` as LUT1). Bad: the loop is missing or merged into one LUT, which means Vivado optimized the oscillator away. Spot-check other ROs (for example `g_ro[15]` and `g_ro[31]`).
 
**Part 6: implementation and placement check.** Run Implementation. `ro_placement.tcl` locks each RO into one slice, with LUTs in the same A/B/C/D order. In the log, look for `ro_placement.tcl: placed 32 ROs, slice type = SLICEL` (or SLICEM; either is fine if it is the same for all). Problems look like `ERROR: could not find exactly one cell…` (the RO names did not match) or `WARNING: RO n … is SLICEM but RO 0 is SLICEL`. In the Device view there should be 32 evenly spaced blocks in a 4-column by 8-row grid. Check utilization (a few percent of the chip), timing (warnings about RO "clocks" are expected) and DRC.
 
**Part 7: bitstream.** Generate Bitstream. The output is `ro_puf_hw/ro_puf_hw.runs/impl_1/puf_sweep.bit`. Warnings about unplaced I/O (`NSTD-1`, `UCIO-1`) and the combinational loop (`LUTLP-1`) are expected: `ro_only.xdc` downgrades them so the build finishes. This build has no pins assigned, so it proves the design builds but cannot be loaded onto a board.
 
### Entry 2: Where we stopped, and a paper to follow
 
We got as far as Part 4 (behavioral simulation) and ran out of time before completing it.
 
A candidate paper to base our simulation on: [Improved Ring Oscillator PUF: An FPGA-friendly Secure Primitive](https://doi.org/10.1007/s00145-010-9088-4) ([full text](https://link.springer.com/content/pdf/10.1007/s00145-010-9088-4.pdf)). It analyzes RO PUFs on FPGAs, including how systematic process variation hurts uniqueness and how to reduce noise in the responses. Those are the reliability and uniqueness properties our simulation checks.
 
---
 
## Week 11
 
### Entry 1: Building the RO PUF on the ZC702
 
**Goal:** put a working ring-oscillator PUF on the Zynq ZC702 board and read oscillator counts back, following Suh & Devadas, "Physical Unclonable Functions for Device Authentication and Secret Key Generation," DAC 2007 ([PDF](https://www.csl.cornell.edu/~suh/papers/dac07.pdf)).
 
**Background.** Identical ring oscillators run at slightly different speeds on each chip because of manufacturing variation. Count each oscillator's cycles in a fixed time window, compare pairs, and the faster of each pair gives one bit. Comparing pairs, instead of thresholding one oscillator, helps because heat and voltage changes slow both oscillators together, so their ordering is far more stable than either absolute speed. The paper reports about 46% inter-chip and 0.48% intra-chip variation on Virtex-4 FPGAs. Those are the paper's results, not ours.
 
**Setup**
* Board: Zynq-7000 ZC702 (`xc7z020clg484-1`), on a remote server I reach over SSH. I do not have physical access to it.
* Tool: Vivado 2025.2 on that server.
* Work folder `~/ropuf`, containing `ro.v`, `ro_puf.v`, `top.v`, `pins.xdc`, `build.tcl`.
 
```bash
source /tools/Xilinx/2025.2/Vivado/settings64.sh
mkdir -p ~/ropuf/ip && cd ~/ropuf
```
 
**Design (simplified from the paper's Figure 2)**
* 16 ring oscillators, each 1 NAND (enable) + 4 inverters, written as LUT primitives.
* A 16-to-1 mux selects one oscillator. A stopwatch on the 200 MHz board clock opens a window of about 5 ms. A counter clocked by the selected oscillator, divided by 8, counts cycles. A faster oscillator gives a bigger count.
* Readout is through a VIO (Virtual Input/Output) debug core, so no ARM software is needed. Bits are compared offline.
* Simplifications: 16 oscillators instead of 1024, and placement was left to Vivado. The locked-placement design from Week 10 was not used in this build.
 
`ro.v` (`DONT_TOUCH` stops Vivado from deleting the loop as useless logic):
```verilog
module ro (input en, output out);
    (* DONT_TOUCH = "TRUE", ALLOW_COMBINATORIAL_LOOPS = "TRUE" *) wire [4:0] n;
    (* DONT_TOUCH = "TRUE" *) LUT2 #(.INIT(4'h7))  u0 (.O(n[0]), .I0(en),   .I1(n[4])); // NAND
    (* DONT_TOUCH = "TRUE" *) LUT1 #(.INIT(2'b01)) u1 (.O(n[1]), .I0(n[0]));            // inverter
    (* DONT_TOUCH = "TRUE" *) LUT1 #(.INIT(2'b01)) u2 (.O(n[2]), .I0(n[1]));
    (* DONT_TOUCH = "TRUE" *) LUT1 #(.INIT(2'b01)) u3 (.O(n[3]), .I0(n[2]));
    (* DONT_TOUCH = "TRUE" *) LUT1 #(.INIT(2'b01)) u4 (.O(n[4]), .I0(n[3]));
    assign out = n[4];
endmodule
```
 
`ro_puf.v` (control: `ctrl[0]` = start, `ctrl[5:1]` = which oscillator, `ctrl[6]` = oscillators on; status: `status[31]` = done, `status[23:0]` = count). This module has never been verified on hardware.
```verilog
module ro_puf #(parameter NUM_RO = 32) (
    input         clk,        // trusted 200 MHz clock
    input  [6:0]  ctrl,
    output [31:0] status
);
    wire start = ctrl[0];
    wire [4:0] sel = ctrl[5:1];
    wire ro_en = ctrl[6];
 
    // the oscillators
    wire [NUM_RO-1:0] ro_out;
    genvar i;
    generate
        for (i = 0; i < NUM_RO; i = i + 1) begin : g
            ro u (.en(ro_en), .out(ro_out[i]));
        end
    endgenerate
    wire ro_sel = ro_out[sel];
 
    // stopwatch in the trusted clock domain
    reg [20:0] win = 0;
    reg active = 0, done = 0, start_q = 0;
    always @(posedge clk) begin
        start_q <= start;
        if (start & ~start_q) begin win <= 0; active <= 1; done <= 0; end
        else if (active) begin
            win <= win + 1;
            if (win[20] & win[4]) begin active <= 0; done <= 1; end  // window + settle time
        end
    end
    wire clr  = active & (win < 4);                // reset counters at the start
    wire gate = active & ~win[20] & (|win[19:3]);  // counting allowed
 
    // counting in the oscillator's clock domain
    reg g1 = 0, g2 = 0;
    always @(posedge ro_sel or posedge clr)
        if (clr) begin g1 <= 0; g2 <= 0; end
        else     begin g1 <= gate; g2 <= g1; end
 
    reg t0 = 0, t1 = 0, t2 = 0;
    reg [23:0] cnt = 0;
    always @(posedge ro_sel or posedge clr) if (clr) t0 <= 0; else if (g2) t0 <= ~t0;
    always @(posedge t0     or posedge clr) if (clr) t1 <= 0; else t1 <= ~t1;
    always @(posedge t1     or posedge clr) if (clr) t2 <= 0; else t2 <= ~t2;
    always @(posedge t2     or posedge clr) if (clr) cnt <= 0; else cnt <= cnt + 1;
 
    assign status = {done, 7'b0, cnt};
endmodule
```
 
`top.v` (`vio_0` is generated by the build script, there is no Verilog file for it):
```verilog
module top (input sysclk_p, input sysclk_n);
    wire clk;
    IBUFDS ibuf (.I(sysclk_p), .IB(sysclk_n), .O(clk));
    wire [6:0]  ctrl;
    wire [31:0] status;
    vio_0 v (.clk(clk), .probe_in0(status), .probe_out0(ctrl));
    ro_puf #(.NUM_RO(16)) p (.clk(clk), .ctrl(ctrl), .status(status));
endmodule
```
 
`pins.xdc` (clock pins checked against the official board file in Entry 2). The last line downgrades Vivado's "combinational loop" error to a warning. Without it the build refuses to finish, because ring oscillators are exactly what that check forbids.
```tcl
set_property -dict {PACKAGE_PIN D18 IOSTANDARD LVDS_25} [get_ports sysclk_p]
set_property -dict {PACKAGE_PIN C19 IOSTANDARD LVDS_25} [get_ports sysclk_n]
create_clock -period 5.000 [get_ports sysclk_p]
set_property SEVERITY {Warning} [get_drc_checks LUTLP-1]
```
 
**Build.** One batch script creates the VIO, synthesizes, places, routes and writes the bitstream. `create_ip` fails if the `ip` folder does not exist, which was my first error, so the script creates it.
```tcl
set part xc7z020clg484-1
create_project -in_memory -part $part
set_property target_language Verilog [current_project]
read_verilog {ro.v ro_puf.v top.v}
read_xdc pins.xdc
 
file mkdir ip
create_ip -name vio -vendor xilinx.com -library ip -module_name vio_0 -dir ./ip
set_property -dict [list \
    CONFIG.C_NUM_PROBE_IN  {1}  CONFIG.C_PROBE_IN0_WIDTH  {32} \
    CONFIG.C_NUM_PROBE_OUT {1}  CONFIG.C_PROBE_OUT0_WIDTH {7}] [get_ips vio_0]
generate_target all [get_ips vio_0]
synth_ip [get_ips vio_0]
 
synth_design -top top -part $part
report_utilization -file util_synth.rpt
write_checkpoint -force post_synth.dcp
 
opt_design
# explicit debug-hub settings, added while debugging Entry 2
set_property C_CLK_INPUT_FREQ_HZ 200000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false    [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1           [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk]
place_design
route_design
report_drc -file drc.rpt
report_timing_summary -file timing.rpt
 
write_bitstream -force top.bit
write_debug_probes -force top.ltx
puts "BUILD DONE"
```
```bash
vivado -mode batch -source build.tcl -log build.log -journal build.jou
```
The `.ltx` file is needed so the Hardware Manager knows the probe names.
 
**Results**
 
| Check | Result |
|---|---|
| Slice LUTs after synthesis | 303 of 53,200 (0.57%) |
| LUT1 / LUT2 | 70 / 22 (expected: 16 × 4 = 64 inverters and 16 NANDs, plus control logic) |
| Loops after routing | `LUTLP-2 ... Combinatorial Loop Allowed: 16` in `drc.rpt` |
| Bitstream load | "End of startup status: HIGH" |
 
```bash
grep -i "LUT1\|LUT2\|Slice LUTs" util_synth.rpt
grep -i "LUTLP" drc.rpt | head -5
```
 
The `LUTLP-2` count of 16 matches the 16 oscillators (a `grep -c` returns 17 because it also counts the table header line). So the loops survived synthesis and routing, and the design loaded on the real board. No oscillator frequency has been measured yet.
 
**Next:** read the counters through the VIO (Entry 2).
 
### Entry 2: Readout debugging: VIO "debug hub not detected"
 
**Goal:** read oscillator counts from the programmed board through the VIO.
 
**Procedure** (in `vivado -mode tcl`):
```tcl
open_hw_manager
connect_hw_server
open_hw_target
set dev [get_hw_devices xc7z020_1]
current_hw_device $dev
set_property PROGRAM.FILE top.bit $dev
set_property PROBES.FILE top.ltx $dev
set_property FULL_PROBES.FILE top.ltx $dev
program_hw_devices $dev
refresh_hw_device $dev
get_hw_vios
```
 
Planned readout: write `ctrl` (hex `40` = oscillators on, `41` = start oscillator 0, `42` then `43` = oscillator 1, and so on), wait, read `status`, and take the low 24 bits as the count. This loop is written but has never run, because of the problem below:
```tcl
set vio  [lindex [get_hw_vios] 0]
set pin  [get_hw_probes *status*]    ;# adjust to the probe names get_hw_probes prints
set pout [get_hw_probes *ctrl*]
set_property INPUT_VALUE_RADIX  HEX $pin
set_property OUTPUT_VALUE_RADIX HEX $pout
 
proc read_ro {n} {
    global vio pin pout
    set base [expr {64 + 2*$n}]
    set_property OUTPUT_VALUE [format %02X $base] $pout
    commit_hw_vio $vio
    set_property OUTPUT_VALUE [format %02X [expr {$base + 1}]] $pout
    commit_hw_vio $vio
    after 20
    refresh_hw_vio $vio
    scan [get_property INPUT_VALUE $pin] %x val
    if {$val & 0x80000000} { return [expr {$val & 0xFFFFFF}] } else { return -1 }
}
 
set f [open counts.csv w]
for {set r 0} {$r < 50} {incr r} {
    set row {}
    for {set n 0} {$n < 16} {incr n} { lappend row [read_ro $n] }
    puts $f [join $row ,]
}
close $f
```
 
**Problem.** Programming succeeds, but the VIO never appears:
```
INFO: [Labtools 27-1434] Device xc7z020 ... is programmed with a design that has no supported soft debug core(s) in it.
WARNING: [Labtools 27-3361] The debug hub core was not detected.
WARNING: [Labtoolstcl 44-169] No matching hw_vios were found.
```
`get_hw_probes` lists `status` and `ctrl` (from the `.ltx` file), but the device does not respond. The build log confirms a debug hub was generated (`Generating Script for core instance : dbg_hub`).
 
**What I tried, in order**
 
| Test | Result |
|---|---|
| Clock pins vs the official board file | Match |
| All four `BSCAN_SWITCH_USER_MASK` settings (0001, 0010, 0100, 1000) | VIOs found: 0 each time |
| Slower JTAG clock (`PARAMETERS.FREQUENCY 3000000`), reprogram, refresh | Still 0 |
| Explicit debug-hub settings added to `build.tcl` after `opt_design` | Added (see the build script in Entry 1) |
| **Minimal design:** only a clock, a free-running counter and the VIO, no oscillators | **Same failure** |
 
Clock-pin check against the board file:
```bash
find /tools/Xilinx/2025.2 -ipath "*zc702*" -name part0_pins.xml
grep -i -B2 -A6 "sys_clk" /tools/Xilinx/2025.2/data/xhub/boards/XilinxBoardStore/boards/Xilinx/zc702/1.4/part0_pins.xml
```
Output: `sys_clk_n  LVDS_25  C19` and `sys_clk_p  LVDS_25  D18`, which matches `pins.xdc`.
 
Scan-chain loop:
```tcl
foreach m {0001 0010 0100 1000} {
    set_property BSCAN_SWITCH_USER_MASK $m [current_hw_device]
    set_property PROBES.FILE top.ltx [current_hw_device]
    set_property FULL_PROBES.FILE top.ltx [current_hw_device]
    refresh_hw_device [current_hw_device]
    puts "mask $m -> VIOs found: [llength [get_hw_vios]]"
}
```
 
Minimal design used to separate the PUF logic from the debug link (`top_min.v`, built with a script like `build.tcl` that reads `./ip/vio_0/vio_0.xci`):
```verilog
module top_min (input sysclk_p, input sysclk_n);
    wire clk_ibuf, clk;
    IBUFDS ibuf (.I(sysclk_p), .IB(sysclk_n), .O(clk_ibuf));
    BUFG   bg   (.I(clk_ibuf), .O(clk));
    wire [6:0]  ctrl;
    reg  [31:0] cnt = 0;
    always @(posedge clk) cnt <= cnt + 1;
    vio_0 v (.clk(clk), .probe_in0(cnt), .probe_out0(ctrl));
endmodule
```
 
**Conclusion.** The minimal design fails the same way, so the fault is not in the PUF logic. The cause is not yet found. Untested hypotheses: the debug hub's clock is not running, or the JTAG/debug link or board setup is at fault (for example the boot-mode switches, or the FMC VADJ voltage that the LVDS clock bank depends on).
 
**To pick this up**
1. Ask the server admin to run a known-good Xilinx VIO/ILA example on this exact board. If it fails too, the problem is the board or server setup, not our code.
2. Ask whether the boot-mode switches are set for JTAG and whether another user or session holds the hardware server.
3. Test whether the clock is alive without the debug core. This needs someone at the board (I cannot see its LEDs), or a design that reports through the ARM debug port.
4. Once a VIO is detected, run the counter reads and then the repeat-read loop above.
 
---
 
## Week 12
 
### Entry 1: Presentation slides
 
I wrote the presentation covering the semester's work, results and goals.
 
**Slides**
1. *How a Ring-Oscillator PUF Works:* process variation, racing two identical rings, and why comparing pairs is stable (Suh & Devadas, DAC 2007).
2. *Two Implementations:* the hardware build on the ZC702 (16 × NAND + 4 inverters, 16-to-1 mux, about 5 ms window on the 200 MHz clock, VIO readout, placement left to Vivado) versus the placement-locked design (32 × AND + 3 inverters, 16 fixed pairs compared on chip, 10,000 cycles at 100 MHz, locked 4×8 grid), which exists only in simulation so far.
3. *Results:* the hardware evidence (16 loops kept through routing, 0.6% of LUTs, 70/22 LUTs, startup status HIGH) and the Vivado XSim output.
4. *Locking Placement:* why unequal wiring could decide the fingerprint instead of chip variation, and the fix (one ring = 4 LUTs = one slice, same LUT order, pinned by a Tcl script).
5. *Readout Debug: What We Know:* the error, the table of tests, and three planned tests.
6. *Next Steps:* find the fault, build a fallback readout, merge the two designs, then measure.
 
**Rule for every slide:** separate what was *measured on hardware*, what was *simulated*, and what is *planned*. The slides state that simulated chip differences are modeled (±3% per ring) and not measured, that the placement script is written but not yet run through implementation, and that the debug-core cause is a hypothesis that has not been tested.
 
**Evidence collected for the slides**
```bash
cd ~/ropuf
grep -i "LUT1\|LUT2\|Slice LUTs" util_synth.rpt
grep -c "LUTLP" drc.rpt
grep -i "LUTLP" drc.rpt | head -5
```
 
Simulation results quoted on the slides, from the XSim log of testbench `tb_puf.v`: the same response, `0xE3E7`, on 10 of 10 runs, and three emulated chips giving `e3e7`, `a797` and `9e5c`.
 
### Entry 2: Reviewing the slides, and project status
 
**Review.** I checked the draft slides against the evidence above. Every hardware claim traces to a command output, and anything not run on hardware is labeled as simulated or planned. Problems found, with the fix for each:
 
| Issue | Fix |
|---|---|
| The claim "358.7 µs simulated, matching 16 races × 10 runs" does not obviously fit a 100 µs window (10 runs of that length would take at least 1 ms) | Check the window length used in the testbench, then correct the claim |
| "Same response on 10 of 10 runs" is expected from a noise-free simulation | Say that noise is not modeled, so it shows deterministic logic, not reliability |
| LED-based debug tests can't be read on a remote board | Say they need someone at the board, or use the ARM debug port or the known-good-design test |
| "Repeat 16× = fingerprint" is ambiguous: 16 rings give 8 bits if each ring is used once, and the 16-bit response comes from the 32-ring simulated design | State which design is meant |
| "It's the board or cable" is too strong | Also possible: boot-mode switches, server setup |
| "The two designs can be merged" skips the differences between boards (200 MHz vs 100 MHz clock, different pin files) | Say merging needs some rework |
 
<img width="492" height="357" alt="Slide screenshot" src="https://github.com/user-attachments/assets/ba029751-3d29-4ffe-b7b7-e110609cae65" />
 
I recorded my voice over the slides because I was ill.
 
**Where the project stands (for the next student)**
* The ZC702 design builds and loads, and all 16 oscillator loops survive routing.
* No oscillator counts have been read from hardware, because the VIO debug core is not detected, even in a minimal design.
* Resolve that first (Week 11, Entry 2, "To pick this up"). Then run the count-reading loop and the analysis from the original plan: 100+ repeat reads, bit error rate, masking of unstable pairs, and optionally error correction.
* The simulation and the locked-placement script (Week 10) are the starting point for merging a placement-locked design onto the board.
 
