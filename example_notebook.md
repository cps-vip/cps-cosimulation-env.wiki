# Example Notebook 

This notebook is given as an example of the quality needed to get an A for a **2 credit hour** student. It has the following features (taken from the rubric):

- Average of 2-3 entries per week.
    - Each entry represents **2-3 hours of work *outside of class***
- Notebook content describes technical work in a way that is detailed and clear.
    - Notebook details should be sufficient to allow a new student to pick up exactly where the notebook leaves off without needing any resources *not referenced in your notebook*.
- Nearly every entry includes at least one supporting material.
    - Supporting material includes links, diagrams, and code blocks.
- Includes any important notes from any meetings (both in and out of class) that is relevant to current tasks/goals.

As mentioned, this notebook shows the quality we expect for a _2 credit hour_ student. 1 credit hour students are expected to 1-2 entries per week, while 3 credit hour students are expected to have 3 or more entries per week.

# Fall 20XX

## Week 1

### Entry 1

- First week of class. Went over some cyberphysical fundamentals.
- Went over Markdown Tutorial[https://github.com/adam-p/markdown-here/wiki/markdown-cheatsheet] and reviewed the [Notebook Editing Tips](https://github.com/cps-vip/cps-cosimulation-env/wiki/Notebook-Tips)
- One of the helpful things I learned was how to create code blocks w/ syntax highlighting:

```python
print("This is a Python code block!")
```

```C
#include <stdio.h>

int main() {
    printf("This is a C code block!\n\r");
}
```

- also went over [GitHub tutorial](https://docs.github.com/en/get-started/using-github/hello-world)

## Entry 2
- Went over [this Linux tutorial](https://ryanstutorials.net/linuxtutorial/).
    - Skipped over more advanced sections such as the ones on Vi, sed, and grep/regex
    - example of bash script that lists all zip files in Downloads and then deletes them

```bash
#!/bin/bash

ls ~/Downloads/*.zip
rm ~/Downloads/*.zip
```

## Week 2

### Entry 1

- Went over the different teams.
    - ROS/HELICs - robotics hardware and software
    - Device Modeling
    - Device Security
- The Device Security team sounds like the most interesting to me.
- One of the subtasks for the Device Security team is to create an RO PUF on an FPGA.
- Spent some time researching FPGAs:

#### FPGA Notes
- reconfigurable hardware 
- can be configured to implement any digital circuit.
- Programmed using HDL (hardware description languages).
- Faster and more efficient than a CPU, slower and less efficient than a specialized ASICs (Application Specific Integrated Circuits).
- Harder to program than a CPU, easier to implement than an ASIC design.
- Other advantages:
    - Flexibility, can be reprogrammed with bug fixes or updated requirements
    - High bandwidth, can process insane amount of data
    - Very precise timing control (on the order of nanoseconds)
- Use cases:
    - Networking
    - High Frequency Trading
    - Signal Processing
    - Prototyping ASICs
    - Security sensitive systems
    - Aerospace/Defense

### Entry 2
Did some research on RO PUFs:
- RO = Ring Oscillator
    - a loop containing an odd number of inverters
    - oscillates between `0` and `1` as fast as the transistors will allow
    - ![Diagram of a RO](images/example_notebook/image.png)
- PUF = Physical Unclonable Function
    - Uses variations in transistor speed/strength (caused by the manufacturing process) to produce random numbers
    - Random number can be used for device authentication
    - Can also be used for cryptographic key generation/storage
        - Can regenerate the same random key each time, so the need for storage is eliminated.

## Week 3

### Entry 1

- Got into Device Security team!
- Going to work on the FPGA PUF subtask
- It's a new team so we had a meeting to discuss goals and a plan

#### Long-term Goals: 

- Use an FPGA to generate/store AES key for robot.

#### Short-term Goals
- Learn how to write HDL
- Figure out what FPGA we want to use
- Obtain said FPGA
- Learn how to program said FPGA.

Did some research on FPGAs. Our budget is $150 for a couple of dev boards.
- [cmod a7-35t](https://www.digikey.com/en/products/detail/digilent-inc/410-328-35/6133793?gclsrc=aw.ds&gad_source=1&gad_campaignid=20243136172&gclid=CjwKCAjwyabTBhBFEiwAM3mNULVZbn1ADKSZOS5J4NqDeM8jzh5BMq0rXFv9bWzrMwHoUe6UTajDhhoClpgQAvD_BwE) ($99)
- [Cyclone IV E FPGA DE0-Nano](https://www.digikey.com/en/products/detail/terasic-inc/P0082/2625112?gclsrc=aw.ds&gad_source=1&gad_campaignid=20243136172&gclid=CjwKCAjwyabTBhBFEiwAM3mNULcThaFU20BbrPQyN1MKkEr89NKqw1h6y4hpAxWED1yi16cfmme3MxoCkKYQAvD_BwE) ($119)
- [The Go Board](https://nandland.com/the-go-board/)

### Entry 2

- Did some a [tutorial on verilog](https://chipverify.com/tutorials/verilog)
    - Learned about Modules, ports, and how to instantiate modules w/ ports.
    - learned different data types like the `integer`, `wire`, `reg`, and vectors (`reg vector [15:0]`)

## Week 4

### Entry 1

- Discussed about which FPGA we wanted to chose. Decided to do the Xilinx one (the cmod a7), since it looks like the easiest to use.
- Continued verilog tutorial
    - Learned about arrays, always blocks, and assign statements

    ```verilog
    wire signal1;
    reg reg1;
    reg [15:0] vector1;

    // assign statement
    assign signal1 = in0 & in1;

    //always block
    always @posedge(clk) begin
        if (rst) begin
            reg1 <= 1'b0;
            vector1 <= 16'hFF;
        end 
        else begin
            reg1 <=signal1;
            vector1 <= vector1 - signal1;
        end
    end
    ```

### Entry 2
- Told instructor about ordering cmod A7s in class today
- Started running simulations using [eda playground](https://www.edaplayground.com/).
- Installed Vivado (version 2026.1), which is the tool used to develop for and program the cmod A7. ([Vivado Download Link][https://www.amd.com/en/support/downloads/adaptive-socs-and-fpgas/development-tools/2026-1.html])

## Week 5-8
(Skipping for brevity. Of course, student notebooks are expected to have entries for each week.)

## Week 8

### Entry 1

- Received FPGA boards
- created and ran a ["hello world" demo](https://github.com/Digilent/Cmod-A7) where we blinked an LED for 1 second on 1 second off. (Normally this would link to the student's github repo for their demo).

### Entry 2

- Planned out the architecture.

#### Plan:
- ROs will be placed within a design that contains a RO controller, a UART module, and a microblaze CPU
- RO controller will be in charge of turning RO off and on and counting oscillations
- Microblaze CPU will run C code that will be in charge of processing commands calculating the frequency of the ROs, and sending data to UART module
- UART will receive commands for CPU to process and send data from the CPU to the pi.

[Insert diagram of architecture here]

#### Assignments:
Sam: Working on Pi program to receive UART data from FPGA
Will: Working on Hardware design
Me: Working on Software control software to run on Microblaze CPU 

## Week 9-12

(Skipping for brevity)

## Week 13

### Entry 1
- realized flaw in our design. The AES key is sent over plain text to the Pi. We need to instead send it over an encrypted channel to prevent potential wire snooping.

## Week 14

## Week 15

