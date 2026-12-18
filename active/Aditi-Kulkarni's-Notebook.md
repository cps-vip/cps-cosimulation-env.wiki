## Week 11

### Entry 21
**Goal:** Get the chassis rebuild closer to done so the robot can be tested with the new board.

* Spent the week on the physical robot with Txaber and Rishika.
* Done so far:
  * Added the McMaster wheels.
  * Designed new back wheels and the shells that go around them.
  * Prints and the new assembly are on their way.
  * Rewired the robot.
  * Printed supplemental shafts.
* Hardware status compared to the midterm (Entry 19):

| Item | Midterm | Now |
|---|---|---|
| McMaster wheels | Need to assemble | Added |
| Back wheels + shells | Not started | Designed, prints on the way |
| Shafts | Holder CAD done, needs printing | Supplemental shafts printed |
| Wiring | Needs tidying | Rewired, still needs reorganizing |
| PCB | Must be finished | First design review done, not printed yet |

* Still left on the chassis:
  * Remove unused parts.
  * Fix the remaining parts onto the board.
  * Build out the chassis (maybe add some design on it).
  * Reorganize the wiring.
  * Test on the robot.
* Why the wheel change matters for the software side:
  * The kinematics from Entry 13 depend on wheel radius r and track width L.
  * New wheels mean the placeholder values (r = 0.08 m, L = 0.40 m) definitely need to be remeasured.
  * The encoder count to distance conversion also depends on r:

```
distance per count = 2πr / 2400
example with placeholder r = 0.08 m:
2π(0.08) / 2400 = 0.503 / 2400 ≈ 0.21 mm per count
```

  * So even a few mm of error in r shows up as drift in odometry, which then feeds bad data into the EKF (Entry 12).
* PCB side:
  * First design review is done.
  * Motor drivers and buck converters are on the board.
  * Next is testing the circuit on a breadboard to validate it before printing.
  * Encoder section still needs to be finished and validated.
* Breadboard validation plan before printing:

| Check | What we're looking for |
|---|---|
| Buck converter output | Correct rail voltage under load, no big ripple |
| Motor driver | Responds to PWM, both directions work |
| Encoder inputs | Clean A/B edges at 3.3 V (pull ups to 3.3 V, not 5 V, per Entry 20) |
| Grounding | Common ground between battery, drivers, and the PYNQ-Z2 |

```mermaid
flowchart LR
  A["Breadboard test"] --> B["Finish encoder section"] --> C["Print PCB"] --> D["Mount on chassis"] --> E["Test on robot"]
```

### Entry 22
**Goal:** Wrap up the FPGA peripherals from Entry 20 and check them against the requirements.

* Both peripheral types from Entry 20 are now done in the PL.
* Quadrature encoder interface:
  * Filters noise and bounce before decoding.
  * Decodes at 2400 counts per wheel revolution (4x decoding of the 600 P/R encoder).
  * Keeps a signed count in a register the CPU can read.
* Motor PWM