# Fall 2026

## Week 1

### Entry 1

This week I attended my first VIP meeting on Thursday. My time mainly consisted of introducing myself and getting to know the VIP and its teams better. I learned that there are three main sub-teams in this project, Device Security, ROS/HELICS, and Device Modeling. After much contemplation and some research, I decided to join the ROS/HELICS team. I also completed the welcome quiz and sub-team quiz.

## Week 2

### Entry 2

This week I was finally able to meet the members of my sub-team, ROS/HELICS, and hash out logistics. We decided to meet every Friday at differing times depending on the week and also established a line of communication on Discord. We are beginning to work on our Kickoff Presentation. 

To inform myself about the sub-team, I also looked at the Spring 2026 Final Presentations. Some highlights include:
- Mission 1, Basic Simulation, and Mission 2, Physical Robot Navigation
- RPi and STM32 communication
- Kalman Filtering

I also worked on the Linux/Bash tutorial shown in the announcements this week to develop fundamental skills in this area. These are a few commands I used:

```
cd ~/Documents
pwd
ls -la
```
## Week 3

### Entry 3

This week we did not have an in-person class and instead had an extra week to work on our kick-off presentation. The ROS/HELICS sub team had their first meeting this week in order to discuss the Kick-Off presentation. I made my efforts to better understand where the team left off in its work.

In order to understand the sub team, I looked into the git-hub repos to understand their work. Some highlights include:
- The CAD model of the robot currently (PCB design has many remaining tasks to complete)
- The NAV2 GitHub repository
- The Robot PID controller repository (picture below)

<img width="958" height="742" alt="Screenshot 2026-09-17 at 4 22 50 AM" src="https://github.com/user-attachments/assets/06864fbc-f034-4ab2-b554-0a1aeebe701e" />

I decided to focus on PCB design in this sub team which involves designing, building, and testing the substation inspection robot. Some skills that I needed to improve in order to give my best on this sub team include C++, HELICS, ROS2, GridLAB-D, CAD, Electronics. To get further in improving my skills, I familiarized myself with the current CAD model and looked into each piece shown. Here is a picture of the full robot below:

<img width="1026" height="547" alt="Screenshot 2026-09-17 at 4 12 00 AM" src="https://github.com/user-attachments/assets/b495e0fd-f78c-4d3e-a4b3-edbce9e0f3f4" />

## Week 4

### Entry 4

This week, the ROS/HELICS team finished the kick-off presentation. We were supposed to have a meeting the next day, but due to scheduling conflicts, we decided to give offline updates instead. 

During class after the kick-off presentations, I was reminded of the fact that the robot might switch from an SM32 Microcontroller to an FPGA. To better grasp what this means, I researched the differences along with looking at the current design. This is some of what I did:
- Understood the largest difference between SM32 microcontrollers and FPGAs, the contrast between software-based sequential processing and hardware-based parallel processing
- Tried to identify which functions implemented by the SM32 could be implemented with the FPGA, these include encoder processing, sensor interfaces, and fault detection
- Looked at the current electronic stack to see how the current design fits an SM32 and to try to start thinking about how the design could be adapted for an FPGA

This is some of the current electronic stack:

<img width="869" height="581" alt="Screenshot 2026-09-24 at 6 15 24 AM" src="https://github.com/user-attachments/assets/ba0f65dd-6862-47ee-8a04-a54f8969a7ad" />

Outside of PCB design, I also decided to start learning Verilog due to the FPGA. I am currently learning using HDLBits.

https://hdlbits.01xz.net/wiki/Main_Page

## Week 5

### Entry 5

This week, the ROS/HELICS team began to iron down the tasks needed to be completed to make progress on the robot. We began to meet with our specific sub teams to understand what we needed to do to get started. 

During class, I was made aware that not too many changes are necessary to make to the design in regards to the switch from the STM32 to the FPGA because of a dev board that will be placed on the robot. However, the PCB team also realized that before we could make any significant changes to the robot design, we would have to look at the physical robot. We made plans to see this robot during the next class. 

The changes that need to made to the robot according to the previous team and some analysis are:
- Shaft cut to prevent overflow
- Reprint of the back wheels
- Shaft mount for the right motor
- Rewiring

Since I do not have any experience with CAD modeling, I made sure to watch tutorials for different designs to practice and hone my skills before the actual design changes are made after viewing the robot. I used Too Tall Toby's tutorials which were also recommended to Sabina previously. I began with the initial beginner design given in the first practice tutorial, before moving on to more advanced designs. 

<img width="1470" height="819" alt="Screenshot 2026-10-08 at 3 12 36 PM" src="https://github.com/user-attachments/assets/c9d56301-40bf-4a59-9586-1f9c8a24b64e" />

## Week 6

### Entry 6

This week, the ROS/HELICs team began to start completing the tasks that were ironed out. 

Specifically, the PCB team worked on scheduling a good time for a visit to the makerspace and more discussion. Due to the disturbance of fall break, there was a slight hindrance and therefore we were not able to meet before the VIP class this week. However, we have plans to meet Friday in order to start the 3d-printing. 

