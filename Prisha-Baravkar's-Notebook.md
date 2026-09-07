# Fall 2026

## Week 1

### Entry 1
This was the first VIP meeting class, so we did introductions with the other members in the team and the instructors. From the intro slides, I learnt about the different teams in this project, such as Simulation and Analysis, ROS, and Device Security. I was particularly interested in device security, especially when related to side channel attacks and FPGAs. I completed the Welcome Quiz, and stated that my preference was to be on the Device Security team. 

Note: I am a 1 credit hour student, and will be completing one entry per week. 


## Week 2

### Entry 1
In our second group meeting, I was assigned to be on the Device Security team as requested. I researched more about the different possible tracks, and after consulting with one of our instructors (Hayden), I chose FPGA RO PUFs as my area of concentration for this project. I read some papers on the topic to better understand RO PUFs and their advantages compared to other security methods: 

- Kareem, H., & Dunaev, D. (2023). A robust architecture of ring oscillator PUF: Enhancing cryptographic security with configurability. Microelectronics Journal, 143, 106022. https://doi.org/10.1016/j.mejo.2023.106022
- 142 RO-based Physically Unclonable Function (PUF) - tiny tapeout. (2026, September 7). Quicker, Easier and Cheaper to Make Your Own Chip! https://tinytapeout.com/chips/tt07/tt_um_litneet64_ro_puf

RO PUFs are newly emerging in cybersecurity since they use the chip's microscopic physical distinctions to generate the output encryption key, making it extremely challenging to produce counterfeits of the device. Also, RO PUFs are being further developed to increase the number of bits in the output, which provides an impressive combination of output uniqueness, reliability and randomization ability. 

I also explored the Linux tutorial, and learned about commands such as pwd, cd, ls, echo, file and grep. 

```
prishab@Prishas-MacBook-Air-2 ~ % echo $SHELL
/bin/zsh

prishab@Prishas-MacBook-Air-2 ~ % pwd
/Users/prishab

prishab@Prishas-MacBook-Air-2 ~ % ls 
a.out				Music
Applications			path
Claude				Pictures
Desktop				Public
Documents			PythonWebScraperProject
Downloads			test.c		
Lab2ProjectileMotion.trk	verilog_project
Library				WebScraperProject
Movies

prishab@Prishas-MacBook-Air-2 ~ % file Desktop/ROPUFInfo.pdf
Desktop/ROPUFInfo.pdf: PDF document, version 1.7
```