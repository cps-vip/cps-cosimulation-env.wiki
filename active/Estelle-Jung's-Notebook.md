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

## Week 1
### Entry 1
Was absent due to not signing up for class. But introduction slides contain same information from pervious semester, describing high level power grid a cyber physical simulation.

## Week 2
### Entry 1
Described the sub teams. As I am interested in the security side, I am deciding between PUFs, Side channels, FPGA, Disk Encryption, and Side channel attacks.
* PUFs (Physically Unclonable Functions)
Hardware-based "fingerprints" — tiny manufacturing variations in a chip that are unique to that specific piece of hardware and can't be replicated, even by the same manufacturer.
Used for device authentication/identity — proving a specific device is really that device, without needing to store a secret key that could be stolen.
Relevant to power grid security for authenticating sensors, meters, or embedded controllers.
[Wikipedia](https://en.wikipedia.org/wiki/Types_of_physical_unclonable_function)
* Side Channels 
Side channels = unintended information leaks from a physical system while it operates — things like power consumption, timing, electromagnetic emissions, or sound.
Side-channel attacks exploit these leaks to extract secrets (like encryption keys) without breaking the actual cryptographic algorithm.
On the defense side, this subteam likely studies how to detect/prevent such leaks; on the attack side, how such leaks could be exploited on grid hardware.
[Wikipedia](https://en.wikipedia.org/wiki/Side-channel_attack)
* FPGA (Field-Programmable Gate Array)
A type of reconfigurable hardware chip — unlike a normal processor, you can "rewire" its logic circuits for a custom task.
Often used in embedded/industrial control systems (like those in power grids) for speed and customization.
This subteam probably focuses on implementing and testing security mechanisms (encryption, PUFs, etc.) directly on FPGA hardware, and/or studying FPGA-specific vulnerabilities.
[Wikipedia](https://en.wikipedia.org/wiki/Field-programmable_gate_array)
* Disk Encryption
Protecting data stored on physical drives/storage media so it's unreadable without the correct key.
In a power grid context, likely relevant to securing data logs, firmware, or control system storage from tampering or theft.
[Wikipedia](https://en.wikipedia.org/wiki/Disk_encryption)

## Week 3
### Entry 1
Read more into PUFs and reviewed previous semester's members. Read this [white paper](https://data.embeddedcomputing.com/uploads/articles/whitepapers/14491.pdf ) referenced by the old members. This paper described how an SRAM PUF is reliable in nature by each chip's cells are unique making the chip irreproducible, the cells on the device are consistent as they have a preferred start up state and the key is only extractable once powered on, making it secure. While consistent there is a small degree of noise and to correct this, we implement error correction. This is achieved through an _enrollment_ and _reconstruction phase_. The _enrollment phase_ is a one time phase in which the First response is mapped to a codeword and this mapping is stored as the _activation code_ also known as the _helper data_. The AC does not reveal the key and only valid for key reconstruction of the specific chip. When authenticating the device, a new instantiation of the PUF runs and then the actual PUF key without noise is extracted from the AC. This is known as the _reconstruction phase_. 
<img width="675" height="195" alt="image" src="https://github.com/user-attachments/assets/812e484d-d8a5-4a3c-a5b0-860ed362968b" />

### Entry 2
Worked on the slides to accurately depict what a PUF does to those with 0 prior knowledge and the short and long terms goals of the PUF subteam.

## Week 4
### Entry 1
The previous team attempted to extract the SRAM initial values by modifying a configuration file (memory.x) to carve out a memory region the rest of the program wasn't allowed to use, so it stayed "blank" until they read it.
<img width="1474" height="913" alt="image" src="https://github.com/user-attachments/assets/3e43f3de-7ec4-413d-a35a-ebc60c9dfdd9" />
...

They wrote code in Rust to dump half of one SRAM bank (65,536 bits) and stream it to a laptop over a debug cable. They hit two issues: the first ~130 memory addresses were getting corrupted because the debugger interfered with startup, fixed by adding a small delay; and trying to log without the debugger attached produced garbage output, so they had to always use the debug probe. Then they repeated this 40 times per board, on two separate boards, so they'd have enough data to see patterns rather than one lucky (or unlucky) sample.

they then wrote Python scripts to find the bit stability: for each individual bit position, across all 40 boot-ups, did it usually come back the same value? That gives a "stability score" per bit. Averaged across the whole chip, was ~4%,  meaning about 4 bits out of every 100 flip when you reboot.

They then built the fuzzy extractor:
* In a controlled setting, they read the chip many times and took the "majority vote" per bit to get a clean reference pattern.
* They generate a secret key, mathematically combine it with that reference pattern using an error-correcting code (they chose a type called BCH), and save the result as "helper data." This helper data is safe to make public asit reveals nothing.
* Later, on any given boot, the chip's noisy new reading gets combined with the helper data. The BCH code's whole job is to detect and fix the small number of bit errors, spitting out the exact same secret key every time. Even though the raw SRAM reading was never identical twice.

They built and tested this pipeline in Python and it worked, partially: with their chosen settings, one board correctly regenerated the key 22 out of 40 times, the other 32 out of 40. Not reliable enough , the failure rate they predicted mathematically beforehand matched what they actually measured, which is why they're confident the underlying approach is sound and just needs better tuning (correcting more errors, or throwing out the least reliable bits before generating the key).

## Week 5
### Entry 1
I cloned the repo [cps-vip/pufs/tree/main](https://github.com/cps-vip/pufs/tree/main/puf_memory_analyzer) and ran it myself.

Correction 1: Last week I described their pipeline but hadn't confirmed it actually worked. I ran it end to end: parse the raw SRAM dumps into bits, calculate bit stability, find BCH parameters, test the key recovery. Everything matched their numbers exactly. Board 1724 got 4.00% average bit instability and 22/40 keys recovered. Board 5223 got 4.12% instability and 32/40 keys recovered. The pipeline works as described.

Correction 2: Last week I assumed nobody checked if the two boards were actually unique from each other, but their code already does this comparison, I just didn't see it. I ran it: 50.35% of bits differ between board 1724 and board 5223's majority patterns. That's close to the ideal 50%, which is a good sign the boards really are unique.
This only compares the two boards' averaged patterns, not every individual reading against every other. A more thorough check would compare all 40 readings from board 1724 against all 40 from board 5223. I haven't done that yet.

New issue I found: the way they test the 22/40 and 32/40 result is biased in its own favor. They build the reference pattern from all 40 readings (majority vote), then test that same reference against those same 40 readings. That's testing on the data used to build the answer key. A fairer test would build the reference from some trials and test only on trials it hasn't seen. I expect the real success rate is lower than 22/40 and 32/40 once this is fixed.

Sanity check: I counted zeros vs. ones in one reading and got 49.7% ones. Close to 50/50, which means the SRAM region isn't contaminated by leftover program data.

Next steps
Run the proper comparison: every board 1724 reading against every board 5223 reading.
Rebuild the key recovery test with a held-out set, so the reference and the test data don't overlap.
Use the per-bit stability scores they already calculated to drop the least stable bits before building keys.

## Week 6
### Entry 1
We are shifting from SRAM pufs to FPGA (AMD PYNQ-Z2) based puff. FGPA's are high versatile and high performance kind of integrated circuit compared to your CPU or GPU's which are application specific integrated circuits. This reconfigurable versatility is achieved through an array of fixed programmable logic blocks (PLBs) and flexible interconnects that can be configured to perform either complex operations or to serve as simple logic gates. Source: [fgpas](https://www.ibm.com/think/topics/field-programmable-gate-arrays)

### Entry 2
Verilog is a Hardware description language (HDL) used for designing integrated circuits. Without it we start from state machines -> truth tables with state transitions -> K-maps -> optimized circuits but with Verilog we can go from state machines -> Verilog -> optimized circuits. 
**Module** - the equivalent of functions with returns. This is a reserved word in Verilog in which we refer to these "black boxes" as such (things regarding inputs and outputs with its own internal logic working).
E.g. [Arbiter](https://www.asic-world.com/verilog/verilog_one_day1.html#Introduction)
<img width="319" height="153" alt="image" src="https://github.com/user-attachments/assets/63d8d99b-6b82-43d2-b71d-10fdceeab5c8" />
<img width="434" height="355" alt="image" src="https://github.com/user-attachments/assets/3ec2d7f3-4153-4914-a318-a0d233175661" />
_Direction of port can be denoted alongside ports in Verilog 2001._

Another important port type not shown is bidirectional ports. Labeled as: inout [endianness] "name of port".

**Driver** - is a datatype which can either store a value (register) or one that can transition electrons through (wire).

Operators are the same as C. While control statements follow the same logic as C too (if, else, repeat, while, for, case) it is important to be careful that the logic itself is feasible or outputs properly in hardware. 

If-else statements can result in a latch (a memory element) when we want to have combinational logic. Therefore it is important for the output to be defined for every possible input so that the output does not depend solely on current inputs. Same for Case statements.
e.g.\
` always @(*) begin`\
   `if (enable == 1'b1) begin`\
     `data = 10;`\
   `end`\
   `// no else!`\
 `end`\
_data is not defined when enable is 0_

"
In digital there are two types of elements, combinational and sequential. Of course we know this. But the question is "How do we model this in Verilog ?". Well Verilog provides two ways to model the combinational logic and only one way to model sequential logic.
  
  * Combinational elements can be modeled using assign and always statements.
  * Sequential elements can be modeled using only always statement.
  * There is a third block, which is used in test benches only: it is called Initial statement.

" Source:[Variable assignment](https://www.asic-world.com/verilog/verilog_one_day2.html)

**Initial Blocks** - executed once at start of simulation. Used in writing test benches, if there are multiple of these blocks all are executed parallelly at the beginning.

###Entry 3
> Verilog Learning part 2

**Always blocks** as implied by the name always execute and it should have a delay associated with it also known as **Sensitive list** - tells the always block when to execute the code. THe @ symbol is reserved for this block and will be triggered at the condition in the following parathesis. the <= operator is sequential and  = is combinational. Where = updates immediately and <= reads the value before the edge condition and updates the left variables in parallel.
e.g \
`always @(posedge clk) begin \
  q1 <= d; \
  q2 <= q1; \
  q3 <= q2; \
end \`

All three end up equal to value of the previous variable before the clock edge.

<img width="430" height="180" alt="image" src="https://github.com/user-attachments/assets/6af20194-413e-4aa0-b666-bcea789b97f5" />


An **assign statement** is used for modeling only combinational logic and it is executed continuously.


**Low impedance** - the output actively pushes the wire to 0 or 1. Current can flow easily, so it controls the wire.
**High impedance** - huge resistance, so almost no current flows. The output has no influence on the wire, as if you cut it off with a switch.

**Functions and tasks** are equivalent to functions in other programming languages. They both have the same syntax, but tasks can have delays whereas functions are used for combinational logic. Additionally functions can return a value while tasks can not.

**Test Benches**
testing the code. '$finish' terminates and '$monitor' monitors the changes in the signal list and print s them in format we want.

## Week 7
### Entry 1
Our goal is to ? get an oscillator running and read the output? I need to read more on the paper provided.
I got to ssh into the server on my linux VM to work by following the [guide](https://github.com/cps-vip/cps-cosimulation-env/wiki/Linux-Server-Tutorial).

> I ran into the issue of the Display not being set up. This is because the VIP server is a headless server so setting up GUI was  not possible. X11 is a > client/server system in which Vivado is the X client and sends requests to draw on the server screen. To fix this we need to add the flag -X or -Y in 
> front of the server. Where -X is untrusted forwarding and -Y is trusted forwarding. This flag tells the client to connect to a small fake server on the > host machine.

I am now testing Vivado by following this provided [guide](https://digilent.com/reference/vivado/getting_started/start). On pause until I figure out what board I can access in the server

## Week 8
### Entry 1
Me and Prisha met up and are using one of the boards. We attempted to create a project but with extreme lag when accessing the Vivado server we decided to postpone the project.
### Entry 2
Worked on slide for midterm report and will be presenting it. Read a bit more into the paper [FGPA_PUF]( https://ece-research.unm.edu/jimp/HOST/papers/Devadas_DAC07_PUF.pdf)

## Week 9
### Entry 1
Wrote a mini introduction to FGPA Pufs to consolidate my learning. 
<img width="2880" height="8502" alt="index" src="https://github.com/user-attachments/assets/0aadb815-7eed-45af-ab83-6c4660ec4ec8" />

## Week 10
### Entry 1
Met up with Prisha to work on our puf implementation. We generated our RO simulation which does all of what are goals are to do, simply as a test run and a mock case. We plan to work from scratch with limited AI usage for a real implementation\
`RO PUF – Vivado Setup Guide (PYNQ-Z1)
Oct 15, 2026 · @Apple
Overview
Today's goal: run the RO PUF simulation in Vivado and, if time allows, build it (synthesis → implementation → bitstream) for the PYNQ-Z1's Zynq-7020 chip. No board is needed for any of this.
• Board: PYNQ-Z1, chip Zynq-7020, Vivado part number xc7z020clg400-1.
• RO design: 1 AND + 3 inverters = 4 LUTs = one slice, so every RO has identical routing.
• Ready now: the PUF core (ro.v, ro_counter.v, puf_core.v, puf_sweep.v), the testbenches, the placement script, and ro_only.xdc for a board-free build test.
• Not ready yet: a PYNQ-Z1 top level (pins, LEDs, reading results through the ARM processor). top_basys3.v, uart_tx.v and puf.xdc are for a different board — don't use them for PYNQ builds.
Part 1 — Get the files
1. Send the latest ro_puf.zip to whoever runs Vivado (your partner, or upload it to the server once you have an account).
2. Unzip it into a folder with no spaces in the path, e.g. C:\fpga\ro_puf (Windows) or ~/fpga/ro_puf (Linux server). Vivado can break on paths with spaces.
3. Delete or rename any older ro_puf folder so nobody builds the old version.
4. Check the folder contains:
    ◦ rtl/ — the circuit (ro.v, ro_counter.v, puf_core.v, puf_sweep.v, plus Basys 3 files you won't use yet)
    ◦ sim/ — tb_puf.v, tb_top.v
    ◦ constraints/ — ro_only.xdc, ro_placement.tcl (and puf.xdc, Basys 3 only)
    ◦ scripts/puf_analyze.py, run_sim.sh, README.md
Part 2 — Install Vivado (skip if using the server)
On the instructor's server Vivado is already installed — skip to Part 3. On a personal Windows/Linux PC, budget 1–2 hours. Vivado does not run natively on Macs.
1. Create a free AMD account at amd.com.
2. On AMD's downloads page, open Vivado → latest version → download the Self Extracting Web Installer for Windows or Linux.
3. Run it and sign in with the AMD account.
4. Choose:
    ◦ Product: Vivado
    ◦ Edition: Vivado ML Standard (free; covers the Zynq-7020)
    ◦ Devices: tick SoCs → Zynq-7000 only; untick everything else to save tens of GB
    ◦ Install folder: keep the default
5. Finish the install and open Vivado. No license is needed for the Zynq-7020 in the Standard edition.
Menu names below can differ slightly between Vivado versions.
Part 3 — Create the Vivado project
1. Vivado → Create Project → Next.
2. Name ro_puf_hw; location any folder without spaces → Next.
3. Type: RTL Project → Next.
4. Add Sources → Add Files → select these four from rtl/:
    ◦ ro.v, ro_counter.v, puf_core.v, puf_sweep.v
    ◦ Do not add top_basys3.v or uart_tx.v (Basys 3 only), and nothing from sim/ here.
    ◦ Leave "Copy sources into project" unticked so edits to the original files are picked up.
5. Add Constraints → add constraints/ro_only.xdc only. Not puf.xdc, not the .tcl.
6. Default Part → search xc7z020clg400-1 → select it → Next → Finish.
7. In the Sources panel, right-click puf_sweep → Set as Top (it shows in bold).
8. Hook up the placement script: Settings (gear, left panel) → Implementation → Place Design → tcl.pre → "…" → pick constraints/ro_placement.tcl → OK.
Part 4 — Behavioral simulation (today)
This repeats the Mac simulation inside Vivado, plus waveforms. Expected result: board=1 … response=e3e7, same as on the Mac.
Setup (once)
1. Add Sources → "Add or create simulation sources" → add sim/tb_puf.v.
2. Sources panel → Simulation Sources → right-click tb_puf → Set as Top.
3. Settings → Simulation → Compilation tab → xsim.compile.xvlog.more_options → type -d SIM. This switches on the fake-chip RO model; without it the counts stay at 0 or X.
4. Same window → Simulation tab → xsim.simulate.runtime → all → OK.
Run
1. Left panel → Run Simulation → Run Behavioral Simulation.
2. Read the Tcl Console at the bottom: 10 lines of board=1 run=N response=e3e7.
3. If it stopped early, type run all in the Tcl Console.
Waveforms
1. Scope panel → expand tb_puf → dut → u_core.
2. Drag into the wave window: state, pair_en, ch, response; then expand g_ro[0] and g_ro[1] and add u_ro/out and u_cnt/count.
3. Click Restart (⏮), then type run all so the new signals are recorded.
4. Zoom in during a race: two RO outputs toggling, two counts climbing at slightly different speeds.
5. Zoom out: state cycling clear → run → settle → done, response updating.
Other fake boards
1. Settings → Simulation → Simulation tab → xsim.simulate.xsim.more_options → -testplusarg board=2.
2. Close and relaunch the simulation.
board
expected response
1
e3e7
2
a797
3
9e5c
Optional: set tb_top as top to see the UART characters decoded. It needs top_basys3.v and uart_tx.v added as sources, and takes about 3 ms of simulated time.
Part 5 — Synthesis and checking the ROs survived
Synthesis turns the Verilog into real FPGA parts. The biggest risk is Vivado optimizing the RO loops away, so check the schematic.
1. Make sure puf_sweep is the top under Design Sources (Part 3 step 7).
2. Left panel → Run Synthesis → OK. A few minutes.
3. When done → Open Synthesized Design.
4. Left panel → Schematic. Expand u_core → g_ro[0] → u_ro.
    ◦ Good: 4 LUTs in a loop — u_and (LUT2) and u_inv1, u_inv2, u_inv3 (LUT1).
    ◦ Bad: the loop is missing or merged into one LUT → stop and send the screenshot and messages.
5. Spot-check a few more, e.g. g_ro[15] and g_ro[31].
6. Messages tab: screenshot anything red (error) or orange (critical warning).
Part 6 — Implementation and the placement check
Implementation decides where everything sits on the chip. ro_placement.tcl locks each RO into one slice, LUTs in the same A/B/C/D order every time.
1. Left panel → Run Implementation → OK.
2. In the Tcl Console (or the place_design log), look for the script's lines:
    ◦ Want: ro_placement.tcl: placed 32 ROs, slice type = SLICEL (or SLICEM — either is fine if it's the same for all).
    ◦ Problem: any ERROR: could not find exactly one cell… (the script didn't match the RO names) or WARNING: RO n … is SLICEM but RO 0 is SLICEL (change X0 or XSTEP in the script).
3. Open Implemented Design → Device view.
    ◦ Want: 32 small, evenly spaced blocks in a grid of 4 columns × 8 rows, each RO filling one slice.
    ◦ Zoom into one RO to see its 4 LUTs together in one slice.
4. Reports:
    ◦ Report Utilization → small, a few percent of the chip.
    ◦ Report Timing Summary → sys_clk paths should pass. Warnings about RO "clocks" are expected.
    ◦ Report DRC → screenshot anything that isn't the loop or unplaced-pin warnings.
Part 7 — Generate the bitstream
A .bit file coming out means the design fully builds for the Zynq-7020. This test version has no pins assigned, so it is not for loading onto a real board — that needs the PYNQ-Z1 top level.
1. Left panel → Generate Bitstream → OK.
2. Output: ro_puf_hw/ro_puf_hw.runs/impl_1/puf_sweep.bit.
3. Expect warnings about unplaced I/O (NSTD-1, UCIO-1) and the combinational loop (LUTLP-1). ro_only.xdc turns these into warnings on purpose so the test build finishes.
4. Save a copy of the .bit and the reports as proof the build works.`

### Entry 2
We got to step 4 but we were unable to fully run it on time. A possible paper to simulate is
[Improved Ring Oscillator PUF: An FPGA-friendly Secure Primitive](https://doi.org/10.1007/s00145-010-9088-4)
It analyzes RO PUFs on FPGAs and it also covers how systematic process variation hurts uniqueness, and how to reduce noise in the responses. Those are the reliability and uniqueness points your simulation checks. The full [text](https://link.springer.com/content/pdf/10.1007/s00145-010-9088-4.pdf
).

## Week 11
### Entry 1
Set up my git repository 
<img width="437" height="277" alt="image" src="https://github.com/user-attachments/assets/66027786-57ac-4ea4-881a-c0713510081d" />

### Entry 2
Made sure my grade was updated from last time. Note to self start adding sources and making sure there are at least two entries a week.
<img width="437" height="277" alt="image" src="https://github.com/user-attachments/assets/bdf8a717-4a51-4f92-88e7-8cba02f0a9a8" />

## Week 11

### Entry 1

**Goal:** Get a working ring-oscillator (RO) PUF onto the Zynq ZC702 board and read oscillator counts back, following Suh & Devadas, "Physical Unclonable Functions for Device Authentication and Secret Key Generation," DAC 2007 ([PDF](https://www.csl.cornell.edu/~suh/papers/dac07.pdf)).

**Background.** An RO PUF uses manufacturing variation: identical ring oscillators run at slightly different speeds on each chip. Count each oscillator's cycles in a fixed time window, compare pairs, and the faster one of each pair gives a bit. Comparing pairs (instead of thresholding one oscillator) helps because heat and voltage changes slow both oscillators together, so their ordering is far more stable than either absolute speed. The paper reports about 46% inter-chip and 0.48% intra-chip variation on Virtex-4 FPGAs. Those are the paper's results, not ours.

**Setup.**
- Board: Zynq-7000 ZC702 (`xc7z020clg484-1`), on a remote server I reach over SSH. I do not have physical access to it.
- Tool: Vivado 2025.2 on that server.
  ```bash
  source /tools/Xilinx/2025.2/Vivado/settings64.sh
  ```
- Work folder: `~/ropuf` with `ro.v`, `ro_puf.v`, `top.v`, `pins.xdc`, `build.tcl`.

**Design (simplified from the paper's Figure 2).**
- 16 ring oscillators, each = 1 NAND (enable) + 4 inverters, built from LUT primitives.
- A 16-to-1 mux picks one oscillator. A stopwatch on the 200 MHz board clock opens a window of about 5 ms. A counter, clocked by the selected oscillator divided by 8, counts cycles. Faster oscillator = bigger count.
- Readout is through a VIO (Virtual Input/Output) debug core, so no ARM software is needed. Bits are compared offline.
- Simplifications: 16 oscillators instead of 1024, and placement was left to Vivado (not locked, see Week 12).

`ro.v`:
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
`DONT_TOUCH` stops Vivado from deleting the loop as "useless logic."

`top.v`:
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

`ro_puf.v` interface: `ctrl[0]` = start, `ctrl[5:1]` = which oscillator, `ctrl[6]` = oscillators on. `status[31]` = done, `status[23:0]` = count. The module holds the 16 `ro` instances, the 16-to-1 mux, the window timer on `clk`, and the divide-by-8 counter on the selected oscillator. Its full source is in `~/ropuf/ro_puf.v` `[confirm: copy this file into the repo and link it here]`. This module has never been verified on hardware.

`pins.xdc` (clock pins checked against the official board file, see Entry 2):
```tcl
set_property -dict {PACKAGE_PIN D18 IOSTANDARD LVDS_25} [get_ports sysclk_p]
set_property -dict {PACKAGE_PIN C19 IOSTANDARD LVDS_25} [get_ports sysclk_n]
create_clock -period 5.000 [get_ports sysclk_p]
set_property SEVERITY {Warning} [get_drc_checks LUTLP-1]
```
The last line downgrades Vivado's "combinational loop" error to a warning. Without it, the build refuses to finish, because ring oscillators are exactly what that check forbids.

**Build.** One batch script makes the VIO core, synthesizes, places, routes and writes the bitstream:
```bash
cd ~/ropuf
mkdir -p ip        # create_ip fails if this folder doesn't exist (my first error)
vivado -mode batch -source build.tcl -log build.log -journal build.jou
```
Key steps in `build.tcl`: `create_ip` (VIO, 1 input probe of 32 bits, 1 output probe of 7 bits) → `synth_design -top top` → `opt_design` → `place_design` → `route_design` → `write_bitstream top.bit` → `write_debug_probes top.ltx`. The `.ltx` file is needed so the Hardware Manager knows the probe names.

**Results (supporting evidence).**

| Check | Result |
|---|---|
| Slice LUTs after synthesis | 303 of 53,200 (0.57%) |
| LUT1 / LUT2 | 70 / 22 (expected: 16×4 = 64 inverters and 16 NANDs, plus control logic) |
| Loops after routing | `LUTLP-2 ... Combinatorial Loop Allowed: 16` in `drc.rpt` |
| Bitstream load | "End of startup status: HIGH" |

```bash
grep -i "LUT1\|LUT2\|Slice LUTs" util_synth.rpt
grep -i "LUTLP" drc.rpt | head -5
```
Interpretation: the `LUTLP-2` count of 16 matches the 16 oscillators (the `grep -c` count of 17 also counts the table header line). So the loops survived synthesis and routing, and the design loaded onto the real board. No oscillator frequency has been measured yet.

**Meeting/notes:** [fill in any in-class or out-of-class meeting notes for this week, or delete this line].

**Next:** Read the counters through the VIO (Entry 2).

### Entry 2

**Goal:** Read oscillator counts from the programmed board through the VIO.

**Procedure.** In `vivado -mode tcl`:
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
The plan was to write `ctrl` (hex `40` = oscillators on, `41` = start oscillator 0, `42`/`43` = oscillator 1, and so on), wait, then read `status` and take the low 24 bits as the count.

**Problem.** Programming succeeds ("End of startup status: HIGH"), but:
```
INFO: [Labtools 27-1434] Device xc7z020 ... is programmed with a design that has no supported soft debug core(s) in it.
WARNING: [Labtools 27-3361] The debug hub core was not detected.
WARNING: [Labtoolstcl 44-169] No matching hw_vios were found.
```
`get_hw_probes` lists `status` and `ctrl` (from the `.ltx` file), but the device does not respond. The build log confirms a debug hub was generated (`Generating Script for core instance : dbg_hub`).

**What I tried, in order.**

| Test | Result |
|---|---|
| Clock pins vs the official board file | Match (see below) |
| All four `BSCAN_SWITCH_USER_MASK` settings (0001, 0010, 0100, 1000) | VIOs found: 0 each time |
| Slower JTAG clock (`PARAMETERS.FREQUENCY 3000000`), reprogram, refresh | Still 0 |
| Explicit debug-hub settings added to `build.tcl` after `opt_design` | Added `[confirm: whether the rebuilt bitstream was tested]` |
| **Minimal design:** only clock + free-running counter + VIO (no oscillators) | **Same failure** |

Clock-pin check against the board file:
```bash
find /tools/Xilinx/2025.2 -ipath "*zc702*" -name part0_pins.xml
grep -i -B2 -A6 "sys_clk" /tools/Xilinx/2025.2/data/xhub/boards/XilinxBoardStore/boards/Xilinx/zc702/1.4/part0_pins.xml
```
Output: `sys_clk_n  LVDS_25  C19` and `sys_clk_p  LVDS_25  D18`, which matches `pins.xdc`.

Scan-chain loop used:
```tcl
foreach m {0001 0010 0100 1000} {
    set_property BSCAN_SWITCH_USER_MASK $m [current_hw_device]
    set_property PROBES.FILE top.ltx [current_hw_device]
    set_property FULL_PROBES.FILE top.ltx [current_hw_device]
    refresh_hw_device [current_hw_device]
    puts "mask $m -> VIOs found: [llength [get_hw_vios]]"
}
```

**Conclusion.** The minimal design fails the same way, so the fault is not in the PUF logic. The cause is not yet found. Untested hypotheses: the debug hub's clock isn't running, or the JTAG/debug link or board setup is at fault (for example boot-mode switches or the FMC VADJ voltage the LVDS clock bank depends on).

**To pick this up:**
1. Ask the server admin to run a known-good Xilinx VIO/ILA example on this exact board. If it fails too, the problem is the board or server setup, not our code.
2. Ask whether the boot-mode switches are set for JTAG and whether another user or session holds the hardware server.
3. Test whether the clock is alive without the debug core (needs someone at the board, since I can't see its LEDs, or a design that reports through the ARM debug port).
4. Once a VIO is detected, run the counter reads and then the repeat-read loop.

**Meeting/notes:** [fill in, e.g. any message to the server admin and their answer].

## Week 12

### Entry 1

**Goal:** Turn the work so far into a presentation that is honest about what works and what doesn't.

**Slide outline (final deck, 6 content slides):**
1. *How a Ring-Oscillator PUF Works*: process variation, racing two identical rings, why comparing pairs is stable (Suh & Devadas, DAC 2007).
2. *Two Implementations*: hardware build on the ZC702 (16 × NAND + 4 inverters, 16-to-1 mux, about 5 ms window on the 200 MHz clock, VIO readout, placement left to Vivado) vs. the placement-locked design (32 × AND + 3 inverters, 16 fixed pairs compared on chip, 10,000 cycles at 100 MHz, locked 4×8 grid), which exists only in simulation so far.
3. *Results*: the hardware evidence (16 loops kept through routing, 0.6% of LUTs, 70/22 LUTs, startup status HIGH) and the Vivado XSim output.
4. *Locking Placement*: why unequal wiring could decide the fingerprint instead of chip variation, and the fix (one ring = 4 LUTs = one slice, same LUT order, pinned by a Tcl script).
5. *Readout Debug: What We Know*: the error, the table of tests, and three planned tests.
6. *Next Steps*: find the fault, build a fallback readout, merge the two designs, then measure.

**Rule for every slide:** separate what was *measured on hardware*, what was *simulated*, and what is *planned*. Stated on the slides: simulated chip differences are modeled (±3% per ring), not measured; the placement script is written but not yet run through implementation; the debug-core cause is a hypothesis, not tested.

**Evidence collected for the slides:**
```bash
cd ~/ropuf
grep -i "LUT1\|LUT2\|Slice LUTs" util_synth.rpt
grep -c "LUTLP" drc.rpt
grep -i "LUTLP" drc.rpt | head -5
```
Simulation results quoted on the slides: the same response, 0xE3E7, on 10 of 10 runs; three emulated chips gave e3e7, a797 and 9e5c. The slides cite the XSim log from the testbench `tb_puf.v` `[confirm: path/commit of the testbench and the placement Tcl script, and link them here]`.

**Meeting/notes:** [fill in].

### Entry 2

**Review checklist I ran against the drafts:**
- Each hardware claim traces to a command output above. ✔
- Anything not run on hardware is labeled as simulated or planned. ✔
- Problems found and fixes needed before presenting:

| Issue | Fix |
|---|---|
| "358.7 µs simulated, matching 16 races × 10 runs" doesn't match a 100 µs window (even 10 runs would be at least 1 ms; 16
