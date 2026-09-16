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