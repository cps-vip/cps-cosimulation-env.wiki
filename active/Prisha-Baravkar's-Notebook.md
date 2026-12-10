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

## Week 3

### Entry 1
This week, we did not have a full group meeting as our instructors were out for a conference. However, the device security subteam did meet up to discuss roles and split the tasks for the slides. I worked with Estelle on researching and completing the Kickoff slides for PUFs, as this is the project we will be working on together for the rest of the semester. 

Estelle has been working on this VIP in the previous semester, so they guided me to some great resources to catch up on the progress so far. In my slides, I included a short introduction to PUFs, key advantages and potential challenges that we might face, as listed below. Estelle prepared the long and short term goals, as well as subteam tasks. 

Introduction: A PUF is a physical object that provides a unique identifier, equivalent to a digital fingerprint, as the output of a challenge-response mechanism. It uses microscopic variations in a chip that occur during manufacturing (which are fully random and uncontrollable) to produce a response. Used in device security to prevent cloning, and provide extremely high accuracy for chip authentication. 

Advantages: 
* Compared to cryptographic keys which are vulnerable to extraction, PUFs are not stored in memory, so cannot be stolen or extracted. 
* Unclonable to even the manufacturer so no issues with data leaks, copies and reprogramming as the PUF response is totally random.  
* Fully tamper resistant as probing or delayering a chip will alter its microstructure, and effectively change the PUF response. 

Potential Challenges: 
* Noise – PUF responses can be affected by environmental factors (temperature, aging, etc) so the same challenge can only guarantee a response which is 95% identical (unusable as a key). Needs error-correction. 
* Limited control – fully ‘random’ PUF responses may be subject to systemic bias or little variation, which can produce correlated responses across chips. 

## Week 4

### Entry 1

This week we had our Kickoff presentations, and I met Estelle who I will be working with on the PUFs. The presentation went very well overall, and I feel that we covered all the necessary content in an organized and efficient manner. To improve, one of the pieces of feedback we received was to make our slides less dense in terms of information. For the rest of the week, I plan to research more about RO-PUFs (since those are the type we will be using) and also read up on what the team has accomplished so far. 

Our long-term goals are: 
- Implement PUF-Based Device Authentication. Use SRAM PUF responses to uniquely identify grid devices and provide a hardware-rooted trust anchor.
- Develop Secure PUF Key Generation Mechanisms. Generate cryptographic keys from PUF outputs using helper data and error correction, without storing keys externally.
- Evaluate PUF Reliability and Security Against Physical Attacks. Test stability under environmental variation and assess vulnerability to side-channel and fault-injection attacks.

And our current short-term goals are: 
- Build working knowledge of SRAM PUFs. — the reliability metrics, the fuzzy extractor construction, and BCH parameters as a design tool.
- Reproduce the existing analysis pipeline — recover their stability, error-rate and BCH results from the archived data and scripts.
- Independently validate the findings — rederive the metrics from scratch, check parser correctness and statistical assumptions

The Kickoff slides for the Device Security subteam are attached here: 

