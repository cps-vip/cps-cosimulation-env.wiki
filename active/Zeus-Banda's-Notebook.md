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

## Week 3
### Entry 1
* Reviewed the article here: https://arxiv.org/pdf/2504.10112v2
  - Happe and Cito reviewed 19 articles covering 18 offensive security prototypes and their testing environments.
    - All 18 measured whether a task succeeded, but only six tracked progress through individual steps and only one included a human baseline.
  - The authors recommended documenting model settings and tool configurations, establishing baselines, and repeating tests to make results more reliable. My designed experiment will incorporate this.
  - Progress should be measured by what the agent accomplished.
  - Using vulnerabilities disclosed after a model’s training cutoff does not rule out contamination, since related research or exploit information may have been available earlier. Something I suspect also is that organizations tend to have best practices and individuals have their own preferences when coding this means that if a vulnerable segment of code exists, it is likely to appear elsewhere.
  - This supports building a tools-only baseline for our project before measuring whether AI improves the results.
- Gaps observed
    - This focused on how offensive security tools are evaluated rather than directly testing whether AI improves vulnerability discovery.
    - The reviewed environments focused primarily on Linux, Windows, web applications, and CTF challenges versus PLC firmware.
    - Some reported counts were inconsistent. Table 3 listed 26 tasks for the NYU CTF dataset, while the text listed 200.

## Week 4
### Entry 1
  - No Entry Family Emergency

## Week 5
### Entry 1
  - Created this Diagram giving a high level architecture for the experimental design. It will be updated as findings from literature merit changes to this.

<img width="2722" height="1197" alt="PLC_Vuln_Research" src="https://github.com/user-attachments/assets/d565d853-e2e1-428a-92e2-bf7d489ebddf" />
