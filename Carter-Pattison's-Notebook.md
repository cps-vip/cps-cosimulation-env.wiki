# Spring 2026
# Week 1
- Joined VIP Discord
- Filled out VIP team form
- Explored teams and familiarized myself with current operations

# Week 2
- Researched beginner side-channel attack project
- Joined device security sub-team

# Week 3
- Met on Sunday, Jan 26th to work on slides
- Started basic outline of groups (side channel attacks, PUFs, fault injection, and disk encryption)
- Presented slides in class (1.29)

# Week 4
## Tasks completed 
- Investigated literature on side-channel attacks
- Surveyed attack categories: timing, power analysis, electromagnetic
## Takeaways
- Power analysis and timing side-channel attacks are most relevant to our current direction of research
## Papers - 
- A couple interesting papers on Raspberry Pis (https://ieeexplore.ieee.org/document/7991108) (https://ieeexplore.ieee.org/document/7991108)
- They show full key recovery from power traces

# Week 5
## Tasks completed
- Implemented a password-checking timing-based side-channel attack in Rust (with Estelle) (https://github.com/cps-vip/side-channel-attacks/tree/main/timing_attack_rust)
- Created and initialized the side-channel attack repository (https://github.com/cps-vip/side-channel-attacks)
## Results:
- Attack succeeded until delay <8ms
## Future work:
- Use statistical analysis to further reduce delay
- Potentially measure clock cycles

# Week 6
## Tasks completed
- Researched the AES-128 block cipher (structure, SubBytes, ShiftRows, MixColumns, AddRoundKey) (https://github.com/cps-vip/side-channel-attacks/tree/main/AES-128-CPA-Attack)
- Implemented a basic CPA (Correlation Power Analysis) toy model structure in Rust (with Estelle) 
## Details:
- Target operation: S-box output
- Leakage model: Hamming Weight
- Trace source: simulated
- num of traces: 500
- Correlation: Pearson correlation coefficient
## Results:
- Successfully recovers a known key from simulated traces (std. 1) 
## Next steps:
- Further develop timing attack
- Further define research goals and scope