These are the changes that we will mainly focus on at the makerspaces:
- Shaft cut to prevent overflow
- Reprint of the back wheels
- Shaft mount for the right motor

This week I mainly continued to personally work on CAD modeling. I worked on furthering my skills. I started with beginner tutorials like I described last time, and am now moving on to more specific models. Currently, I am workin on a sheet model design. This is the work for it midway below. I spent quite a lot of time on this but I am having a few issues with it which required a lot of reconstructing on my end.

<img width="1469" height="822" alt="Screenshot 2026-10-06 at 1 12 47 AM" src="https://github.com/user-attachments/assets/4caee91f-841f-4f42-af24-a7277f8fac06" />

## Week 7

### Entry 7

This week, the PCB sub team was supposed to meet at a makerspace to complete the tasks ironed out previously. However, due to Txaber having a sickness we were unable to complete this. The PCB team specifically continued to work on scheduling a good time to meet and decided for either after the VIP meeting today or tomorrow. We hope to complete this as soon as possible because the hindrances are causing too much of a delay. 

The ROS/HELICs team in general completed the Midterm presentation slides. There was not too much work in this area due to a solid base from the Kick-off presentation slides. We just made sure to highlight which areas we are in progress of completing in accordance to our goals. 

Due to the fact that the PCB team could not properly meet this week, I decided to focus on learning Verilog through HDLBits. I also continued to focus on CAD modeling, but also felt that I had a solid understanding of OnShape by this point. Currently I am going through different activities in HDLBits. Due to my experience working with VHDL, this did not prove too difficult for me, there was just a manner of small syntax differences. 

This is some code I wrote early on in practice:

```
default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 
	wire a_b;
    wire c_d;
    wire a_b_c_d;
    assign a_b = (a & b);
    assign c_d = (c & d);
    assign a_b_c_d = (a_b | c_d);
    assign out = a_b_c_d;
    assign out_n = !(a_b_c_d);
endmodule
```


## Week 8

### Entry 8

This week, the PCB team visited the HIVE makerspace. At the HIVE makerspace, we identified that cutting the shaft was not really necessary and instead decided to move the placement of it on the robot. We decided to move it closer to the other one at the same distance from the edge to maintain symmetry and consistency. This did come with one slight problem though. Due to this change there was not as much space for the wires in between both pieces. We are considering designing better parts on the robot in order to hold the wiring better. This is a much more effective design for the robot in general as well. This is a picture of the changed robot:

<img width="539" height="645" alt="image" src="https://github.com/user-attachments/assets/d076c376-00d2-4336-987d-63673a04469d" />

Past that, we are on route to printing more parts of the robot and are considering more design directives. We have started and will start printing more of these parts in order to include them on the robot.

The ROS/HELICs team in general has worked on the Midterm Presentation for a considerable amount of time. We changed it to include the new progress made recently with the robot. The team has really kick-started its progress since we have been able to work with the physical robot.

## Week 9

### Entry 9

This week, I was very sick and was unable to start a lot of work on time. However, after getting better I completed a good amount of draft work for the System Verilog for the FPGA. This is supposed to work well together with what the other sub team is currently working on for the robot so I hope to edit my current drafts to be a better fit with what is occurring in their code. I specifically have to build FPGA logic to build an interface for the Quadrature Encoder and something for outputting information from the wheels. I began to slightly work on building the interface for the Quadrature Encoder, but I will continue to work on it to make it the best it can be. This is a snippet of my code below:

```
module encoders_top (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        enc0_a, enc0_b,
    input  logic        enc1_a, enc1_b,
 
    input  logic [4:0]  bus_addr,
    input  logic        bus_wr,
    input  logic [31:0] bus_wdata,
    output logic [31:0] bus_rdata
);
    logic [31:0] rdata0, rdata1;
    wire sel1 = bus_addr[4];
 
    encoder_if u_enc0 (.clk, .rst_n, .enc_a(enc0_a), .enc_b(enc0_b),
        .reg_addr(bus_addr[3:2]), .reg_wr(bus_wr && !sel1),
        .reg_wdata(bus_wdata), .reg_rdata(rdata0));
 
    encoder_if u_enc1 (.clk, .rst_n, .enc_a(enc1_a), .enc_b(enc1_b),
        .reg_addr(bus_addr[3:2]), .reg_wr(bus_wr && sel1),
        .reg_wdata(bus_wdata), .reg_rdata(rdata1));
 
    assign bus_rdata = sel1 ? rdata1 : rdata0;
endmodule
```

## Week 10

### Entry 10

This week, I continued to work on a draft for the System Verilog for the FPGA. I am currently trying to make my own version of everything that needs to be done so then when I compare it with Aditi's we can optimize together. Since I worked on the interface for the Quad Encoder earlier this week, I decided to continue by workin on the Quad filter. This is a snippet of my code below:

