# Fall 2026

## Week 1

### Entry 1

* This week as my first week in this VIP, and I hadn't done any VIP's before this so I'm still getting use to how VIP's are organized and how I should have my work documented.
* I also went over the recommended Linux tutorial that was recommended in the announcement, which is [This Tutorial](https://ryanstutorials.net/linuxtutorial/)
* One of the things that I didn't know was to use grep with regular and extended regular expressions, which in the following case it gives any line with 3 vowels or more in the file.
`grep -E '[aeiou]{3,}' file.txt`
* I also knew about `>` and `>>` but I didn't know that I could also pass in the output of a file into the standard input of the command, and I've been using it for my InfoSec Projects all this time!
`(gdb) run <(python3 sol0.py)`

### Entry 2

* I also learned how to use neovim and installed and am learning how to use lazyvim from this [tutorial](https://youtu.be/N93cTbtLCIM?si=lIk6qaLrxT-r2AYD)
* I finished setting up and went through the tutorial for file navigation, editing, and a lot more that I can do with lazyvim to make development more agile without an actual IDE.
<img width="1074" height="744" alt="Screenshot 2026-09-06 at 11 39 45 PM" src="https://github.com/user-attachments/assets/4a21b52a-d9c9-4247-94e7-720b94bcc5de" />
* I'm still getting used to it but I'm excited to keep using it more during future developments.

## Week 2

### Entry 1

* My goal this week was to learn more about side-channel attacks and how I could work on them as part of the Device Security team.
* One thing I learned is that using a secure encryption algorithm does not automatically mean its implementation is secure. The device can still leak information while processing a secret.
* I looked into [GPAM](https://research.google/pubs/generalized-power-attacks-against-crypto-hardware-using-long-range-deep-learning/) (https://research.google/pubs/generalized-power-attacks-against-crypto-hardware-using-long-range-deep-learning/), which uses deep learning to analyze power traces from protected cryptographic implementations. What interested me was reducing how much manual work is needed to prepare traces and adapt an analysis to different implementations.
* I also looked at an August 2026 paper on [transformers for full-key attacks using uncropped traces](https://arxiv.org/abs/2608.30105) (https://arxiv.org/abs/2608.30105). Instead of selecting a small part of the measurement beforehand, the model works with complete traces. The results are specific to the tested AES datasets, but I don't know yet if that applies to us.
* Another useful example was [Ledger Donjon’s analysis of masked Kyber](https://donjon.ledger.com/blog/second-order-side-channel-attack-masked-kyber768/) (https://donjon.ledger.com/blog/second-order-side-channel-attack-masked-kyber768/). Masking separates a secret into random shares, but the experiment showed that combining leakage from different shares can reveal information that individual measurements do not.

### Entry 2

* My goal for this entry was to understand agentic reverse engineering and how it could help analyze the firmware and security routines used in this project.
* I learned that an agentic approach gives an AI model access to reverse-engineering tools so it can inspect a binary, form a hypothesis, collect more evidence, and revise its explanation.
* I looked at [GhidraMCP](https://github.com/LaurieWired/GhidraMCP) (https://github.com/LaurieWired/GhidraMCP), which exposes Ghidra functionality to an agent. It seems like a useful starting point for experimenting with this workflow without having to build the entire tool connection myself.
* I also researched [CREBench](https://jams-zhou-james.github.io/CREBench/) (https://jams-zhou-james.github.io/CREBench/), a 2026 benchmark for cryptographic reverse engineering. It separates recognizing an algorithm, extracting key material, reconstructing program logic, and recovering the final plaintext. I found that distinction useful because recognizing encryption code does not necessarily mean the agent understands how the whole program uses it.
* One possible project would be to compile small programs with known authentication or key-handling behavior, remove their symbols, and compare manual analysis with agent-assisted analysis.
* I would want the agent to support its findings with function addresses and program evidence. I could then check whether its interpretation actually matches the program’s behavior, while recording false positives, time spent, and how much help it needed.
* Thinking about this, this could also combine with side-channel analysis. The agent could identify a suspected secret-dependent routine, and I could use measurements to test whether that routine actually leaks information.

## Week 3

### Entry 1

* My goal this week was to prepare for my meeting with Esha and identify a realistic side-channel project that we could work on together this semester.
* I reviewed the [side-channel repository](https://github.com/cps-vip/side-channel-attacks) (https://github.com/cps-vip/side-channel-attacks), the co-simulation environment, and the kickoff presentation materials. The previous team already implemented password timing attacks in Python and Rust, along with simulated AES correlation power analysis.
* The saved experiments showed that password recovery became less reliable as the deliberately added work decreased. With 101 samples per candidate, the recorded iteration sweep had 20 successful recoveries out of 20 at 10,000 work iterations, but only one out of 20 at 500 iterations. These are the previous semester's team’s saved results, which we still need to reproduce.
* Based on this, I narrowed down a possible project: inspect how a compiled authentication check behaves, measure its timing leakage, and evaluate a constant-time comparison as a defense.
* I am interested in both sides of this work. Assembly and debugging could help explain the execution path, while the measurement scripts could show whether an observer can actually distinguish the timing differences.
* I looked into [dudect](https://github.com/oreparaz/dudect) (https://github.com/oreparaz/dudect) for statistical timing testing and [BearSSL’s explanation of constant-time cryptography](https://www.bearssl.org/constanttime.html) (https://www.bearssl.org/constanttime.html). These helped understand why looking at code alone is not enough prove that it resists timing attacks.
* I think that doing the experiment on a Raspberry Pi could be very good, but we don't know yet about hardware availability.
* A possible initial division is for me to focus on the target, assembly inspection, and defense, while Esha focuses on the measurement harness and analysis. We would reproduce the baseline together and review each other’s work, but we still need to agree on this division during our meeting.

### Entry 2

* My goal for this entry was to finalize our side-channel project direction with Esha and prepare our goals and tasks for the kickoff presentation.
* We agreed to focus on demonstrating a realistic timing attack against a naive password checker and implementing a constant-time version of the same program as a countermeasure.
* We plan to reproduce an existing attack first, then reduce and remove the deliberately added delays or workloads to investigate whether password recovery is still possible.
* We organized the work into three tasks: review and refine the existing checker, develop and evaluate the timing attack, and implement and test the countermeasure.
* I am interested in inspecting the compiled comparison in assembly to understand its early-exit behavior and connect that behavior to our measurements. We also want to distinguish timing measured directly around the function from response times observed through a separate process.
* I collected supporting resources, including [BearSSL’s explanation of constant-time cryptography](https://www.bearssl.org/constanttime.html) (https://www.bearssl.org/constanttime.html) and [dudect’s statistical timing-testing approach](https://github.com/oreparaz/dudect) (https://github.com/oreparaz/dudect).

## Week 4

### Entry 1

* I started the side-channel timing attack project by reproducing the inherited Rust password checker baseline in `side-channel-attacks/timing_attack_rust2`. The checker reads guesses from stdin, rejects guesses with the wrong length, compares the guess byte-by-byte against `Pa55word123`, exits on the first mismatch, and sleeps for 9 ms after each matching byte. This is an intentional amplification of the timing to prove it works.
* I installed Rust on my Mac and built the checker in release mode.
* The main vulnerable source path is:

```rust
if attempt.len() != SECRET.len() {
    return false;
}

for i in 0..attempt.len() {
    if attempt_bytes[i] != secret_bytes[i] {
        return false;
    }
    thread::sleep(Duration::from_millis(9));
}
```

* I also inspected the assembly given by `cargo rustc --release -- --emit=asm`. The assembly first checks length 11, then compares each byte against constants for `P`, `a`, `5`, `5`, `w`, etc. Each correct byte comparison branches to a call to `std::thread::sleep`; each mismatch branches to the same failure path.

```asm
cmp     x25, #11
b.ne    LBB5_68
ldrb    w8, [x26]
cmp     w8, #80          ; 'P'
b.ne    LBB5_68
bl      std::thread::sleep
ldrb    w8, [x26, #1]
cmp     w8, #97          ; 'a'
b.ne    LBB5_68
bl      std::thread::sleep
...
ldrb    w8, [x26, #10]
cmp     w8, #51          ; '5'
b.ne    LBB5_68
bl      std::thread::sleep
```

* This means a longer matching prefix causes more sleep calls before the checker returns. Because the sleep is 9 ms per matched byte, this baseline is easy to attack but it's not very realistic.

### Entry 2

* I modified the inherited Python harness to record more evidence. The updated harness logs each measurement row with run number, password position, candidate, sample number, phase, elapsed nanoseconds, response, and submitted guess. It also verifies the final recovered guess by sending it back to the checker and requiring an `OK` response.
* I used a smaller bounded reproduction than the previously done 50-sample call: 10 measured samples plus 3 warmups per candidate, three independent runs, and a 15-minute limit per run. The command was:

```bash
python3 harness.py --runs 3 --samples 10 --warmup 3 --max-seconds 900 --output-dir results/2026-09-23-amplified-baseline
```

* All three attempts recovered and verified the secret:

| Run | Recovered | Verify response | Success | Elapsed seconds | Requests |
| --- | --- | --- | --- | ---: | ---: |
| 1 | `Pa55word123` | `OK` | true | 482.596 | 8867 |
| 2 | `Pa55word123` | `OK` | true | 484.868 | 8867 |
| 3 | `Pa55word123` | `OK` | true | 486.479 | 8867 |

* The inherited demo works because every matching byte adds a millisecond-scale delay. The next step is to reduce and remove that amplification, then compare the vulnerable checker with a constant-time implementation.

## Week 5

### Entry 1

* The goal for this week was to decide the next direction after the amplified timing-attack baseline and identify ARM/macOS tools that could help measure whether an natural timing signal still exists.
* I met with my subteam and discussed the next steps. Since we already replicated the attack with artificial timing amplification, we agreed that the next natural step is to remove that amplification and see whether the secret can still be recovered from smaller timing or CPU-level differences.
* Because I am using an Apple Silicon Mac, I will focus on ARM/macOS tooling. Another teammate focus x86/Windows options, since he has a Windows machine.
* The first tool that I found is Apple Instruments, especially CPU Counters, CPU Profiler, and Processor Trace. These tools are relevant because Apple documents Processor Trace as showing instruction and cycle information on supported Apple Silicon machines: [Apple Processor Trace documentation](https://developer.apple.com/documentation/xcode/analyzing-cpu-usage-with-processor-trace).

### Entry 2

* Now I also needed to search for a second tool option for collecting timing or clock cycles data.
* Another option I looked into is `xctrace`, which is Apple's command line interface for recording and exporting Instruments traces. This is useful for not using a visual application and just use the command line.
* The main thing to check next is whether my exact Mac model supports the newer Processor Trace workflow, or whether I should rely on CPU Counters/CPU Profiler instead. Here's the [`xctrace` manual page](https://keith.github.io/xcode-man-pages/xctrace.1.html).

## Week 6

### Entry 1

* This week I had a shoulder surgery for a Bankart repair and Hill Sachs repair, which limited how much technical work I could do, so I focused on a smaller research task.
* I reviewed `dudect`, a tool and methodology for detecting timing leakage by comparing timing distributions for different classes of inputs. This looks useful because it can help detect if there's still timing-leakage with unamplified timing.
* The main thing this could be useful for is to help us test whether the vulnerable comparison leaks timing information before trying to turn that leakage into full password recovery. Supporting artifact: [dudect GitHub repository](https://github.com/oreparaz/dudect).

### Entry 2

* I also looked at the Rust `subtle` as a potential tool.
* The `subtle::ConstantTimeEq` trait is relevant because our project eventually needs to compare the vulnerable early-exit password checker against a protected version. By using this we make the compiler avoid optimizations in the assembly that could cause timing leakage of information.
* One important limitation is that `ConstantTimeEq` breaks when slice lengths are different, so in the future we should always keep the password inputs fixed-length when evaluating timing behavior. Supporting artifact: [`subtle::ConstantTimeEq` documentation](https://docs.rs/subtle/latest/subtle/trait.ConstantTimeEq.html).

## Week 7

### Entry 1

* My goal this week was to write my initial CS VIP Capstone Proposal and define how my side-channel project could develop over the three semesters.
* I organized the proposal around the contributions I want to do: working on the target programs, inspecting their compiled behavior, implementing countermeasures, and comparing experimental results.
* For Fall 2026, I plan to move from the amplified password-checker baseline to unamplified measurements on Linux with the new server, then evaluate a constant-time comparison. For Spring 2027, I plan to extend the experiments to AES, followed by hardware power analysis in Fall 2027 if equipment is available.
* Writing the evaluation plan helped me distinguish between an attack failing and a defense actually preventing measurable leakage. I plan to compare recovery success, requests required, attack duration, timing distributions, and performance overhead while keeping the vulnerable program as a control.
* I also identified uncertainties that I could find in the future, including measurement noise, and hardware availability. The proposal includes a software-based fallback so progress does not depend entirely on receiving hardware.
* Supporting resource: [My CS VIP Capstone Proposal](https://docs.google.com/document/d/1KDOm_dym0-Hi74GxugKJtjtavSm_eYPtAm9PIq0bjrE/edit?usp=sharing).

### Entry 2

* I also reviewed the [Linux Server Tutorial](https://github.com/cps-vip/cps-cosimulation-env/wiki/Linux-Server-Tutorial). The server will let us have a shared environment for simulation tools and software side-channel experiments.
* I learned how an SSH configuration can save the server address and username so future connections only require `ssh vip`. The tutorial also explains setting up SSH keys for authentication.
* Since I use a Mac, I focused on the XQuartz instructions. XQuartz allows graphical applications running on the server to display on my computer through X11 forwarding. The tutorial uses `xeyes` to check that this works.
* I also reviewed the VS Code Remote - SSH workflow, which would let me edit files on the server from my laptop.
* For our timing project, this could provide a shared environment for testing the password checker that's the same for everyone.

## Week 8

### Entry 1

* Esha pushed some improvements to the repo and it compiles fine with plain `rustc`. The actual blocker was that the folder has no `Cargo.toml`, so `cargo build`/`cargo run`, which are the normal workflow for everything else in this repo, fails here.
* Fix:
```toml
[package]
name = "timing_attack_natural_rust"
version = "0.1.0"
edition = "2024"

[[bin]]
name = "timing_attack_natural_rust"
path = "password_checker.rs"
```
* Also found that `timing_attack_rust2/harness.py` hardcoded some paths to my local paths when writing run metadata, which would break the moment it's run on the Linux server, so I swapped both calls to resolve `rustc`/`cargo` from `PATH` instead.
* Connecting to the server and running it there is still the next concrete step before any no-delay timing measurement can run.

### Entry 2

* I reviewed the previous semester’s slides and planned how to adapt them to our current work.
* I organized our section around the password timing-attack mechanism, our reproduced baseline, natural timing experiments, preliminary countermeasure results, and next steps.
* For my contribution, I summarized the three successful password recoveries using the Rust checker’s artificial 9 ms delay, the Python harness improvements, and my release-assembly inspection.
* I also incorporated Esha’s investigation of noisy natural timing measurements on macOS and Linux, along with Aly’s initial unamplified Windows recovery.
* I included a diagram that explains how early-exit comparisons reveal matching password prefixes and how repeated measurements can help recover the secret.
* The presentation that we're going to be using is: [presentation slides](https://docs.google.com/presentation/d/1QMVp0N6lDnHo5wuVa8L6xdoi7EvzJMOn/edit?usp=sharing&rtpof=true&sd=true).

## Week 9

### Entry 1

* I worked through the Linux port of my teammate’s `timing-with-ML` experiment. The original native measurement backend used Windows APIs, while the Linux version records TSC reference ticks, elapsed nanoseconds, and thread CPU nanoseconds. I learned that these measure different quantities, so thread CPU time should not simply be labeled as CPU cycles.
* I ran two known-prefix diagnostics on the server’s Intel i7-14700, pinned to CPU 0. Each used 100 randomized rounds and batches of 1,000 unchanged comparisons. There were no sleeps, busy loops, or extra per-character work in the checker.
* The diagnostic compared equal-length guesses against the early-exit checker, a fixed-work control, and an empty-call baseline. One of the commands was:

```bash
python3 diagnose_linux.py --output "diagnostics/$TIMING_RUN-a" \
  --rounds 100 --batch 1000 --cpu "$TIMING_CPU" --seed 20261027
```

* The early-exit checker generally took longer as more characters matched. In the first run, median timing increased from 3.287 TSC ticks per call with no matching prefix to approximately 8.897 with the complete match. The control stayed comparatively flat, around 8.8–8.9 ticks per call.
* These measurements are batch averages from local calls in the same process. They do not show that individual network requests would expose the same signal. The final-byte mismatch and full match were also nearly tied in the first run, which helped explain why recovering the last character can be difficult.
* The [Linux runbook](https://github.com/cps-vip/side-channel-attacks/blob/linux-timing-ml/timing_attack_with_ML/pswd-checker-v2/LINUX_RUNBOOK.md) documents the setup and reproduction commands.

### Entry 2 — Testing ML against median timing

* I collected measurements for 18 synthetic passwords of lengths 4–6 using lowercase letters and digits. Collection completed all 36 shards across two sessions. The passwords were divided into 12 training, 3 validation, and 3 test passwords, keeping every measurement of one password in the same split.
* I trained the model for 10 epochs. The model is a small linear ranker that combines timing statistics, rather than a neural network or a model of likely passwords. Its inputs exclude secret bytes and candidate character identities.
* I evaluated fixed sampling only: 12 measured rounds and one warmup per candidate, with 1,000 comparisons per batch. ML and median ranking received the same per-password query budget and one final acceptance check. Adaptive sampling, beam search, and final-character enumeration were disabled.

| Checker | ML recovered | Median recovered |
| --- | ---: | ---: |
| Early-exit checker | 3/3 | 2/3 |
| Fixed-work control | 0/3 | 0/3 |

* The median method recovered the four- and five-character secrets. For the six-character secret, it recovered the first five characters correctly but chose the wrong final character.
* The audited experiment accounted for 152,352,000 collection calls and 28,080,012 evaluation calls, including warmups and verification. The new secrets were distinct from the earlier validation pilot.
* These three held-out passwords show that the Linux pipeline works, but they are too few to establish a reliable recovery rate or prove that ML is generally better. Failed attacks against the control also do not prove that it is universally secure.
* My next step is a larger study with fresh held-out passwords and independent measurement sessions, choosing the settings before inspecting test outcomes and continuing without artificial workload.
* Here are the [saved report and plots](https://github.com/cps-vip/side-channel-attacks/blob/linux-timing-ml/timing_attack_with_ML/docs/results/linux-pilot-2026-10-28/README.md).

## Week 10

### Entry 1 — Understanding the project workflow

* My area of focus for this week was the documentation and make the codebase easier to follow.
* I traced the workflow from collecting timing measurements to training a model, choosing password characters, and checking the final guess. Python manages the experiment and ML, while the native C code runs the checker and measures its timing.
* I also reviewed why the Windows and Linux implementations differ. Windows and Linux provide different timer and build tools. Windows records thread cycle accounting, while Linux records thread CPU time in nanoseconds, so those measurements need separate ways to be used and to train the ML models.
* I organized the explanation around a file table and workflow diagram. The detailed commands remain in the runbook.

![Timing experiment workflow](https://raw.githubusercontent.com/cps-vip/side-channel-attacks/linux-timing-ml/timing_attack_with_ML/docs/workflow.png)

* The [updated guide](https://github.com/cps-vip/side-channel-attacks/blob/linux-timing-ml/timing_attack_with_ML/ARCHITECTURE_GUIDE.md) explains how everything works.

### Entry 2 — Understanding what ML contributes

* After that I focused on explaining how the model and training works.
* The main model is a linear ranker. It learns weights for timing features and uses them to score each candidate character. This lets it combine several clues, such as typical timing, variation, and consistency across rounds.
* Training uses known synthetic passwords to label examples. All measurements of one password stay in the same training, validation, or test split.
* The next step is a larger comparison with fresh passwords and independent measurement sessions. The [saved results](https://github.com/cps-vip/side-channel-attacks/blob/linux-timing-ml/timing_attack_with_ML/docs/results/linux-pilot-2026-10-28/README.md) show the results that we've achieved so far.

## Week 11

### Entry 1

* The first thing for using perf is to find out whether CPU cycle counts reveal how many bytes matched in the password checker.
* I added a Linux experiment that measures an early-exit checker and a fixed-work control using `perf`. The early-exit checker stops at the first mismatch. The control checks every byte of an equal-length guess. I ran two diagnostics on the VIP server, each with 100 rounds and 1,000 checks per batch.

```bash
cd timing_attack_linux_perf
make
python3 experiment.py diagnose --output diagnose-a.csv
python3 experiment.py diagnose --seed 43 --output diagnose-b.csv
```

* In both runs, going from zero to five matching bytes added about 13,000 cycles per batch for the early-exit checker. The fixed-work counts stayed within a few cycles of their zero-match baseline. That gave me a reason to try ranking guesses by cycle count.

### Entry 2

* Then we changed from using ML to using median cycle counts to recover and verify a lab password.
* I ranked candidates by median cycle count for the first three characters. For the last character, I tried each possible guess and checked whether it was accepted, since both a match and a mismatch reach that final comparison.

```bash
cd timing_attack_linux_perf
python3 experiment.py recover --secret a7b2 --output recover-a.csv
```

* The early-exit checker recovered and verified `a7b2`. The fixed-work ranking produced `6bh` as its prefix, and every final-character guess was rejected. Each checker received 10,800,036 queries. My next step is to repeat the trial with different lab passwords to see how often the ranking works.

## Week 12

### Entry 1

* My goal this week was to make the `perf` cycle measurements use a single, verified CPU core type (either performance or efficiency cores).
* I first checked the VIP server's topology. The `Intel i7-14700` is a hybrid CPU, so `perf` exposes two PMUs. The performance cores (P-cores) are logical CPUs `0-15` on `cpu_core`, and the efficiency cores (E-cores) are CPUs `16-27` on `cpu_atom`. Because `experiment.py` pinned to CPU 0, we were already measuring only P-cores, but nothing in the code checked or recorded that, so a wrong `--cpu` could silently switch microarchitectures.
* I added core-type detection and a guard to `experiment.py`. It reads the two PMU CPU lists from sysfs, classifies the pinned CPU, writes a `core_type` column into every CSV row, prints the type in the header, defaults to a performance core, and refuses to run if the type cannot be confirmed or does not match `--core-type`.

```python
core_sets = {
    "performance": parse("/sys/devices/cpu_core/cpus"),  # 0-15 on the VIP
    "efficiency":  parse("/sys/devices/cpu_atom/cpus"),  # 16-27 on the VIP
}
cpu = chosen_cpu(args)                # --cpu, first of --core-type, else a P-core
core_type = classify(cpu, core_sets)  # "performance" / "efficiency" / None
if core_type is None:
    error("core type cannot be confirmed")
if args.core_type and core_type != args.core_type:
    error(f"CPU {cpu} is a {core_type} core, not {args.core_type}")
os.sched_setaffinity(0, {cpu})        # pin; each CSV row records core_type
```

* The guard refuses a mismatched request before any measurement runs, so the two types can no longer be mixed by accident:

```log
$ python3 experiment.py diagnose --cpu 16 --core-type performance
experiment.py: error: CPU 16 is a efficiency core but --core-type performance
was requested; pick a CPU of that type or drop --cpu
```

* The code is in the updated [`experiment.py`](https://github.com/cps-vip/side-channel-attacks/blob/linux-perf-baseline/timing_attack_linux_perf/experiment.py) on the `linux-perf-baseline` branch.

### Entry 2

* After that I ran the same diagnostic on each core type to see whether anything varies between them, then choose one.
* On a performance core (the new default), the early-exit checker's median cycles rose with the length of the matching prefix, while the fixed-work control stayed flat near 18,160 cycles per batch. This reproduces last week's signal, now with the core type recorded in the data.

| Matching bytes | Early-exit median cycles/batch | Change vs. 0 |
| ---: | ---: | ---: |
| 0 | 5221.0 | +0.0 |
| 1 | 7280.5 | +2065.0 |
| 2 | 11709.0 | +6489.5 |
| 3 | 12713.0 | +7494.0 |
| 4 | 17221.0 | +11939.5 |
| 5 | 18225.0 | +13005.0 |

* On an efficiency core the same run could not measure at all. If it uses the E-core it reports `running_ns = 0` and zero cycles, and the experiment is stopped.

```log
$ python3 experiment.py diagnose --core-type efficiency
CPU 16 (efficiency core, PMU cpu_atom), 100 rounds, 1000 comparisons per batch
early checker
Experiment stopped: perf did not count for the whole batch.
See the last CSV row (enabled 5417 ns, running 0 ns, cycles 0).
```

* Because performance cores are the only type that currently produces usable counts, I put in the code these as the default. The guard prevents accidentally mixing types, and I documented the decision in the perf README.
* Here's the updated perf [`README`](https://github.com/cps-vip/side-channel-attacks/blob/linux-perf-baseline/timing_attack_linux_perf/README.md) section on CPU core type, alongside the labeled measurements saved to `diagnose-perf.csv`.