# Spring 2026

## Week 1
* Joined the Discord for the class
* Learned about what Cyber Physical Systems (CPS) are and more specifically the general overview of American power grids and the goals of the CPS VIP
* Explored the different teams and responsibilities of the CPS VIP and filled out the team form

## Week 2
* Learned about the breakdown for the power system cosimulation and the purpose of PyPower, ROS, Helics, and GridLab-D in regards in simulating everything.
* Joined the device security sub-team 
* Learned about device security tasks and expectations around Physical Unclonable Functions (PUFs), Side Channel Attacks, Disk Encryption, and Fault Injection.

## Week 3
* Met on Sunday, January 26th to work on slides
  * Started the basic outline of the goal and tasks for PUF slides 
  * Proposed sticking to the Red Team and Blue Team split would be helpful for the Kickoff Presentation
* Helped present PUF slides at the Kickoff Presentation on Thursday, January 29th
  * We were given feedback to make sure we focused on what we would actually be able to do in the class and considering realistic profiles for malicious actors.
* PUF Specific feedback dealt with a change in our immediate tasks:
  1. Find SRAM Chip with a dev board that can communicate with raspberry pi (This will ideally go onto the physical robot so we have a physical medium we can use to design our PUF algorithms
   2. Work on how to communicate with the SRAM Chip (This may take looking into various communication protocols like I2C)
   3. Do research on how to build a PUF from initialized memory of SRAM.

## Week 4
* Reached out to ROS/HELICS team about their SRAM Chip for the Robot, they currently run off of an ESP32
  * They did not have a set chip selected, so I decided to look at possible candidates myself
  * Base Requirement: The chip has to lack an internal power-on reset (POR) circuitry which would zero out memory and make a unique memory signature unobtainable.

* I Read the ROS/HELICS final presentation from 2025 to get the general hardware requirements Started looking into possible SRAM Chips for the Robot:
  * Microchip 23LCV1024 - 2.5 - 5V and generally slower than the next option; SPI interface (Raspberry Pi can accomplish this)
  * ESP-PSRAM64H - Generally higher performance and 3.3V; SPI Interface (Raspberry Pi can accomplish this)