[Copy of Device Security Kickoff Presentation.pptx.pdf](https://github.com/user-attachments/files/32620887/Copy.of.Device.Security.Kickoff.Presentation.pptx.pdf)

## Week 5

### Entry 1

This week, I focused on short-term goal 1: building a working knowledge of SRAM PUFs, and also connecting with Estelle to find a suitable time for us to experiment with the physical devices. For my research, I focused on understanding the foundational concepts of PUFs and fuzzy extractors first and then tried to explore RO-PUFs. Mainly, I was looking into why we switched to RO-PUFs, and what the potential benefits of that could be. Following is the document I made containing my research. 

[SRAM_PUFs_Reliability_Fuzzy_Extractors_BCH.pdf](https://github.com/user-attachments/files/32928304/SRAM_PUFs_Reliability_Fuzzy_Extractors_BCH.pdf)

## Week 6 

### Entry 1 

This week, I read through one of the research papers sent by our instructor (Hayden) and looked further into PUFs in general, specifically RO PUFs. Following are the notes I made based on my readings: 

Problem
* Chips need secret keys, which are usually stored in fuses or EEPROM.
* A stored key is always sitting there, so an attacker can physically read it.
* Protecting it needs expensive tamper-sensing hardware.

Idea
* PUF (Physical Unclonable Function): get the key from random manufacturing differences in the chip instead of storing it.
* Every chip is slightly different, so its PUF output is unique, unpredictable and uncloneable.
* The key only exists while the chip is on. There’s nothing stored to steal.

Ring Oscillator (RO) PUF
* Build many identical ring oscillators. Each one runs at a slightly different speed due to manufacturing.
* To make a bit, compare two oscillators: A faster than B gives 1, otherwise 0.
* It’s easy to build on an FPGA, with no careful layout needed.
* Use each oscillator once to keep bits independent (256 oscillators → 128 bits).

Reliability fix: masking
* Heat or voltage changes can make close-speed pairs swap order, which flips the bit.
* Fix: out of every 8 pairs, keep only the one with the biggest speed gap.
* Save which pairs you picked (public info).

Key generation
Problem: PUF output is slightly noisy, but a crypto key must match exactly every time.

Setup (once): read the PUF and save an error-correcting syndrome (a hint for fixing flipped bits). It’s public, so it can be stored anywhere.
Every use: read the PUF, fix the flipped bits with the syndrome, then hash the result into a key.
For AES, use the hash directly as the key.
For RSA, use it as the seed for key generation.

Leakage: the syndrome leaks some bits, so generate extra.

BCH(127,64,21): 127 bits read, 64 bits stay secret.
It corrects up to 10 errors.

Results (15 FPGAs)
* Different chips: 46% of bits differ (ideal is 50%).
* Same chip at worst-case temperature and voltage: 0.48% of bits differ.
* Key regeneration fails less than 5×10⁻¹¹ of the time.

BOTTOM LINE: Random chip flaws give a fingerprint. Error correction makes it stable, and hashing turns it into a key that’s never stored.

My next planned step is to try and build a simple RO PUF in Verilog on an FPGA: 
1. Make 2 ring oscillators, then add counters and a comparator to get 1 bit.
2. Use (* keep *) / DONT_TOUCH so the tools don’t optimize the oscillator loops away.
3. Scale to about 16 pairs and read the bits over UART or LEDs.
4. Measure how stable the bits are on one board, and how different they are across two boards.
5. Stretch goal: add masking, simple error correction and a hash to get a stable key.

## Week 7 

### Entry 1

This week, Estelle and I will be meeting up after our VIP meeting to test out RO PUF implementation. The main idea is to build a ring-oscillator PUF on FPGA (Artix-7, Vivado) producing a unique, repeatable per-board response. Following is our implementation plan. 

Architecture:
N ROs → 2 muxes (challenge selects pair) → 2 counters → comparator → 1 response bit.
Repeat over non-overlapping pairs → multi-bit response → UART to PC.

Steps:
1. **Single RO**: 1 NAND + 4 inverters; keep loop from being optimized out.
2. **Counter**: count RO edges over fixed window (e.g. 10k sys-clk cycles @100 MHz).
3. **Array**: instantiate 32 ROs via `generate`.
4. **Select + compare**: muxes pick RO i/j; `resp = (cntA > cntB)`.
5. **Placement**: identical layout per RO via LOC/Pblock constraints.
6. **Readout**: UART to PC; log responses.
7. **Evaluation**: reliability (same board, 100+ runs), uniqueness (~50% inter-board HD), uniformity (~50% ones).

Code:

```verilog
module ro(input en, output out);
  (* DONT_TOUCH="true" *) wire [4:0] w;
  assign w[0] = en & w[4];
  assign w[1] = ~w[0];
  assign w[2] = ~w[1];
  assign w[3] = ~w[2];
  assign w[4] = ~w[3];
  assign out  = w[4];
endmodule

module ro_counter(input ro_clk, input rst, input en, output reg [31:0] cnt);
  always @(posedge ro_clk or posedge rst)
    if (rst) cnt <= 0;
    else if (en) cnt <= cnt + 1;
endmodule
```

```tcl
# constraints (.xdc)
set_property ALLOW_COMBINATORIAL_LOOPS TRUE [get_nets -hier *w*]
```

Milestones
- [ ] M1: read count from a single RO
- [ ] M2: 32-RO array + challenge/response working
- [ ] M3: placement constrained, UART logging
- [ ] M4: reliability/uniqueness/uniformity results

Risks:
- Synthesis removes loop → DONT_TOUCH + ALLOW_COMBINATORIAL_LOOPS
- Unstable bits (near-equal ROs) → majority vote / discard close pairs
- Temperature drift → test later
- Placement bias → constrain RO placement

## Week 8

### Entry 1

This week, we had midterm presentations where Estelle and I updated the rest of the team on our progress so far this semester, as well as our estimated timeline for the next few weeks. 

Progress on Kickoff Targets 
- #1 – Build working knowledge of PUFs

Status: Complete
Description: Learned RO PUF operation and the key metrics (reliability, uniqueness, uniformity). Defined scope → a working PUF on 1 board.
- #2 – Design an RO PUF for hardware-based device authentication

Status: In Progress
Description: Designed a 32-RO, 16-bit-response PUF in Verilog. Each RO uses an AND gate + 3 inverters.
Verified in simulation: ~54% uniqueness, 100% reliability (modeled variation only).
- #3 – Set up the implementation and analysis environment

Status: In Progress
Description: Vivado server access is set up. The design is retargeted to the PYNQ-Z1. A Python analysis script for reliability and uniqueness is ready for real board data.

Estimated Timeline
- Weeks 1–2 (Oct 21 – Nov 3): Vivado implementation
Run synthesis, implementation and bitstream generation
Verify the ROs are preserved and placement is symmetric
Add the processor-side interface to read responses via PYNQ/Python
- Week 3 (Nov 4 – 10): First hardware run
Load the design onto the PYNQ-Z1 and collect the first real fingerprints
Debug
- Weeks 4–5 (Nov 11 – 24): Reliability testing
Repeated reads on the same board, bit error rate
Identify unstable bits (majority voting / discarding marginal pairs)
- Week 6 (Nov 25 – Dec 1): Stretch goals
Basic error correction for stable key generation
Optional 2-board comparison if a second board is available
- Week 7 (Dec 2 – 8): Final report and demo

## Week 9

### Entry 1

This week, we were focusing on conducting more research and reading papers about RO PUFs. Further in the week, we will be testing out the new server (we had paused temporarily, due to technical issues with Vivado), and seeing how our simulated RO PUF works when implemented on Vivado. 

During my research, I read the following papers: 
- Mao, Z., Li, B., Peng, L., & Li, Y. (2024). Design and implementation of IDELAY-RO PUF in Xilinx ZYNQ PSoCs. IEICE Electronics Express, 21(6), 20240013. https://doi.org/10.1587/elex.21.20240013
- Ha, D. (2015). Improvement and implementation of configurable RO PUF. Jisuanji Gongcheng Yu Sheji. http://en.cnki.com.cn/Article_en/CJFDTotal-SJSJ201510016.htm

## Week 10

### Entry 1

This week, Estelle and I tried to run a simulation of our RO-PUF by connecting to the VIP Linux server, and running Vivado on it. I tried logging in to Vivado and managed to create the project there for the first time. However, even though I ran the simulation for 30+ mins, there was no apparent result except for “Running simulation” (as shown in the screenshot below). Therefore, for the rest of this week, we will be trying to decode our project files for Vivado to check what is going wrong.

![Vivado simulation stuck at 125 ns](images/week8-sim-stuck.png)

**Likely cause (to verify):** our RO is a combinational loop (NAND + inverters) with no delays. In behavioral simulation a zero-delay loop toggles forever within a single time step (infinite delta cycles). The simulator stays busy, but time never moves past the point where `en` goes high.

**Next steps for the rest of the week:**
- Go through our Vivado project files (testbench, `puf_sweep`, RO module) to confirm where the simulation is getting stuck.
- Add simulation-only delays to the RO (e.g. `assign #1 w[1] = ~w[0];` or an `` `ifdef SIM `` behavioral RO model). This gives ROs finite, slightly different frequencies.
- Use `run 10 us` instead of `run all`, so the simulation stops at a fixed time.
- Re-check the testbench setup so signals show up in the wave window.


## Week 11

### Entry 1

### Entry 1
This week, I reviewed the Verilog code that Estelle and I wrote last time, reading through each module to understand how an RO PUF works end to end. Each ring oscillator is a NAND + inverter loop that oscillates at a frequency set by tiny manufacturing differences in the FPGA's gates and routing. By counting each RO's edges and comparing pairs of ROs, we get response bits that should be unique to each board but repeatable on the same board.

I am still exploring Vivado. I'm working out how to set up and run more tests (testbenches, simulation run times, and reading the waveform output) and what each test tells us about the design. The code files are attached below.

**Instructor feedback:** Try to create a counter with a timer length (to measure frequency), and consider metastability.

**What this means for our design:**
- **Counter + timer window:** Instead of letting the RO counter run freely, gate it with a fixed timer driven by the system clock (e.g. 10,000 cycles at 100 MHz = 100 µs). The final count gives each RO's frequency: `f_RO = count / window_time`. Comparing these counts for two ROs gives a response bit.
- **Timer length tradeoff:** A longer window gives larger counts and more resolution between close ROs, but each response takes longer. We should try a few window lengths and see how stable the bits are.
- **Metastability:** The RO counter runs on the RO's own clock, which is asynchronous to the 100 MHz system clock. Reading or comparing the count directly in the system-clock domain can sample a changing value. Possible fixes:
  - Stop the RO (deassert `en`) at the end of the window, wait a few cycles, then read the count once it's stable.
  - Pass the enable/done signals through a 2-flip-flop synchronizer.
  - Optionally Gray-code the counter, so that only one bit changes per edge.

**Next steps:**
- Our `puf_core.v` already uses a fixed timer window (`WINDOW`) and a SETTLE state that stops the ROs before reading counts (to avoid metastability). Next: verify this in simulation and confirm counts are stable when read.
- Try different WINDOW lengths and compare count differences / bit stability.
- Consider adding a 2-FF synchronizer on the clear signal (it's async into the RO counters).

**Code files:**

*RTL*
- [ro.v](code/week11/ro.v) – one ring oscillator (AND + 3 inverters); has a sim model (`SIM`) and a LUT-primitive hardware version
- [ro_counter.v](code/week11/ro_counter.v) – counts rising edges of one RO
- [puf_core.v](code/week11/puf_core.v) – 32 ROs + counters + FSM (CLEAR → RUN for WINDOW cycles → SETTLE → compare)
- [puf_sweep.v](code/week11/puf_sweep.v) – runs all 16 challenges → 16-bit response
- [top_basys3.v](code/week11/top_basys3.v) – button → PUF → LEDs + UART output
- [uart_tx.v](code/week11/uart_tx.v) – 115200-baud UART transmitter

*Testbenches*
- [tb_puf.v](code/week11/tb_puf.v) – simulates one "board" for 10 runs (`+board=N`)
- [tb_top.v](code/week11/tb_top.v) – full-system sim, decodes UART output

*Constraints / scripts*
- [puf.xdc](code/week11/puf.xdc) – Basys 3 pins + RO settings
- [ro_only.xdc](code/week11/ro_only.xdc) – board-free build test (PYNQ-Z1 part)
- [ro_placement.tcl](code/week11/ro_placement.tcl) – locks each RO into one slice with identical layout
- [puf_analyze.py](code/week11/puf_analyze.py) – computes reliability, uniformity, uniqueness

## Week 12

### Entry 12

**Plan**
- Merge my simulated RO PUF work with Estelle's ZC702 hardware build into one final presentation.
- Explain the Vivado XSim results and check them against the design.
- Turn the ZC702 readout failure ("Debug hub core was not detected") into a concrete test plan.

**Steps**
1. Read through the ZC702 deck: 16 ROs (NAND + 4 inverters), 16-to-1 mux, ~5 ms count window at 200 MHz, VIO readout over JTAG. Bitstream builds and loads (startup status HIGH), but the VIO/debug hub is never detected, even in a minimal clock + counter + VIO design.
2. Checked my XSim output: response `0xE3E7` on 10/10 runs. Simulated time was 358,655 ns, which matches the design:
   - 1 challenge ≈ 4 (clear) + 200 (run) + 16 (settle) + ~3 (handshake) ≈ 223 cycles
   - 16 challenges × 223 cycles × 10 ns ≈ 35.7 µs per response
   - 10 runs ≈ 357 µs ✅
3. Compared the two designs. Main difference: placement. Theirs is left to Vivado. Mine puts each RO in one slice (AND + 3 inverters = 4 LUTs) and locks all 32 into a 4×8 grid with `ro_placement.tcl`.
4. Noted that both boards use the Zynq-7020 (ZC702: `xc7z020clg484-1`, PYNQ-Z1: `xc7z020clg400-1`), so the placement-locked core can move to the ZC702 by changing the part.
5. Wrote two small test designs for the readout problem (below).
6. Built a 6-slide combined deck in Google Slides: how RO PUFs work, the two implementations, evidence so far, placement, readout debug, next steps.

**Code**

*Test 1: is the board clock alive?* If the LED doesn't blink, the clock input is the problem (and the debug hub can't run without it).
```verilog
// clk_blink.v: ZC702 200 MHz differential SYSCLK -> ~0.75 Hz LED blink (untested)
module clk_blink (
    input  wire clk_p,   // SYSCLK_P (D18)
    input  wire clk_n,   // SYSCLK_N (C19)
    output wire led
);
    wire clk;
    IBUFDS #(.IOSTANDARD("LVDS_25")) u_ibuf (.I(clk_p), .IB(clk_n), .O(clk));

    reg [27:0] cnt = 28'd0;
    always @(posedge clk) cnt <= cnt + 1'b1;

    assign led = cnt[27];  // toggles every 2^27 cycles = ~0.67 s at 200 MHz
endmodule
```

*Test 2: read the response without the debug core.* Show 8 bits at a time on the user LEDs, with a DIP switch picking the byte.
```verilog
// led_readout.v: 16-bit PUF response on 8 LEDs (untested)
module led_readout (
    input  wire [15:0] resp,
    input  wire        sel,      // DIP switch: 0 = low byte, 1 = high byte
    output wire [7:0]  led
);
    assign led = sel ? resp[15:8] : resp[7:0];
endmodule
```

*Constraints for test 1* (clock pins from the ZC702 deck; LED pin still to look up in the ZC702 master XDC):
```tcl
set_property PACKAGE_PIN D18 [get_ports clk_p]
set_property PACKAGE_PIN C19 [get_ports clk_n]
set_property IOSTANDARD LVDS_25 [get_ports {clk_p clk_n}]
create_clock -period 5.000 -name sysclk [get_ports clk_p]
set_property PACKAGE_PIN <ZC702_LED_PIN> [get_ports led]   ;# TODO
set_property IOSTANDARD LVCMOS25 [get_ports led]            ;# check the bank voltage
```

*XSim settings that fixed the earlier simulation hang* (the SIM define switches in the behavioral RO model; without it, the zero-delay LUT loop never lets simulated time advance):
```tcl
set_property verilog_define SIM [get_filesets sim_1]
set_property xsim.simulate.runtime all [get_filesets sim_1]
```

**Milestones**
- [x] XSim results checked against the design timing (358.7 µs)
- [x] Hardware and simulation tracks compared, overlap found (same chip family)
- [x] Readout debug plan + test RTL written
- [x] Final presentation deck (6 slides) done
- [ ] Run test 1 (clock blink) on the ZC702
- [ ] Run test 2 (LED readout) if the VIO stays broken
- [ ] Run `ro_placement.tcl` through implementation, check the Device view
- [ ] Merge: placement-locked core + working readout on the board
- [ ] Collect 100+ responses, measure bit error rate, mask unstable pairs

**Risks**
- The cause of the readout failure is still unknown. "Clock not running" or "JTAG link broken" is a hypothesis, not confirmed.
- The placement script hasn't been run yet. Slice coordinates may need adjusting if the grid hits different slice types or non-logic columns.
- Simulated reliability and uniqueness use modeled variation (±3% per RO), not real silicon. Real reliability will be lower.
- Proper uniqueness numbers need 30+ boards, which we don't have.

Diagram of Ring Oscillator: 
![Ring oscillator: AND + 3 inverters](images/ro_bw.png)

*Figure: Ring oscillator with an AND enable gate and 3 inverters.*

