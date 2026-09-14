# Fall 2026

## Week 1
### Entry 1
* Joined the Discord, completed the quiz, started downloading and collecting the necessary software needed for RE/Exploit Development in both Linux and Windows 11.

## Week 2
### Entry 1
* Gave Carter and the greater team a list of articles that I have been collecting to understand the state of the art in finding vulnerabilities in PLCs using AI/ML.
* Reviewed the article here: https://arxiv.org/pdf/2605.02346 (APIOT)
  - APIOT automates vulnerability discovery, exploitation, mitigation, and verification in OT environments through a purple team framework.
  - It achieved 90% mission success on emulated Cortex-M3 and Cortex-M4F targets with intentionally vulnerable CoAP and Modbus application parsers.
  - A controlled ablation showed that its rule-based overseer improved reliability to 100%.
  - The framework provided protocol primitives for MCU interaction and command execution tools for Linux hosts, but did not isolate the contribution of primitive tooling.
  - The evaluation focused on DoS and actuation.
  - Potential further reading for this upcoming week:
    - https://arxiv.org/abs/2310.11409
    - https://arxiv.org/abs/2404.08144
    - https://www.usenix.org/conference/usenixsecurity24/presentation/deng
  - Gaps observed
    - This focused primarily on runtime/reported status analysis versus static or binary analysis.