```
module quad_filter #(
    parameter CNT_W = 8
) (
    input  logic             clk,
    input  logic             rst_n,
    input  logic [CNT_W-1:0] threshold, 
    input  logic             din, 
    output logic             dout
);
    logic sync_ff1, sync_ff2;
    logic [CNT_W-1:0] cnt;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync_ff1 <= 1'b0;
            sync_ff2 <= 1'b0;
            cnt      <= '0;
            dout     <= 1'b0;
        end else begin
            sync_ff1 <= din;
            sync_ff2 <= sync_ff1;

            if (sync_ff2 == dout) begin
                cnt <= '0; 
            end else if (cnt >= threshold) begin
                dout <= sync_ff2;
                cnt  <= '0;
            end else begin
                cnt <= cnt + 1'b1;
            end
        end
    end
endmodule
```

The PCB team is also going to try to finish working on the physical aspect of the robot this week. We will be meeting during class and going to the makerspace to make the final changes. I also hope to work on the PCB soon as well.

## Week 11

### Entry 11

This week I continued to work on the Verilog on my own but this time I started to try it on Vivado. Since I do not have much experience working with Vivado, I wanted to get a good understanding of that first. In order to do that, I read through this tutorial given by AMD and tried to implement it myself. This is the link to the [tutorial](https://www.google.com/url?sa=t&source=web&rct=j&opi=89978449&url=https://www.amd.com/content/dam/amd/en/documents/university/vivado-teaching/hdl-design/2015x/Verilog/docs-pdf/Vivado_tutorial.pdf&ved=2ahUKEwiPkpT4n4OYAxUK4skDHa67LfoQFnoECB4QAQ&usg=AOvVaw2LT-EJOHqES83fwOn3pgD9). I also started some work on the Quad Decoder and a base Verilog version of that is below as well:

```
input  logic clk,
    input  logic rst_n,
    input  logic a,
    input  logic b,
    output logic step_up,
    output logic step_down,
    output logic err
);
    logic [1:0] prev;
    logic [3:0] code;
    assign code = {prev, a, b};
 
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prev      <= 2'b00;
            step_up   <= 1'b0;
            step_down <= 1'b0;
            err       <= 1'b0;
        end else begin
            prev      <= {a, b};
            step_up   <= 1'b0;
            step_down <= 1'b0;
            err       <= 1'b0;
            case (code)
                4'b0001, 4'b0111, 4'b1110, 4'b1000: step_up   <= 1'b1;
                4'b0010, 4'b1011, 4'b1101, 4'b0100: step_down <= 1'b1;
                4'b0011, 4'b0110, 4'b1100, 4'b1001: err       <= 1'b1;
                default: ;
            endcase
        end
    end
endmodule
```
We are also hoping to meet again this week to continue progress on the robot as well.

## Week 12

### Entry 12

This week, I started to work on the PWM side. I worked on four files in order to end on a good spot before next semester. The draft files should work like this:
- pwm_gen.sv is the core. It takes a signed duty value. A positive duty puts PWM on in1 with in2 low (forward), a negative duty puts PWM on in2 with in1 low (reverse), and zero sets both low (coast).
- motor_pwm_if.sv adds the registers and a watchdog around the core.
- motors_top.sv instantiates two channels: motor 0 at bytes 0x00–0x1F and motor 1 at 0x20–0x3F.

This is the register map per motor:
<img width="770" height="281" alt="image" src="https://github.com/user-attachments/assets/cf29b231-3241-43eb-b667-66dad1c12fe1" />

This is a small part of my PWM gen code below:
```
   wire               new_sign = duty[W-1];
    wire [W:0]         abs_full = new_sign ? (~{duty[W-1], duty} + 1'b1) : {1'b0, duty};
    wire [W-1:0]       new_mag  = (abs_full > {1'b0, eff_period}) ? eff_period : abs_full[W-1:0];

    wire at_end = (cnt >= eff_period - 1'b1);
    assign period_tick = enable && at_end;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt <= '0; mag_l <= '0; sign_l <= 1'b0;
            cur_sign <= 1'b0; have_dir <= 1'b0; dead_left <= '0;
        end else if (!enable) begin
            cnt <= '0; mag_l <= '0; sign_l <= 1'b0;
            have_dir <= 1'b0; dead_left <= '0;
        end else begin
            if (at_end) begin
                cnt <= '0;
                if (dead_left != 0) begin                    // still in dead time
                    mag_l     <= '0;
                    dead_left <= dead_left - 1'b1;
                end else if (new_mag != 0 && have_dir && (new_sign != cur_sign)
                             && deadtime != 0) begin         // reversal requested
                    mag_l     <= '0;
                    dead_left <= deadtime - 1'b1;
                    cur_sign  <= new_sign;
                end else begin                               // normal update
                    mag_l  <= new_mag;
                    sign_l <= new_sign;
                    if (new_mag != 0) begin
                        cur_sign <= new_sign;
                        have_dir <= 1'b1;
                    end
                end
            end else begin
                cnt <= cnt + 1'b1;
            end
        end
    end
```


