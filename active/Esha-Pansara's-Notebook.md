# Fall 2026 

## Week 1

### Entry 1
* Attended the first class meeting, where Hayden presented the syllabus and explained the goals of our VIP and the different teams available. 
* Expressed interest in joining the Device Security team. 
* Researched members from previous semesters to learn about the progress they have made till now. Identified the following members: 
  * Piper, Favour, Estelle, Galadriel, Carter

### Entry 2
* Found out that previous members were woking on the following topics:
  * Favour, Soyound: Physical Unclonable Functions(PUFs)
  * Galadriel: Disk Encryption
  * Estelle, Carter, Piper, Aly Aadil: Side channel attacks
  * Bermet: Fault Injection
* To decide which topic I would like to work on, I researched to all of these topics since I am new to all of them. I included the brief definitions below for my own reference and then explored each topic in more depth using the provided links. 
* PUFs: A mechanism that uses variations of a device to output unique identifier to a given input, which makes the device difficult to replicate. Reference: [Link](https://www.synopsys.com/glossary/what-is-a-physical-unclonable-function.html)
* Disk Encryption: A technology that converts personal information into unreadable code, that can only be accessed by password. Reference: [Link](https://www.miradore.com/blog/hard-drive-encryption-full-disk-encryption/)
* Side Channel Attacks: A security exploit that uses information leaked by a system, such as timing, to extract sensitive information or secrets. Reference:[Link](https://en.wikipedia.org/wiki/Side-channel_attack)
* Fault injection: Intentionally adding faults to see how systems behave when stressed. Fuzzing is a type of fault injection. Reference: [Link](https://en.wikipedia.org/wiki/Fault_injection)
* I will review the previous members' notebooks and final presentation to better understand the different projects before deciding which Device Security sub team I would like to join.

## Week 2

### Entry 1
* During class, I expressed that I was not sure which subteam to join, but after further research, I have decided to move forward with side-channel attacks.
* Began reading through Estelle's notebook to see where she left off last semester: 
  * The team explored 2 types of side-channel attacks: timing attacks and power analysis attacks, including using Correlation Power analysis (CPA) with AES-128.
  * The timing attack involved a password checker that leaked information through differences in execution time. Team found out that measurements on general purpose computer were too noisy to recover the password but eventually achieved black box recovery using timing information. 
* I also reviewed Carter's notebook:
  * He worked on timing attack and AES-128 using simulated power traces. 
  * Worked on black-box password recovery using timing information. 
  * The team decided to move from simulated attacks to hardware experiments using ChipWhisper.
* Next Steps: 
  * Review the side channel repository: https://github.com/fbv81bp/Side_channels
  * Understand how existing timing-attack simulation works. 
  * Begin learning Rust so I can understand and eventually work with the existing code.

### Entry 2
* Reviewed Piper's notebook to understand her progress:
  * Learned that she developed a vulnerable password checker and attack script using timing differences. 
  * To make the attacks more reliable, she tested different sample sizes and CPU work iteration. 
* Reviewed Aly's notebook to understand his work:
  * Developed a password timing attack and worked on AES-128
  * Mentioned about statistical filtering and cycle accurate timing measurement to reduce noise. 
* Repository that I need to review: https://github.com/cps-vip/side-channel-attacks
* I plan to explore Rust because I am not familiar with the language. I will work through the team's existing simulations to understand timing attacks and CPA. 
* I explored this Linux tutorial: https://ryanstutorials.net/linuxtutorial/ to refresh my knowledge about basic Linux commands like pwd, echo, cat, rmdir, ls, etc. 
![Linux Tutorial](https://github.com/user-attachments/assets/6fd7a922-ccbb-4cf7-a2b9-fd2d43beb459)
* Found resources for learning Rust next week: https://rust-cli.github.io/book/index.html, https://www.w3schools.com/rust/

## Week 3

### Entry 1
* Started learning Rust from https://rust-lang.org/learn/
* Completed Chapters 1-3 covering: 
  * Rust setup, Cargo, variables, data types, functions, control flow, and basic I/O
  * Built and ran the Guessing Game using Cargo 
  * Leaned basic Rust concepts: let, mut, String, match, loops, and libraries
![Rust](https://github.com/user-attachments/assets/6889f856-854b-4c0a-b85e-54fd274c9404)
![Rust](https://github.com/user-attachments/assets/2285fb83-e338-4a42-b192-c44e1ec83e7b)
* My team met in class for the team Kickoff presentation. We decided to split into subteams based on different topics. Christopher, Aly Aadil and I decided to work on Side-channel attacks and agreed to meet on Mondays at 2PM to share updates and discuss our progress.
* Worked on my slide for the side channel attack team goals. I did not include the hardware attack goal yet because we did not want to overcommit at this stage and wanted to focus on our initial software-based attack goals first.  
![My slide](https://github.com/user-attachments/assets/fca7d92d-c38e-4687-848f-cac81e717c7a)
* Completed the notebook self-evaluation and submitted it on Canvas. 


### Entry 2
* Reviewed the existing timing attack implementations in the team repo: https://github.com/cps-vip/side-channel-attacks to have a deeper understanding of the team's previous work. 
* Started with the Rust implementations and will conitnue reviewing the reminaing timing attack and Python files over the weekend. 
#### 1. Rust Timing attack:`timing_attack_rust/src/main.rs`
* The implementation uses a vulnerable password checker that compares the password one byte at a time. 
* A 9 ms artificial delay is added after every correctly matched character. If it sees an incorrect character, it returns false.
* Attack tests each possible character and measures execution time. 
* The character with longest time is selected and added to the known password and this repeats until the password is recovered. 
* Uses sleep() function to observer the timing side channel but does not represent a real attack. 

#### 2. Refined Rust Password Checker: `timing_attack_refined_rust/password_checker.rs`
* This implementation replaces the artificial sleep() function with CPU based work using do_per_char_work().
* It uses black_box() and #[inline(never)] to reduce compiler optimizations which affects the timing. 
* It still uses early-exit comparision so the timing side channel remains. 
* The program reads password attempts from stdin, allowing an external attacker to interact with the checker. 
* So now: Instead of sleep() it does CPU work and conitnues the comparison.

#### 3. Volatile Timing Attack: `timing_attack_volatile/src/main.rs`
* It uses read_volatile() and write_volatile() to prevent the compiler from removing the CPU work. 
* Also, it uses multiple timing samples instead of relying on one measurement.
* Removes the highest and lowest 20% of measurement and averages the rest of the measurements, also known as _trimmed mean_. 
* Trimmed mean is used in side-channel analysis in order to isolate the leakages from the target execution operation (e.g., the AES encryption interval) ([Source](https://dl.acm.org/doi/full/10.1145/3569577)).
* Compares candidate timings and chooses the character with the longest time. 
* Eventually, it calculates the gap between the best and the 2nd best candidates to evaluate the strength of the result. 


## Week 4

### Entry 1
* Goal: Reproduce the existing timing attack baseline and verify that the vulnerable password checker leaks information through response time. 
* I went through [Bash Pipeline documentation](https://www.gnu.org/savannah-checkouts/gnu/bash/manual/bash.html) to understand the bash commands used in the timing attacks. 
* I cloned the https://github.com/cps-vip/side-channel-attacks repository and worked in the `timing_attack_rust2` directory. 
* First, I inspected `src/main.rs` and identified the `vulnerable_check_password()` function. 

![Screenshot](https://github.com/user-attachments/assets/ffaac0cc-855a-4eb8-9a8d-f066fe889dd5)
* The function compares the password byte-by-byte and returns immediately when a character does not match. 
* For every correctly matched character, the program adds a 9ms artificial delay using `thread::sleep()`. So, this program creates a timing difference based on how many characters of a guess match the beginning of the secret. 
* I built and ran the Rust program locally and verified that an incorrect guess returns NO and the test password "Pa55word123" returns OK. 
* I then tested several guesses with different correct prefixes to see the timing difference: 
![alt](https://github.com/user-attachments/assets/334ccfb1-0f69-41ac-bed2-d1d3b62bc5f9)
* Observed that guesses with more correctly matched characters take longer to process because of the 9ms delay addition, which confirms the expected timing side-channel behavior. 
* I then ran the Python timing attack harness to automate the process of testing characters based on their response times. The attack recover the test password: "Pa55word123" sucessfully, which shows us that the timing difference can be exploited to recover the secret. 

![alt](https://github.com/user-attachments/assets/01398c21-12a4-40f1-bcaa-7ec392a00419)

### Entry 2
Goal: To observe how reducing the timing delay would affect the timing side-channel attack.
* In `src/main.rs`, I changed the artificial delay from 9ms to 1 ms while keeping the rest of the password checking logic unchanged. 
![alt](https://github.com/user-attachments/assets/837d0571-f64f-41fe-8ce3-0037db29e74f)
* I also rebuilt the Rust program with `cargo build --release` and repeated the timing tests using guesses with different correct prefixes. 
* Then, I ran the same Python timing attack harness using the 1ms version. 

![alt](https://github.com/user-attachments/assets/4f884a4a-cb51-4986-acd7-8d2e4006f687)
* Observation: Reducing the artificial delay made the timing signal smaller, but th attack was still able to recover the password because the checker still exits early when a character does not match. 
* Median runtime increased from 1.27 ms for the first recovered character to 14.08 ms after recovering the full password. This shows that a smaller timing signal still existed and was enough for the attack to recover the password.
* Therefore, reducing the delay does not eliminate the vulnerability in the program.

#### **Task Progress**
* Task 1: Build on the previous team's implementation, inspect its compiled behavior, and establish a working baseline for timing measurements.
* **Completed✅**

* Task 2: Collect repeated response-time measurements to recover the password. Measure attack success as artificial timing amplification is reduced and removed. 
* **In Progress**
   * Reduced the artificial timing delay from 9ms to 1 ms and successfully recovered the password. 
   * Next goal: Test the attack using natural timing without artificial delay.

## Week 5

### Entry 1
#### Natural Timing Experiment
* This week I continued testing the timing attack by removing the artificial timing amplification from the Rust password checker. I copied `timing_attack_refined_rust/password_checker.rs` into my own `timing_attack_natural_rust/` directory. 
* The refined version used a `do_per_char_work()` function that performed 500 iterations of CPU work after every correctly matched character. This was an artificial way of making the timing difference easier to observe. 
* I removed the `do_per_char_work()` function call and the function itself so that the checker only performs byte-by-byte comparison and exits early when it finds a wrong character.
* Using the macOS `time` command, I collected repeated measurements. References for the command: 
  * https://unix.stackexchange.com/questions/377979/how-to-make-a-for-loop-in-command-line
  * https://stackoverflow.com/questions/67082265/why-is-for-i-in-1-10-different-from-for-i-1-i-10-i 
![alt](https://github.com/user-attachments/assets/49b6023c-3cc6-4946-bf8f-5740944bb5d4)
![alt](https://github.com/user-attachments/assets/eb959f06-b600-4da7-ada8-e5abcc84c932)

* The results showed overlap between the two groups. When there were 0 correct characters, the range was 4-14 ms in the repeated tests, while when there was 1 correct character, the range was roughly 4-10 ms. So, millisecond level timing is too noisy to clearly distinguish the small timing difference from 1 correct character.
* The next step is to find a higher fidelity timing method for Mac that can measure the smaller differences more precisely. 

### Entry 2
* I investigated higher fidelity timing methods today.
* Hayden suggested checking the number of CPU clock cycles to get more accurate timing information. Since I am using an Apple M1 mac, I searched for ways to access CPU cycle counters. 
* Also, in the sub team meeting we decided to do an implementation for Macs.
* I used this [article](https://lemire.me/blog/2021/03/24/counting-cycles-and-instructions-on-the-apple-m1-processor/) to understand hardware performance counters on Apple Silicon. 
* I also investigated `mperf`, which is a command-line tool for accessing hardware performance counters on macOS. I downloaded and compiled it on my mac and found that the tool supports measurements including CPU cycles, instructions, branches and branch misses. 
  * Resources: 
       * https://lambdafoo.com/posts/2026-03-25-mperf-hardware-counters-macos.html
       * https://github.com/lemire/Code-used-on-Daniel-Lemire-s-blog/tree/master/2021/03/24

* I verified that `mperf` could access CPU cycle measurements on my laptop and measured my natural password checker. The screenshots below show a comparison between guesses with 0 and 1 correct characters, as well as repeated measurements to see the variation between runs. 
![alt](https://github.com/user-attachments/assets/70742373-4d5c-4bdf-aaf1-627eb2f3c486)
![alt](https://github.com/user-attachments/assets/02d69099-179e-49d2-91cd-6b7407973b7e)
* The CPU cycle measurements still had a significant variations between runs. 
* I also investigated Apple's `xctrace` and installed Xcode. I was able to confirm that `xctrace` was working and had the following templates: CPU counters, CPU Profiler and Processor trace. 
* I found that the CPU Counters template on `xctrace` focuses on CPU bottlenecks and does not show raw cycle counts like `mperf` does. 
* Next step: Find a way to measure the password checker itself.

## Week 6

### Entry 1
* I continued investigating why the CPU cycle measurements from `mperf` varied between runs.
* After collecting 100 measurements for 0 correct characters and 100 measurements for 1 correct character, I saw that there was a significant variation between runs, including some high outliers. 
![alt](https://github.com/user-attachments/assets/e72af24c-00b0-42b5-85d0-d108b7ca8f03)
* I noticed that the measurements were not always consistent even when I used the same password guess. 
* This suggested that factors outside the password checker itself could be affecting the measurements.
* I decided to investigate whether the CPU cores and system activity could be contributing to variation. 
* Since it was fall break, I could not do much work.

### Entry 2

* Since I am using an Apple M1, I first checked how the CPU cores are optimized, I found that M1 has 2 types of CPU cores: 4 performance (P) cores and 4 efficiency (E) cores. Reference: https://developer.apple.com/news/?id=vk3m204o
* I researched whether `mperf` has an option to run the password checker on only one type of core. 
* I reviewed this mperf github repo: https://github.com/tmcgilchrist/mperf and found that it shows no options to select P-core or E-core.
![alt](https://github.com/user-attachments/assets/ebed94a6-da89-48c4-b02b-357e4dd815ce)
* I also looked into macOS `taskpolicy` to see if it could force the password checker to use only P-cores or only E-cores, but I could not find an option for this. 
* I used `powermetrics` to observe CPU activity and was able to confirm that both the P-core and E-core clusters were active while the system was running.
![alt](https://github.com/user-attachments/assets/05f2f02d-60cc-4ddc-8f9a-92299f8d8713)
* The system was also running other processes in the background, which could contribute to variations in the measurements.
* Based on this, I could not find a straightforward way to force the password checker to run on only P-cores or only E-cores using the standard macOS tools I tested. 

## Week 7

### Entry 1
* I continued investigating variation in CPU-cycle measurements from the natural-timing Rust password checker. 
* Collected 100 measurements using `mperf` and calculated the mean, median, standard deviation and number of outliers for each group. 
* I used the IQR method to identify outliers. Each group had 2 flagged outliers. I created a box plot to compare the distributions and visualize the outliers (Reference for IQR method: https://www.itl.nist.gov/div898/handbook/eda/section3/boxplot.htm)
* The median was approximately 6.02 million cycles for 0 correct characters and 6.30 million cycles for 1 correct character.
![alt](https://github.com/user-attachments/assets/79f67a24-6c15-4ab7-8f4d-e2a6cbe4d42c)
* After removing the outliers, I found that it had little effect on the medians as the difference remained approximately 278,000 cycles. 
* These results suggest that the guess with one correct character took more CPU cycles at the median, although the 2 distributions still overlapped. 
* I successfully connected to the VIP Linux Server, and checked whether Rust, Cargo and `perf` were available. 
* I could not begin testing because Rust and Cargo were not installed and my account did not have `sudo` permissions to install system packages.
![alt](https://github.com/user-attachments/assets/1ab597b4-e2f0-4800-abf1-dca61eb7ae1a)
* I tried using Linux `perf` to measure CPU cycles, but the measurements were unsupported because access to performance counters was restricted by the server. 
![alt](https://github.com/user-attachments/assets/f68bd390-5b9c-47f1-887d-75929cc8fcb0)
* My next step is to ask Hayden whether I can install Rust in my home directory and whether CPU performance-counter access can be enabled on the server. I will then repeat the measurements to see whether the timing difference is consistent. 

### Entry 2
* I collected 1100 measurements using the natural Rust password checker with 100 trials for each group(0 to 10 correct characters). 
* I checked that each group had 100 measurements and that there were no invalid cycle values.  
* Plotted the median CPU cycles and created a box plot to visualize the timing distributions: 
![alt](https://github.com/user-attachments/assets/9040133a-dbe7-4d1b-a3a4-304e51613777)
![alt](https://github.com/user-attachments/assets/a1b68101-22e3-4021-9761-fe2a7297a8c0)
* The timing did not consistently increase as the number of characters matched. Some of the groups took 6 million cycles while others took 13-14 million cycles.
* There is a lot of variations in the measurements, so I need to search why the timing is inconsistent.

## Week 8

### Entry 1
* I continued testing the natural timing Rust password checker on the VIP linux server using `perf` to measure CPU cycles. 
* I checked that Rust, Cargo and `perf` were available on the server anc compiled the natural Rust password checker using `rustc -0`.
* Learnt about Intel CPUs having P-cores and E-cores. In linux perf, cpu_core refers to P-core performance unit and cpu_atom refers to E-core performance unit. Reference: https://stackoverflow.com/questions/79502765/cpu-core-vs-cpu-atom-in-perf
* I collected 100 measurement attempts for each group with 0,1,2 and 3 correct initial characters. Some measurements returned <not counted>, meaning `perf` did not record a usable cycle count. 
* Some successful measurements also showed that the performance counter was active for only part of the measurement. 
* The output also included a warning suggesting that the NMI watchdog might affect performance counter availablity. 
![alt](https://github.com/user-attachments/assets/b1b4fa67-8088-46ca-9e90-2b127f944a54)
* Initial experiment gave the following valid readings:
  | Correct characters | Attempts | Valid readings | Failed readings |
  | --- | --- | --- | --- |
  | 0 | 100 | 89 | 11 |
  | 1 | 100 | 93 | 7 |
  | 2 | 100 | 96 | 4 |
  | 3 | 100 | 98 | 2 |
* I calculated the average and median CPU cycles for each group to compare the timing results but the measurements did not show a consistent increase in cycles as more initial characters matched. 
* I then used the IQR method to identify and remove outliers and recalculated the averages and medians but that also did not reveal any timing pattern.
* I repeated the measurements to check the valid-reading counts, but some attempts still did not produce usable readings.
* Therefore, the results did not show a clear and consistent increase in CPU cycles as more characters matched. Because of the missing counter readings, partial event runs and possible measurement overheads it is difficult to conclude whether a small timing difference exists. 

### Entry 2
* I created and pushed the natural Rust password checker, without the artificial per-character work to my GitHub branch natural-timing-checkerin the [Side Channel Attacks repository](https://github.com/cps-vip/side-channel-attacks.git).
* I edited the [Midterm Presentation](https://docs.google.com/presentation/d/1QMVp0N6lDnHo5wuVa8L6xdoi7EvzJMOn/edit?slide=id.h130dfbe24314794c_0_81#slide=id.h130dfbe24314794c_0_81), also added a slide for Task 1 explaining the original checker, the changes I made, and why I preserved the early-exit behavior. 
* I ran Linux timing experiments and analyzed the measurements, including averages, medians and outlier, to check whether outliers were affecting the results. 
* I shared the measurement issues I encountered with the subteam during our call so they could be included into the challenges slide. 
* I had limited time to continue experimenting because of midterms, so I was not able to make as much progress on the experiments I had planned. 
* My next step is to ask Hayden about the Linux `perf` counter issues, including the <not counted> readings, partial event measurements, and the NMI watcgdog warning, to understand how to get more reliable CPU cycle measurements.

## Week 9

### Entry 1
* We decided to use Aly Aadil's Windows implmentation as the basis for the Linux implementation. 
* I worked on the timing attack by setting up the Linux ML implementattion on the VIP server. Created my `linux-repoduction` branch based on Christopher's `linux-ml` branch. 
* I first built the native Linux library and ran the automated tests. All 21 tests passed with one test skipped. 
* I researched Linux CPU affinity and learnt that restricting a process to a particular CPU may help in reducing timing variation which is caused by moving between CPUs. I used `os.sched_getaffinity(0)` to identify an allowed CPU and ran the diagnostic experiments on CPU 0. Reference: https://man7.org/linux/man-pages/man1/taskset.1.html
* I ran two timing diagnostic experiements with CPU 0, with 100 rounds and a batch size of 1000 runs for each run. 
* I tested 2 types of password checkers: early-exit checker and fixed-work control. The early-exit checker stops comparing characters as soon as it finds a mismatch, while the fixed-work control is designed to perform the same amount of comparision work regardless of where the mismatch occurs. 
* The purpose of comparing these 2 implementations was to check whether the number of matching initial characters affected the measured execution time and if the fixed-work control showed a different timing pattern.
* These results showed that the median timing generally increased as more initial characters matched the secret from the early-exit checker. 
* The fixed-work control showed relatively stable timing accross the different matching prefix lengths, unlike the early-exit checker. 
* I visualized the timing results in the following graph: ![alt](https://github.com/user-attachments/assets/e76a67bd-384d-41ce-bcb6-6bc54418b33a)
* Both runs completed succesfully, passed the functional checks, and saved the reports and measurements for further analysis. 

### Entry 2
* I moved on to repoducing the ML experiment using the Linux implementation. 
* I collected a dataset containing 18 passwords accross 36 data shards. The passwords were split into 12 for training, 3 for validation and 3 for testing.
* I researched why datasets are divided into training, validation and test sets. The training set is used to train the model, the validation set helps compare model settings and the test set is used to evaluate performance on data that was not used for training. Reference:  https://en.wikipedia.org/wiki/Training,_validation,_and_test_data_sets, https://scikit-learn.org/stable/modules/cross_validation.html
* I trained the ML model for 10 epochs and compared the validation results for different settings. The best reported validation rank accuracy was 93.3%. 
* After training, I evaluated the model using the held-out passwords and compared the performance with the median-based method to see how well each method recovered the passwords using timing measurements. Both methods used the same evaluation setup so their results could be compared fairly. 
* For the early exit checker, both the ML model and the median method recovered 2 out of the 3 test passwords. 
* For fixed work control, niether method recovered any of the 3 test passwords.
![alt](https://github.com/user-attachments/assets/50b442b3-1d0a-4761-8f2c-4a80337362e8)
* I compared my results with Christopher's previous Linux experiment. His ML model recovered 3 out of 3 passwords while his median method recovered 2 out of 3. Both experiments obtained 0 out of 3 for both methods on the fixed-work control. 
* I created a graph to compare the recovery results from the ML and median methods and saved the experiment report and notes. 
* Since the evaluation used only 3 test passwords, the results are initial and more testing is needed to see how consistenly the methods perform. 

### Entry 3
* I decided to run an additional experiment because the originalk evaluation used only 3 passwords which was too small to conclude anything substantial. 
* I collected a larger dataset containing 36 passwords accross 108 data shards, with 24 passwords for training, 6 for validation and 6 for testing. I used 3 measurement sessions and kept the batch size at 1000. 
* I trained the new ML model for 10 epochs. Best reported validation rank accuracy was 98.9%. 
* I evaluated the new model ad compared it with the median based method using the 6 held out test passwords. 
* For the early-exit checker, the ML model recovered 5 out of 6 passwords while the median method recovered 3 out of 6. 
* For the fixed work control, niether method recovered any of the 6 test passwords. 
* The graph comparing the original experiment with the larger experiment. 
![alt](https://github.com/user-attachments/assets/195a2df4-1671-4a16-ad43-58117e72d3e8)
* The results are still initial because the 2 experiments used different test sets and the larger experiment used only 6 test passwords. The higher ML recovery rate does not prove that the model improved. So, more testing is needed.

## Week 10

### Entry 1
* I started reviewing `native_attack.py` for V1 to understand how Python communicates with the C implementation and how the timing attack works. 
Reference: `timing_attack_with_ML/pswd-checker-v1/native_attack.py`
* The Measurement class stores 3 timing measurements:
  * `wall_ns`: real time taken 
  * `tsc_ticks`: readings from the CPU's hardware timer 
  * `thread_cycles`: CPU cycles attributed to the thread 
* NativeLab connects python to the compiled C DLL where `measure()` collects timing measurements, `check()` checks whether a password guess is correct. 
* `recover()` tries different characters at each password position, measures their timings, calculates the median and selects the character with the highest median timing. It repeats this until it builds a complete password guess. 
* `main()` runs password recovery, verifies final guess and saves result
* Python controls the experiment, while C performs the password checks and timing measurements. 
* The timing measurements help identify which guessed characters are more likely to be correct. 
* This file does not directly use the ML model. Instead, it uses median timing to rank guesses. 
* **Conclusion:** `native_attack.py` controls timing attack by connecting python to compiled C program, sending password guesses and collecting timing measurements. It uses median timing to rank possible characters and gradually recover the password. 

**`native_windows.c`**

Reference: `timing_attack_with_ML/pswd-checker-v1/native_windows.c`
* The `vulnerable()` function stops checking as soon as it finds an incorrect charcater. 
* The `fixed_work()` function checks every character before deciding whether the password is correct. 
![alt](https://github.com/user-attachments/assets/85db45ab-ee59-4eb7-9305-e7c78baa38c9)
* Amplification adds extra work after each matching character so that small timing differences are easier to measure. 
* The program uses 3 timing measurements: 
   * `wall_ns`: Real time taken by the operation
   * `tsc_ticks`: CPU hardware timer readings
   * `thread_cycles`: CPU cycles attributed to the thread
* Researched what tsc_ticks is using [Wikipedia Time stamp counter article](https://en.wikipedia.org/wiki/Time_Stamp_Counter), [Microsoft documentation for _rdtscp](https://learn.microsoft.com/en-us/cpp/intrinsics/rdtscp?view=msvc-170). The Time stamp counter is a hardware counter that can be used to measure time intervals.  
* Thread affinity keeps the program on a selected CPU core to reduce measurement noise. 
* `lab_measure()` runs multiple password checks in a batch and records the timing results. 
* `empty_check()` provides a baseline to understand the time spent on function calls and measurement overhead. 
* The main vulnerability is the early return inside `vulnerable()`. The fixed work version checks all characters instead of stopping at the first mismatch, reducing timing leak. 
* However, the fixed work version still reveals information about password length. 

### Entry 2
* I reviewed Christopher's high level explanation to understand how the timing attack and ML experiment work. 

**1. What ML model does it use?**
* It builds and trains its own ML models rather than using an existing pre-trained model. 
* It uses a linear ranking model to score and rank possible password characters based on timing features. 
* It also uses a logistic prefix detector to identify whether the current password prefix is likely to be correct or incorrect. 

**2. What training data does it use?** 
* It generates its own synthetic passwords for training and testing. 
* It runs repeated password-checking experiments to collect timing measurements for different candidate characters. 
* The measurements are converted into features and labeled based on which candidate is correct. 
* The dataset is separated into training, validation and test sets.

**3. How does ML help and what is the methodology?**
* V1 uses median timing to rank possible password characters. V2 uses multiple timing features such as median timing, variation and consistency instead of relying on only 1 measurement. 
* The model learns weights from the training data and uses them to score and rank candidates during password recovery. 
* V2 has 2 main phases: training the ML model and recovering passwords. 
* During training, the model generates synthetic passwords, collects timing measurements and labels the correct candidates. The model learns patterns from these measurements. 
* During password recovery, the program tries different characters, measures their timings and uses either the trained ML model or median timing to select the next character. It selects the highest-ranked candidate and repeats the process to build the password.
* V2 also tests the attack against a fixed word checker to compare results and understand whether the timing difference comes from early-exit behavior of vulnerable checker. 
* The goal of V2 is to decide whether using multiple timing patterns through ML can improve password recovery compared to simply using median timing. 
* Basically, V2 build upon V1 by adding ML to analyze timing measurements and rank password guesses. It first trains the model using synthetic passwords and then tests whether the learned timing patterns can help recover password it has not seen before. 

![alt](https://github.com/user-attachments/assets/cec40bc2-d11d-4a8c-adbf-64c8652649ff)

## Week 11 

### Entry 1
* Started building Linux implementation of the timing attack. 
**Linux Password Checker: **
* I implemented 2 versions of the password checker in C: 
   * Vulnerable early-exit checker: stops comparing characters as soon as it finds a mismatch.
   * Fixed work checker: compares every character before deciding whether the password is correct. 
* The purpose was to compare how different checking methods affect execution time and whether early-exit behavior creates a timing vulnerability.
* I used the existing Linux timing attack project structure as a reference when developing the checker functions and organizing the experiments. 

**Raw timing**
* I implemented raw timing measurements using `clock_gettime(CLOCK_MONOTONIC)`
* Looked into the Linux `clock_gettime()` [documentation](https://man7.org/linux/man-pages/man3/clock_gettime.3.html) to understand how to measure elapsed time. CLOCK_MONOTONIC provides a clock that moves forward constantly, making it useful for measuring elapsed time between 2 points in a program. 
* Created a function to record the starting and ending timestamps around batches of password checks and calculate the elapsed time in nanoseconds. 
* Ran 100,000 checks per measurement and tested 4 guesses against the secret a7b2: x7b2, a7c2, a7b3, and a7b2. 
* Repeated each experiment 11 times and calculated the median instead of relying on one measurement. This helps to reduce measurement noise from unusually high or low readings.
* This approach measures the total elapsed time, but it can also be affected by OS scheduling and other background activity.  
![alt](https://github.com/user-attachments/assets/c44ab46e-7db8-46e7-9e48-9892ac22aa44)

**CPU counter (RDTSCP)**
* Implemented another measurement approach using RDTSCP, which records the CPU's hardware timestamp counter. 
* Used `lscpu` to inspect the Intel Core i7-14700 CPU and verify support for RDTSC and RDTSCP
* Researched how the timestamp counter works using the Intel Software manuals and Microsoft RDTSCP documentation: https://learn.microsoft.com/en-us/cpp/intrinsics/rdtscp?view=msvc-170. 
* I created a TSCReading structure consisting of: 
  * ticks: timestamp counter reading
  * aux: auxiliary identifier returned by RDTSCP that helps identify the logical CPU associated with the reading. 
* Implemented read_tsc_ordered() using: 
  *LFENCE helps ensure instructions are properly ordered around the timestamp measurements. 
  * RDTSCP reads timestamp counter and returns auxiliary identifier. 
  * High and low parts of counter are combined into a 64 bit value. 
* Created measure_tsc_vulnerable() and measure_tsc_fixed() to measure both password checkers using same method. 
* Each function records the starting timestamp, performs 100,000 password checks and records the ending timestamp. If the starting and ending aux values differ, the measurement is discarded and repeated to avoid including a CPU migration. 
* Unlike `clock_gettime()`, which measures elapsed time in nanoseconds, RDTSCP measures timestamp counter increments. These ticks shouldn't automatically be thought of as actual CPU core cycles. 
* Compared the results from both methods to understand whether different timing approaches showed similar patterns. 
![alt](https://github.com/user-attachments/assets/b78bbac7-d38f-49e8-b8d0-9f99001d9cc5)

**Perf**
* Started using Linux `perf stat` to collect additional CPU performance information. 
* Researched Linux Perf to understand how hardware performance counters can provide information about the processor activity during program execution. References: [perf stat manual](https://man7.org/linux/man-pages/man1/perf-stat.1.html), [task set manual](https://man7.org/linux/man-pages/man1/taskset.1.html) 
* Used `taskset -c 0` to pin the measurement to CPU 0. CPU affinity helps reduce variation caused by the process moving between different logical CPUs. 
* Used `perf stat -r 11` to repeat measurements 11 times. 
* Collected the following performance metrics: 
  * CPU cycles: estimated processor cycles used during execution
  * Instructions: number of instructions executed
  * Branches: number of branch instructions executed
  * Branch misses: number of incorrectly predicted branches. 
  * Elapsed time: total execution time. 
* Compared vulnerable and fixed work checkers using the same 4 password guesses. 
* The vulnerable checker generally showed increasing CPU cycles, instructions and branches as more initial characters matched the secret, since it performed more comparisons before finding a mismatch. 
* The fixed work checker showed relatively consistent instruction and branch counts because it compared every character regardless of where the mismatch occurred. 
![alt](https://github.com/user-attachments/assets/2fda99a1-be96-432b-a57b-877b167ba2ce)

### Entry 2
* Reviewed Christopher’s `linux-perf-baseline` branch on GitHub
* His implementation uses Linux’s `perf_event_open()` system call to access hardware performance counters directly from C. Reference: [perf_event_open manual](https://man7.org/linux/man-pages/man2/perf_event_open.2.html)
* My previous `perf stat` approach measured performance externally while the program executed. Christopher’s approach measured CPU cycles around the password checking loop. 
* I wanted to try this approach to isolate the password checking measurements and reduce overhead from other parts of the program. 
* Compiled checker.c and perf_cycles.c into a shared library called `libchecker.so` using: 
gcc -O2 -fPIC -shared checker.c perf_cycles.c -o libchecker.so

* I used Python’s `ctypes` library to load the C library and call its functions. Reference: https://docs.python.org/3/library/ctypes.html
* Tested whether python could load `libchecker.so`, which worked
* Next, tested `open_cycle_counter()` which uses Linux `perf_event_open()` syscall to request access to CPU hardware performance counters. 
* Tested the `measure_batch()` function, which selects a password checker, enables performance counter, executes a batch of password checks, disables counter and reads measurements.  
* Initially, measurements returned 0 CPU cycles and 0 running time due to the performance counter not being scheduled to run during the measurements. 
* So, I used `taskset -c 0` to pin the process to CPU 0, after that, the counter successfully recorded the CPU cycles. 
* Tested both checkers using 100,000 password checks with the guess x7b2 and secret a7b2
* The direct CPU cycle measurement results are: 
![alt](https://github.com/user-attachments/assets/2e6e5ff5-4d32-4ba6-96ff-f0556b5ff64b)
![alt](https://github.com/user-attachments/assets/adf5e92a-08ef-4fda-bb6f-cdf2052061d2)
* The enabled time matched the running time, which means the performance counter was active throughout the measurement interval. 
* The fixed work checker recorded more CPU cycles in this test. However, these were individual measurements, so I cannot conclude that it is generally slower. I need to run repeated Perf experiments and compare for different matching-prefix lengths.

## Week 12

### Entry 1
* Researched the Linux server’s CPU architecture before running the Perf experiments. 
* Used `lscpu -e=CPU, CORE, SOCKET, ONLINE` to display logical CPU IDs and their corresponding physical core IDs. It shows which logical CPUs share the same physical core. Reference: https://man7.org/linux/man-pages/man1/lscpu.1.html

![alt](https://github.com/user-attachments/assets/70d1697f-84fc-462f-90f9-9496a2194b1d)
* Ran `lscpu -p=CPU, CORE, MAXMHZ` to display CPU IDs, physical core IDs, and maximum frequencies. It helped in distinguishing between P cores and E cores. 

![alt](https://github.com/user-attachments/assets/72672494-0960-4438-ba91-a54f2e4c74e4)
* Observed that CPUs 0-15 had maximum frequencies around 5300-5400 MHz, while CPUs 16-27 had maximum frequencies of 4200 MHz. Based on this and CPU topology, I concluded CPUs 0-15 as P-cores and 16-27 as E-cores.
* Next, I used `taskset` to pin the password checker to logical CPU 0. CPU pinning restricts a process to a specific logical CPU instead of allowing it to move between CPUs. This helps reduce measurement variations caused by CPU migration. 
* I observed that Perf reported cpu_core counters while cpu_atom counters were not counted, which is consistent with the process running on a P-core.
* After pinning the process to CPU 0, I ran repeated Perf experiments on both the vulnerable and fixed-work password checkers. 
* Used `perf-stat` with `-r 11` to repeat each measurement 11 times and collect average performance counter values. 
* I collected 4 metrics: CPU cycles, instructions, branches and branch misses
* I tested both checkers using 4 guesses against the secret password a7b2:
     * x7b2
     * a7c2
     * a7b3
     * a7b2
* I repeated the entire experiment twice to check whether the results were consistent. 

**Results:**

_**Vulnerable Checker:**_
* CPU cycles increased as more characters in the guess matched the secret password. 
* Instructions also increased from approximately 4.83 million with 0 matching characters to 9.35 million with all 4 characters matching. 
* This is because the vulnerable checker exits at the first mismatching character. So it performs more comparisons when the matching prefix is longer. 

_**Fixed-work checker:**_
* CPU cycles remained relatively consistent across all 4 guesses, staying around 2.58-2.63 million. 
* Instructions also remained nearly constant at approximately 10.44 million. 
* This suggests that the fixed-work checker performs a consistent amount of comparison work regardless of the matching prefix length. 
* Both runs showed similar patterns, making the results more repeatable and consistent. 

### Entry 2
* After collecting the results from both experimental runs, I created graphs to visualize the performance counter measurements. 
* Used python and Matplotlib to create a script that generates graphs for CPU cycles and instructions. 

**Run 1**

* CPU cycles: Showed that the vulnerable checker required more CPU cycles as the number of matching characters increased, while the fixed-word checker remained relatively consistent.

![alt](https://github.com/user-attachments/assets/184b177b-857e-4464-876e-61dc3710d325)
* Instructions: Showed that the vulnerable checker executed more instructions as the matching prefix increased, while the fixed-work checker maintained a nearly constant instruction count. 

![alt](https://github.com/user-attachments/assets/6be91c53-69e3-4fd1-b2ff-4d0909aa073d)

**Run 2:**
* Cycles: Showed a similar increase in CPU cycles for the vulnerable checkers as more characters matched, while the fixed-work checker stayed relatively stable. 

![alt](https://github.com/user-attachments/assets/2e624c2c-c500-4f0f-98d6-6a42b464f9ab)
* Instructions: Shows the same pattern as Run 1, with the vulnerable checker executing more instructions for longer matching prefixes and the fixed work checker remaining nearly constant. 

![alt](https://github.com/user-attachments/assets/061c75ac-9ff3-4406-ae9e-3672e8d7bb81)

**Comparison across both runs**
* Combined CPU cycles: Compared the results from both runs to check whether the observed timing patterns were consistent across experiments. 

![alt](https://github.com/user-attachments/assets/daeac272-2ea2-42db-8773-9d8a56946691)
* Combined instructions: compared instruction counts across both runs, which showed similar patterns for both vulnerable and fixed  work implementation. 

![alt](https://github.com/user-attachments/assets/56f1b89c-82f7-4066-997c-cc2425f2d7fb)

**Next Steps**
* Hayden advised us to document the Linux implementation well enough for new students to reproduce the experiments. 
* Next goal: Implement AES from scratch in C
* The AES implementation will provide a foundation for exploring timing side channel attacks and eventually porting implementation to ChipWhisperer for power analysis. 

## Week 13

### Entry 1
* Organized the project into separate directories for source code, attack scripts, performance measurements and experimental runs. 
* Updated python scripts to automate timing measurements and test different password candidates.
![alt](https://github.com/user-attachments/assets/12e9be01-7d5a-47e5-befd-0445feb41737)
![alt](https://github.com/user-attachments/assets/b0464d48-d21a-4af5-a8fa-de30d2b8aa43)

* Added a password verification option to check whether candidate guesses were correct.
![alt](https://github.com/user-attachments/assets/d5ef9a21-3507-4566-b856-1e09278747c9)
* Tested the implementation and confirmed that the programs and scripts could run from the organized project directory.
* Created a GitHub branch named `esha-linux-timing-attack` (https://github.com/cps-vip/side-channel-attacks/tree/esha-linux-timing-attack) in the shared CPS repository. 
* Uploaded the C source files, Python attack scripts, performance measurement scripts, experimental graphs and compiled password checker binary.
* Updated the README with project requirements, compilation instructions, execution commands and explanation of the experiments. 

### Entry 2
* Updated the slides in the slide deck, added new slides explaining the Linux C implementation and the vulnerable versus fixed-work comparison. 
* Here are my slides: 
![alt](https://github.com/user-attachments/assets/62c60fd4-9d65-4eb8-b969-9313ced75e64)
![alt](https://github.com/user-attachments/assets/375299f8-c535-4525-abc5-4eb32ebf8e2e)
![alt](https://github.com/user-attachments/assets/ea9881f9-37f3-467e-b93c-5aef3412fee0)
![alt](https://github.com/user-attachments/assets/0a8927b4-7db4-45f4-87e5-c3114613c805)
* Link to the presentation: [Presentation deck](https://docs.google.com/presentation/d/1QMVp0N6lDnHo5wuVa8L6xdoi7EvzJMOn/edit?usp=sharing&ouid=111187844568258517782&rtpof=true&sd=true)


# Spring 2026
## Week One
### 01/15/2026
* Completed the Welcome Quiz and Sub-team Preference quiz.
* Chose to continue in the Navigation & Fault Detection Integration team.
* Scheduled weekly virtual meetings with the team every Friday at 11:00 AM to discuss goals and progress.

## Week Two
### 01/21/2026
* Updated slides for the Kick-off presentation.
* Link to the presentation: [Team Presentation](https://docs.google.com/presentation/d/10szKsBx0qdGzfmpV2Ax1TgVzgRujGBB_KVIrR_q7PRk/edit?usp=drivesdk)
* My slide contribution: 
![alt](https://github.com/user-attachments/assets/a9267b23-4336-4817-9c6e-0439dc587d27)
![alt](https://github.com/user-attachments/assets/3190537a-0bb3-4926-adcc-b011ed048c16)
![alt](https://github.com/user-attachments/assets/5778d5be-1f4b-4cc3-a4cd-3c318e91a73c)
![alt](https://github.com/user-attachments/assets/cd85e56d-7ddb-4649-8471-f9718699f484)

## Week Three
### 01/30/2026
* Met on Discord to discuss team goals for the semester and review progress from the previous semester.
* Assigned task: Prepare a detailed writeup by early next week including:
  * Specific issues encountered
  * Commands used
  * Fixes attempted
  * Versions of software and tools used

## Week Four
### 02/02/2026
* Reviewed my notebook and compiled a technical document summarizing: Progress achieved, issues encountered, steps taken to resolve issues, and Software versions & configurations.
* Link to document: [Google Doc](https://docs.google.com/document/d/1SFfjbh0KM8i-YD0HOZjdTUMt4K9lvwHhv0GMgH35GQo/edit?usp=sharing)

### 02/05/2026 - Team Meeting
* During the team meeting, I was advised to:
  * Add debug messages within each federate to verify that data was actually being transmitted and received via the HELICS broker.
  * Use gdb or additional instrumentation to observe whether federates were correctly progressing through time and handling publications/subscriptions.
  * Work with Calvin to recreate the issue I experienced last semester.

* The primary goal was to determine whether:
  * The HELICS broker was functioning correctly.
  * Federates were publishing and subscribing as expected.
  * The failure occurred at the communication layer or deeper in the simulation stack

## Week Five
### 02/10/2026
* Attempted to verify if the federates are actually communicating with each other by:
   * Adding additional debug print statements
   * Inspecting GridLAB-D behavior during runtime
* However, this introduced additional runtime instability. The debugging approach did not show the issue clearly, and new errors appeared during execution: lost comms error and 1317 segmentation fault
![alt](https://github.com/user-attachments/assets/89c84a64-6137-4b42-bb4c-484a940e84a9)
![alt](https://github.com/user-attachments/assets/ce81b052-d112-4151-87d0-e7a56d0a64b9)
![alt](https://github.com/user-attachments/assets/ef7d34fe-2e6c-4d8b-82b1-6e018fb40a00)

### 02/13/2026
* To eliminate the possibility of environment contamination, I was advised to start from a fresh Docker container.
* Installed Docker locally and pulled the CPS VIP Docker image. Source:[Joseph's Notebook](https://github.com/cps-vip/helics-dockerfiles/pkgs/container/cps-vip-vm)
* Ran the `run_example.sh` in the new docker container but execution failed with NumPy and SciPy version errors.
* The error indicated:
  * SciPy required NumPy < 2.0
  * The container had NumPy 2.x installed
  * Modules compiled against NumPy 1.x were incompatible with NumPy 2.x
![alt](https://github.com/user-attachments/assets/0e68d68b-e468-4ca6-8123-b3197f855cac)
![alt](https://github.com/user-attachments/assets/ffd99fe6-08dd-40e2-b1f3-9dcfcbc6cb92)

## Week Six 
### 02/16/2026
* To resolve the NumPy/SciPy conflict, I manually created a Python virtual environment inside the container and installed:
   * Python 3.12
   * numpy 1.26.4
   * scipy 1.17.0
   * PYPOWER 5.1.16
* After that the HELICS broker initialized successfully and the Relay federate registered its subscriptions. 
* The run after that progressed further but failed later at runtime with a HELICS "lost comms" error and a GridLAB-D segmentation fault.
![alt](https://github.com/user-attachments/assets/2c2bff02-c71d-469a-a028-3221201fab86)

### 02/17/2026
* Reviewed HELICS documentation on timeouts and broker disconnections:
https://docs.helics.org/en/latest/user-guide/advanced_topics/timeouts.html#timeouts
* Reviewed a GridLAB-D forum discussion on segmentation faults:
https://sourceforge.net/p/gridlab-d/discussion/842562/thread/099ea09a75/
* The issue referenced in the forum was resolved after GridLAB-D v4.2.x. Since the container was running v5.2.x, the segmentation fault was unlikely due to a version bug.

### 02/19/2026
* Calvin identified that the Docker container had NumPy 2.x installed at the system level while my container had NumPy 1.26.4 installed.
* Mixed NumPy versions caused instability and runtime crashes.
* He created a modified Dockerfile with a new requirements file pinning the compatible version: Numpy 1.26.4
* Built the new Docker image using: `docker build -f newFileName -t image_name`
![alt](https://github.com/user-attachments/assets/2703a97d-a5d5-4402-8923-5a3ed058b88e)
* Resolved additional missing dependency (matplotlib) within the container and re-ran the `run_example.sh` 
* The simulation initialized HELICS broker, registered federate subscriptions, advanced simulation time to completion, rendered voltage and load plots successfully.  
![alt](https://github.com/user-attachments/assets/7ae83b75-8ee2-4863-a337-72f33ef628ce)

## Week Seven
### 02/24/2026
* Cloned Elliot’s repository: https://github.com/elliotkantor/cosim-fault-injection inside the container and sourced the virtual environment using `./install_software.sh` command. 

**Issues Encountered:**
1. When running the  ting `bash ./cc_run_example.sh`,I received the error: “broker is unable to connect.”
2. I am only getting the tele_twist_keyboard pop-up window for all 3 terminals, instead of the actual simulation.
![alt](https://github.com/user-attachments/assets/bba4dfc3-5fd8-425c-aa0e-755fc0af8b0f)

### 02/26/2026
* The issue encountered yesterday was resolved after Nguyen realized that the HELICS branch had not been merged, which caused the error. Once the branch was merged, the error was resolved.
* While running simple_gridlabd_example, several dependency issues occurred, specifically the errors `nav2_route not found` and `twist_mux not found`.
![alt](https://github.com/user-attachments/assets/de4f21a6-1ec8-4f32-8d86-fc9b872ec062)
![alt](https://github.com/user-attachments/assets/3550610f-e89d-4ed7-ab57-f99652861034)

* Solution: Installed the missing ROS packages:
   * `sudo apt install ros-jazzy-nav2-route`
   * `sudo apt install ros-jazzy-twist-mux`

### 02/27/2026: Team meeting
* I was assigned the task of writing documentation starting from installing Docker to running Mission Room 1 using Elliot’s and Nguyen’s code.
* Between Elliot’s code and Nguyen’s code, I need to add the necessary components to resolve the Python issues that occur after sourcing the .venv from Elliot’s repository.

## Week Eight
### 03/02/2026
#### GOAL: 
* Integrate and bridge gaps between: Nguyen’s implementation and Elliot’s repository/codebase
* Develop step-by-step documentation covering: Docker setup, Environment installation, Execution of Mission 1
* Clearly explain system architecture and underlying concepts for new users

#### Issue: Missing yaml Module
* While running:`ros2 run vipnav waypoint_publisher.py`, encountered error: ModuleNotFoundError: No module named 'yaml'
![text](https://github.com/user-attachments/assets/597fb969-385c-44ec-8cad-1d7a4a5c0d5b)
* Attempted to install using system package manager:
`sudo apt install python3-yaml`
* Despite successful installation, the error persisted.
* Reviewed external resources: https://stackoverflow.com/questions/50868322/importerror-no-module-named-yaml and https://github.com/knadh/tg-archive/issues/127. 
* Installing PyYAML via pip resolved the issue. Command used: `pip install pyyaml`
* Root cause:The Python environment used by ROS was not linked to the system-installed package (python3-yaml). Installing via pip ensured the module was available in the active Python environment


### 03/05/2026
#### Issue: HELICS Broker Connection Failure
* While running Ngyuyen's code, broker failed to connect and errors appeared when executing: `ros2 run vipnav waypoint_publisher.py`. 
![alt](https://github.com/user-attachments/assets/7b3ce872-7251-4170-97e9-dd1ec66e837b)
* Solution: Ngyuyen advised that I dont need to run `ros2 launch vipnav launch_sim.launch.py` when running `bash ./cc_run_example.sh `because `bash ./cc_run_example.sh` should run the ros code for you.

* Root Cause: The issue occurred due to conflicting launch processes. I was manually running: `ros2 launch vipnav launch_sim.launch.py`
alongside `bash ./cc_run_example.sh`.
* However, `cc_run_example.sh` already launches required ROS nodes and starts the necessary simulation components
* Fix: Removed redundant launch command and only executed: `bash ./cc_run_example.sh`. This resolved the broker connection issue

### 03/06/2026
* Advised to include a clear explanation of system architecture for onboarding new team members
* Focused on documenting:
  * Interaction between HELICS and ROS2
  * Role of each component (simulation, control center, navigation stack)
  * Data flow between subsystems
  * Added diagrams to improve clarity and usability of documentation
![alt](https://github.com/user-attachments/assets/036b0fed-3433-472a-8c1a-eec7dd33fde0)
![alt](https://github.com/user-attachments/assets/25b35330-1a1e-4168-9614-234fbaa5c100)

## Week Nine
### 03/10/2026
* Continued integrating Nguyen’s and Elliot’s systems
* Successfully reached a stage where all required terminals were running and no runtime errors were present.
#### Issue: Robot Not Moving in Gazebo
* Robot generated a green path in RViz and the coordinates were being updated correctly. However, the robot did not move in Gazebo.
* This indicated that navigation stack was functioning, path planning was successful but execution was not occurring.
![alt](https://github.com/user-attachments/assets/5f9018ba-2097-46ed-a2b2-c4bbf7825d62)
![alt](https://github.com/user-attachments/assets/f24676bc-43d5-432d-a191-330d6ed1fb44)
* I reviewed some resources to try to resolve the issue: 
  * https://www.youtube.com/watch?v=laWn7_cj434&t=1130s 
  * https://www.youtube.com/watch?v=HJAE5Pk8Nyw&t=4664s

### 03/12/2026

* Ngyuyen advised me to run simulation independently i.e run `ros2 launch vipnav launch_sim.launch.py` and launch navigation stack separately without the bash ./cc command.
* After following this approach the green path stopped appearing in RViz

* Reviewed RViz configuration and behavior using official resources:
  * [RViz documentation](https://wiki.rosch.org/rviz)
  * [RViz tutorial](https://docs.ros.org/en/humble/Tutorials/Intermediate/RViz/RViz-Custom-Display/RViz-Custom-Display.html)
  * [RViz User guide](https://docs.ros.org/en/humble/Tutorials/Intermediate/RViz/RViz-User-Guide/RViz-User-Guide.html)
* Focused on understanding proper initialization of robot pose and visualization settings in RViz

### 03/13/2026
* Continued refining documentation. Incorporated screenshots of each terminal and step-by-step execution steps.
* Purpose of this is to improve onboarding experience for new users, ensure reproducibility of setup and execution and reduce setup time and common errors. 

## Week Ten
### 03/16/2026
* Scheduled a meeting with Nguyen to troubleshoot the issue where the green navigation path was not appearing in RViz.
* During the call, I learned how to properly use:
   * 2D Pose Estimate (to set the robot’s initial pose)
   * 2D Goal Pose (to assign a navigation target)
* Despite correctly using these tools, the issue persisted.
* Upon further discussion, we identified that the root cause was the use of an outdated Docker image.
* The team had updated the environment but I had not been informed of the latest changes.
* As a result, I needed to reconfigure the entire setup using the updated repository: [cosim-fault-injection repository](https://github.com/elliotkantor/cosim-fault-injection)
* Nguyen also advised modifying the Dockerfile to fix a known ROS key expiration issue, which prevents `apt-get update` from working properly.

* Dockerfile Fix (ROS Key Issue)
RUN rm -f /usr/share/keyrings/ros-archive-keyring.gpg \
&& curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key \
    | gpg --dearmor -o /usr/share/keyrings/ros-archive-keyring.gpg \
&& echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] \
    http://packages.ros.org/ros2/ubuntu noble main" \
    > /etc/apt/sources.list.d/ros2.list

* Docker Setup Commands
  * `docker build -t cps_cosim .`
  * `docker run -d \`
  * `-v /absolute/path/to/cosim-fault-injection/software:/home/ubuntu/software \`
  * `-p 8060:80 \`
  * `--name cps cps_cosim`

### 03/19/2026
* Encountered an issue when trying to access the ROS workspace: 
    * Error: “No such file or directory” for ~/ros2_ws
![alt](https://github.com/user-attachments/assets/d67672dc-59d2-4aae-878a-f352df3c63a3)
* Fix:
  * `mkdir -p ~/ros2_ws/src`
  * `cd ~/ros2_ws`
* This manually initializes the ROS2 workspace structure required for building packages.

#### Git Authentication Issue
* While cloning: git clone https://github.com/ros-teleop/twist_mux.git, Git repeatedly prompted for credentials and failed authentication, even with correct login details.
* Root Cause: Git was attempting to use cached credentials or password authentication, which is no longer supported by GitHub.
![alt](https://github.com/user-attachments/assets/9abe3cfe-323f-438d-b52d-818f2539ec4b)
* Fix:
  * `git config --global --unset credential.helper`
  * `git clone https://github.com/ros-teleop/twist_mux.git`
* After clearing the credential helper, the repository cloned successfully.

### 03/20/2026
* No team meeting was held.
* Continued documenting setup steps and troubleshooting procedures for the updated simulation environment.

## Week Eleven 
Spring Break

## Week Twelve
### 04/01/2026
* Added final touches to the documentation and completed it.
* Need to check with the team on what I can help with next.

### 04/03/2026 - Team Meeting
* Was advised to upload the documentation to the NAV2 repository.
* Elliot suggested working on documentation for Kalman Filter/SLAM or contributing to SLAM development with Calvin.

### 04/03/2026 - Personal Time
* Added the documentation to the NAV2 repository README: https://github.com/cps-vip/NAV2
* Reviewed Calvin and Nguyen's notebook entries to understand their progress and determine where I can contribute next.
* Reached out to Nguyen to see if he needs help documenting background information on Kalman Filter/SLAM.

## Week Thirteen
### 04/08/2026 - Personal Time
* Researched SLAM and Kalman Filters to build foundational knowledge. Reviewed the following resources:
  * https://www.mathworks.com/discovery/slam.html
  * https://kalmanfilter.net/
  * https://www.youtube.com/watch?v=IFeCIbljreY
   * Elliot clarified what should be included in the documentation:

* Key Points to Cover:
  * Introduction
  * Explanation of SLAM (what it is and how it works)
  * Overview of navigation algorithms
  * Explanation of Kalman Filtering
  * Discussion of covariance, parameters, topics, and system behavior (including speed considerations)
  * How SLAM and Kalman Filtering relate to the robot we are building

* Next Steps:
  * Start with a deeper understanding of Kalman Filtering before moving on to SLAM

## Week Fourteen
### 04/14/2026
* Watched several videos on SLAM and Kalman filtering:
  * https://www.youtube.com/watch?v=xqjVTE7QvOg
  * https://www.youtube.com/watch?v=ZaiA3hWaRzE
  * https://www.youtube.com/watch?v=mwn8xhgNpFY&list=PLn8PRpmsu08pzi6EMiYnR-076Mh-q3tWr

### 04/17/2026 
* Started documenting about SLAM and Kalman Filtering
* Google doc link:[Documentation](https://docs.google.com/document/d/1jWZ2Cb5mhipwzyweq9cUrpoAng1n-qMsaZkHEEmAbtI/edit?usp=sharing)

## Week Fifteen
### 04/21/2026
* Asked Nguyen if he would like me to record a video of the Mission 1 demo for the final presentation.
* Continued working on the documentation for SLAM and Kalman filtering.

### 04/22/2026
* Reviewed the presentation slides: [Spring 2026 Slides](https://docs.google.com/presentation/d/1DjNzSlFu3sj4AKV1He4fN7eNkFFtDZo3Ykp5cvmlUk8/edit?slide=id.g3d818702ec0_0_17#slide=id.g3d818702ec0_0_17) to determine if I needed to add anything.
* Determined that no additions were necessary, as I was contributing to the documentation for Mission 1 execution.

# Fall 2025

## Week One
### 8/21/2025 - Class Meeting
* Attended first meeting virtually via Discord and learned about Cyber Physical Systems and its sub teams. 
* Completed Welcome Quiz and Sub-Team Survey.

## Week Two
### 8/28/2025 - Class Meeting
* First in-person meeting and went over the project goals, some basics, met team members, etc. 
* Learnt about GridLabD, ROS, HELICS and how each of them help in building the robot. 
* Briefly discussed about man-in-the-middle attacks and the lack of encryption 
* Scheduled for weekly ROS/HELICS sub-team meetings: Wednesday 12.30 pm on Discord.

## Week Three
### 9/3/2025 - Team Meeting
* Met on Discord to discuss team's semester goals and kickoff presentation guidelines.
* Discussed various sub-teams within ROS/HELICS team and decided to join the Navigation & Fault Detection Integration team.
* Talked about the goal for navigation team which is to send the robot a location to navigate to using the code and let the robot autonomously navigate there. 

### Personal Time
* Reviewed the slides for kickoff presentation and prepared my part.

### 9/4/2025 - Class Meeting
* Did the kickoff presentation with ROS/HELICS team where I presented the General Logistics for our team's project work.
![Screenshot of ROS/HELICS presentation](https://github.com/user-attachments/assets/8b65b055-3c2d-45f8-93ab-a8d5854260fb)


* Also discussed about past work and the goals for this semester after receiving feedback from the instructors.
* Link to the presentation: [2025 Kickoff Presentation](https://docs.google.com/presentation/d/1AfLQCoEsSWya-ijexZXji08dCzMAt7tRtzshbHBrUPk/edit?slide=id.g327fc273903_0_0#slide=id.g327fc273903_0_0)

## Week Four
### 9/10/2025 - Team Meeting
* Discussed what new members can start working on/looking at to familiarize themselves with the current project. 
* Started to familiarize myself with ROS2 using documentation/tutorial videos shared by Nguyen. I will try to look at them before next week so that it is easier to pick up from there. Link to the videos: [ROS tutorial](https://www.youtube.com/playlist?list=PLwryRfFlSJT3-v8LAOat2KTGAXtGtmhni)
* Decided to pull down Docker image from container registry by next week so that we can start working on the project ASAP.
* As a starting point, new members were advised to pinpoint a location and map it to the Gazebo simulation.
* Lastly, notebook evaluation is due tomorrow.

### Personal Time
* Reviewed few ROS tutorial videos to familiarize myself with it.
* Completed the Notebook self-evaluation assignment.

### Class Meeting
* Continued watching ROS videos. 
* Went over Joseph's notebook for VM and software install. 

## Week Five
### 9/16/2025 - Personal Time
* Watched ROS tutorials and understood how URDF helps in describing robots.

### 9/17/2025 - Team meeting
* Discussed in detail each member's progress and what they need to complete by the class meeting. 
* Set up Docker and successfully pulled the CPS VIP Docker image. Initially ran into some issues, but they were resolved after retrying. This is what I used to pull it: [Joseph's Notebook](https://github.com/cps-vip/helics-dockerfiles/pkgs/container/cps-vip-vm)
* Tried exploring inside the container but didn’t understand much; I might need some time and help to get comfortable with it. 
![Docker](https://github.com/user-attachments/assets/d6e02ce4-1043-4119-8aa0-287a0ce29512)

### 9/18/2025 - Class meeting
* Asked Will to check my Docker image to confirm that it was downloaded correctly and contains all the necessary installations.
* Will introduced us to Linux and explained the basics so that we could start getting acquainted with it.

## Week Six
### 9/24/2025 - Team Meeting
* Discussed about each other's progress and what the newcomers should start looking at. 

### 9/25/2025 - Class meeting
* Installed Wireshark from https://www.wireshark.org/download.html and then opened and analyzed a packet capture (pcap) file using Wireshark.  
* Discussed network connections, and how to interpret packet details.  
* Learned how to identify which devices are communicating to each other, the size of data being sent, how devices communicate on local network, etc.
* Here are the images: ![Wireshark exercise](https://github.com/user-attachments/assets/a1973e93-6e51-4c45-9c06-160cae097f72)
![Wireshark exercise](https://github.com/user-attachments/assets/25d52a72-3110-4f59-a7e6-66d5eb2f80f4)

### 9/25/2025 - Personal Time
* Was advised to replicate the work from last semester to get familiar with how the navigation works, using the documentation in [Natalie](https://github.com/cps-vip/cps-cosimulation-env/wiki/Natalie-Ajemian's-Notebook) and [Ngyuyen's](https://github.com/cps-vip/cps-cosimulation-env/wiki/Nguyen-Nguyen's-Notebook) notebooks.

## Week Seven
### 10/1/2025 - Team Meeting
* Could not attend it due to the timings clashing with one of my midterm exams. 
* During the meeting, newcomers were advised to look over the final paper from last semester so that we can edit out midterm paper accordingly. 

### Personal Time
* Skimmed through the final paper to get an idea of everything. Here is the link to it: https://www.overleaf.com/project/68dd49a8e4c028491a8777b5

### 10/2/20 - Class Meeting
* I didn’t have much to add to the final paper, but I was advised to start exploring ways to integrate Safiy’s work on navigation into the current system, which will require me to learn HELICS.
* While opening VSCodium on the VM, I encountered some issues, so Will and I spent the entire class trying to fix them.
* Since the issues couldn’t be resolved, I had to reinstall the VM using the following commands:

`docker pull ghcr.io/cps-vip/cps-vip-vm:latest`

`docker run -p 6080:80 --security-opt seccomp=unconfined --shm-size=512m ghcr.io/cps-vip/cps-vip-vm:latest`
* We submitted the midterm paper which was due tonight. 

## Week Eight

### 10/7/2025 - Personal Time
* I was able to resolve the issue with VSCodium not working on the VM on my laptop using the commands I mentioned earlier.

### 10/8/2025 - Team Meeting
* We didn’t have much to discuss since a few members were unable to attend. The members who were present mainly talked about the midterm presentation.

### Personal Time 
* I started going through Safiy’s notebook; however, I haven’t made as much progress toward my goal as I had hoped. I am planning to focus on it this weekend.

### 10/9/2025 - Class Meeting
* We had our midterm presentation, where I once again presented the team logistics. The presentation went well overall, highlighting our progress on waypoint navigation, 3D printing parts and beginning robot assembly, and setting up to perform a Man-in-the-Middle attack.
* Here is the link to our midterm presentation: [Presentation](https://docs.google.com/presentation/d/1xBhMsAR3wtNfLIh9K1_uX6pKQGoEuB4NYjrdfMEJkyo/edit?slide=id.g2bdc21486d8_0_11776#slide=id.g2bdc21486d8_0_11776)
* Peer evaluations are due tomorrow, so I need to complete that as well.

## Week Nine

### 10/14/2025 - Personal time
I completed reading Safiy's notebook and made notes of what exactly he made progress on last semester. 
Notes I made about Safiy's progress:
* Created ROS packages to allow sharing and distribution of code.
* Built and ran both nodes; now the publisher and subscriber can communicate.
* Worked on retrieving data from GridLAB-D into ROS via HELICS.
* Finalized the pseudocode for the two interface options to enable HELICS–ROS integration (Entry 42).
* Addressed various areas of the command and control model. For mission planning, they decided that the ROS/HELICS team will insert a fault into the GridLAB-D substation, which will be processed by the command and control system to send a command to ROS. The ROS robot will then move in Gazebo.
* Planned to use an IF–ELSE statement to detect erroneous values from the GridLAB-D data within the command and control center. The command will trigger a movement to a specific point X in the substation as a basic proof of concept.
* Injected faults into GridLAB-D using the eventgen object.
* Published integers to the keyboard controller topic to move the robot and complete our proof of concept.

Additionally, I also read few Helics documentations: [Helics Documentation1](https://docs.helics.org/en/latest/user-guide/fundamental_topics/fundamental_topics_index.html) and [Helics documentation2](https://docs.helix-editor.com/syntax-aware-motions.html) to understand the fundamentals. I am still bit confused in terms of how exactly to integrate Safiy's work but I will ask about it during the team meeting tomorrow. 

### 10/15/2025 - Team Meeting
I asked the team during the meeting about how to approach my goal, and I was told that integrating Safiy's navigation ROS node with the HELICS co-simulation is mostly transparent and will likely just involve importing a few modules or adding a few lines of code. I will follow up once I review the exact steps. I couldn't work much on it today as I am not feeling well, will start working tomorrow. 

### 10/16/2025
I have been facing an issue where VSCodium does not open. It was working after I reinstalled the VM; however, now, when I run the Docker image, open the VM, and click on VSCodium, nothing happens, it does not respond. This issue occurs only with VSCodium; other apps are working. I tried investigating the reason by reading this [StackOverflow post](https://stackoverflow.com/questions/68383822/docker-cant-run-vscodium), but I could not find a definitive explanation.

### 10/19/2025
I retried opening VSCodium on all the Docker containers I have in the Docker app. It turns out I was opening the wrong container, the old one from before I reinstalled the VM. VSCodium is now working perfectly.

## Week Ten

### 10/21/2025 - Personal time
Reviewed [this](https://docs.helics.org/en/latest/user-guide/installation/index.html#helics-installation-methods) for understanding how to install HELICS. Also, skimmed through [this document](https://docs.helix-editor.com/commands.html) to learn some HELICS commands. 

### 10/22/2025 - Team Meeting
Gave a standup of my progress. I asked Sabina about how to open Helics and GridLab-D and she advised me to look at the integration example in her notebook (Spring 2024-Week 10 Entry).

### 10/23/2025 - Class meeting
Worked on installing HELICS within the ROS2 Docker container: 

* Downloaded the [latest release](https://github.com/GMLC-TDC/HELICS/releases/tag/v3.5.1) of pre-compiled HELICS library on my local machine and then used the `docker cp` command to transfer it into the container’s `/opt` directory with the help of this [documentation](https://docs.docker.com/reference/cli/docker/container/cp/). 

* After extracting the files, I verified the installation by running `helics_broker --version`, which confirmed version 3.5.1 was successfully installed.

![Screenshot](https://github.com/user-attachments/assets/9ae29794-a675-4e77-afb4-dd3d1bb39844)
![Screenshot](https://github.com/user-attachments/assets/e068e1b8-201d-4cc8-95c9-04a2cbd5da42)

## Week Eleven
### 10/30/2025 - Class meeting
* I asked Sabina how to move forward, and she explained that I need to find a way for the control center to send messages to the ROS 2 subscriber and publisher nodes whenever there is a fault in the system.
* With her help, I tried running the setup and build commands for the ROS 2 workspace containing the `ros2-helics/simple_gridlabd_example`.
![Image](https://github.com/user-attachments/assets/edc1a267-c689-4751-a0c1-337b940ae525)
![Image](https://github.com/user-attachments/assets/d169baef-bb66-4e4f-9a0c-2cd3fa6242bf)
![Image](https://github.com/user-attachments/assets/13e5df2b-61bc-481e-b750-1cfad39ef62d)

* However, we did not make the desired progress. Sabina advised me to follow [this guide](https://girlsinquantum.notion.site/ROS2-HELICS-GridLAB-D-Integration-Running-the-simple_gld_example-2ff07d8bae104e6b9989f0d3d21a6f57) to run the example, and she also suggested I go through [the COSIM fault injection repository](https://github.com/cps-vip/cosim-fault-injection) to understand the fault injection workflow.

### 11/1/2025 - Personal Time
* I started running [this guide](https://girlsinquantum.notion.site/ROS2-HELICS-GridLAB-D-Integration-Running-the-simple_gld_example-2ff07d8bae104e6b9989f0d3d21a6f57) but I am facing issues when installing Python dependencies like Numpy and PyPower. I am getting `ERROR: Could not install packages due to an OSError: [Errno 13] Permission denied` error when attempting to install Python dependencies using  pip.

![Image](https://github.com/user-attachments/assets/40dd38a9-4365-4c68-9f52-71cef34dfd59)
![Image](https://github.com/user-attachments/assets/af9d2482-24f1-430b-8afa-92c629791c0c)

* Read https://stackoverflow.com/questions/31512422/pip-install-failing-with-oserror-errno-13-permission-denied-on-directory to find a way to resolve this. It suggested creating a virtual environment which worked successfully! 

![Image](https://github.com/user-attachments/assets/f76e3531-0442-4273-817e-735ee334317f)

### 11/2/2025 - Personal Time
* Running the minimal publisher and minimal subscriber nodes in separate terminals worked perfectly. The nodes are successfully communicating over the ROS 2 graph.
* While Building HELICS ran into `CMake C++ Standard Error`. Read [this](
https://stackoverflow.com/questions/75296149/cmake-set-project-to-c-20) to find a solution. 

![Image](https://github.com/user-attachments/assets/98bd1357-b7ac-4c1f-9cb1-17c23baa5d66)
Following commands resolved the issue: 
`rm -f CMakeCache.txt`
`cmake -DHELICS_BUILD_CXX_SHARED_LIB=ON -DCMAKE_INSTALL_PREFIX=~/software/HELICS -DCMAKE_CXX_STANDARD=20 ../`

## Week Twelve
### 11/5/2025 - Team Meeting
* Updated everyone about my progress and while talking to Sabina, I realized that I did not have to run the GridLab-D example from scratch, I just had to run the last few commands in [this](https://girlsinquantum.notion.site/ROS2-HELICS-GridLAB-D-Integration-Running-the-simple_gld_example-2ff07d8bae104e6b9989f0d3d21a6f57).
* I tried to run the GridLab-D example but I am not able to see the graph as shown in the tutorial. 
![Image](https://github.com/user-attachments/assets/07f3dd88-330c-483a-b276-f7b2cef7d0b6)

### 11/6/2025 - Personal Time
* I looked through https://github.com/cps-vip/cosim-fault-injection to find about Safiy's progress regarding fault injection and this is what I exactly need to do:

1. Relay federate (sends fault signal)
    * Add a new publication in Relay_config.json
    * Add publication logic in Relay_simulator.py
2. Transmission federate 
    * Add a new subscription in Transmission_json.json
    * Update the logic in Transmission_simulator.py
    * Fault checking and reaction logic in main loop  
![IMG_3798](https://github.com/user-attachments/assets/06b6f5b9-18f4-4909-ad25-532059611e52)

### 11/6/2025 - Class meeting
* While working on the GridLab-D example, the graph was not displaying correctly, so I debugged the issue with Will. During debugging, we referred to the following resources:
  * [MATPOWER d2Sbus_dV2 documentation](https://matpower.org/docs/ref/matpower5.0/d2Sbus_dV2.html)
  * [PYPOWER opf module documentation](https://rwl.github.io/PYPOWER/api/pypower.opf-module.html)
  * [PYPOWER d2Sbus_dV2 source code](https://rwl.github.io/PYPOWER/api/pypower.d2Sbus_dV2-pysrc.html)
* After reviewing additional references such as [this SciPy sparse matrix guide](https://www.w3schools.com/python/scipy/scipy_sparse_data.php) and [the SciPy documentation on csr_matrix.H](https://docs.scipy.org/doc/scipy-1.12.0/reference/generated/scipy.sparse.csr_matrix.H.html), I found that the issue was related to the SciPy csr_matrix attribute .H, which has been deprecated as of SciPy v1.14.0.
* My virtual machine currently has SciPy v1.16 installed, which caused compatibility issues and prevented the graph from displaying.
* To resolve this, I plan to reinstall an earlier version of SciPy (most likely v1.13) so that the visualization works properly.

## Week Thirteen
### 11/10/2025 - Personal Time
* I tried running `pip install scipy==1.13.0` but got the following error: 
![image](https://github.com/user-attachments/assets/b4a6395e-c21e-48ca-a87f-396a91a7d392)
* Read this [resource](https://stackoverflow.com/questions/52949531/could-not-install-packages-due-to-an-environmenterror-errno-13) and found that using a virtual environment does work. 
* The order of commands to run for installing the older version of SciPy: 
1. `python3 -m venv myenv` 
2. `source myenv/bin/activate`
3. `pip install scipy==1.13.0`

### 11/12/2025 - Team Meeting
* I had a few doubts and asked Sabina about them. She clarified exactly what I need to do, since I had been a bit confused. So, my previous logic was incorrect. 
1. Find the federate in which the reliability module in GridLAB-D is used to generate a fault.
2. Generate the fault using the reliability module.
3. Modify the CC federate to detect the fault, since CC monitors the federate for fault detection.

**Personal Time**
* Found out that Distribution is the federate where Safiy had added the reliability module.
![image](https://github.com/user-attachments/assets/f29114bf-4be6-4ed2-b09f-2b4c285fd156)
* This is the logic in CC where it reads the current and publishes the message “current shift detected,” but it doesn’t actually check whether the current has increased and simply outputs the message.
![image](https://github.com/user-attachments/assets/d0112e09-afb0-4db7-aa9a-4e8750a818ef)
* Added the lines of code from Safiy’s reliability module to the Docker setup.
![img](https://github.com/user-attachments/assets/717a0a44-0ce9-4a52-983e-d2a2ad2a319d)

### 11/13/2025
* While running the Distribution federate, I encountered a error for “SAIDI” in the power flow metrics object. The simulation successfully generated SAIFI, but failed when accessing SAIDI, and after removing that line temporarily, the same error occurred for CAIDI, ASAI, and MAIFI. 
![alt](https://github.com/user-attachments/assets/53374fdc-84fb-4b77-a25f-66baa2136ad3)
![alt](https://github.com/user-attachments/assets/665bdb5b-9d86-4f64-bb62-749a80e788cc)
* I verified that the metrics object coming from my code did include the SAIDI field, so the issue was not with SAIDI specifically.
* To investigate further, I used Meld to compare my implementation with Safiy’s working version.
* Learned how to install Meld using this resource: https://askubuntu.com/questions/1302456/how-to-build-meld-on-ubuntu
![alt](https://github.com/user-attachments/assets/070b40ff-a96a-4f54-9e3e-0202f8ca05c5)
* The comparison showed I was missing several other lines of code that execute before these metrics are computed, which caused the metric-building function to fail downstream.
* I added the missing code block. Once that logic was restored, the federate successfully computed all reliability metrics without throwing any errors.

### 11/14/2025
* Tried running the simple GridLAB-D example again but still could not see any graph output. I checked the log files to understand what was happening.
![alt](https://github.com/user-attachments/assets/ba7c1b9c-7a90-4a85-9bb2-2c74e4cab386)
* The logs did not show any runtime errors, but I noticed that one of the function calls `helicsSubscriptionGetTarget`, used in the Transmission federate has been deprecated since HELICS 3.6.1. I decided to fix this to rule it out as a potential issue.
* I first attempted to reinstall an older version of HELICS where `helicsSubscriptionGetTarget` was still supported, but this resulted in Python version conflicts, so I abandoned that approach and chose to update the function call instead. ![alt](https://github.com/user-attachments/assets/042f97a1-fff1-4f7c-a1c5-b93d9de03cc2)
* Referred to the following documentation: 
  * https://docs.helics.org/en/main/doxygen/group__getValue.html
  * https://docs.helics.org/en/main/references/api-reference/C_API.html
  * https://docs.helics.org/en/main/doxygen/ValueFederate_8h.html
* Replaced the deprecated function `helicsSubscriptionGetTarget` in Transmission_simulator.py with `helicsGetInputTarget`. This removed the deprecation warning. However, even after fixing this, I still cannot see the graph in my setup.
![alt](https://github.com/user-attachments/assets/e9e2c97e-5879-4da4-b05e-bc7b96bc1b67)

## Week Fourteen
### 11/17/2025 - Personal Time
* Modified the conditional logic in the CC code to send a signal to ROS2 nodes whenever the current magnitude exceeds the predefined threshold.
* Referenced to https://github.com/user-attachments/assets/833f4425-f428-43a7-ac9f-b2a81ffb9255 for writing the conditional logic code. 
* Observed that the fault signal is not propagating to ROS2, indicating further debugging and testing are required.

### 11/19/2025 - Team Meeting
* Discussed final presentation preparation: team members will finalize work, update slides, and select presentation topics.
* Added two slides summarizing my progress this semester and plans for next semester:
![alt](https://github.com/user-attachments/assets/48921e2e-2683-407a-b149-1709436039ae)
![alt](https://github.com/user-attachments/assets/248607b0-826b-4901-bbfc-fa2863cc78b8)

### 11/20/2025 - Class Meeting
**FINAL PRESENTATION**
* Presented our project work to the class, highlighting fault detection, navigation integration, physical robot development, and SROS Integration. 
* Here is the link to our [presentation](https://docs.google.com/presentation/d/1lINpsB5fZvNkzh9IbAD3VKBi9eWE81dEhYQh1fWTGr0/edit?slide=id.g327fc273903_0_0#slide=id.g327fc273903_0_0).


### 11/26/2025 - Personal Time
* Created a repository and pushed the code. [My GitHub Repo](https://github.com/eshapansara/simple_gridlabd_example.git)
<img width="252" height="59" alt="Screenshot 2026-11-12 at 2 30 49 PM" src="https://github.com/user-attachments/assets/adf5e92a-08ef-4fda-bb6f-cdf2052061d2" />
