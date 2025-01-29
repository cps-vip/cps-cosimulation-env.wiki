## Week 1: First week

- January 9, 2025
    - First class period, learned about project overview and power grid

## Week 2: Subteam Assignment

- January 16, 2025 Chose ROS/HELICS subteam, spoke to Will and Sam
    - Discussed various architectures of robots and what problem we’re solving
    - Chose to go with robot that explores substation compound on “foot” instead of a transmission line traversal robot
        - Too difficult to deal with 100+ kV for now
    - Need to choose drivetrain, begin first order calcs, and start a design and mockup
        - Gravel outdoors → thick rubber tires, possibly inflatable but ideally not
        - Differential drive is simplest
        - 6 wheel rocker-bogie system robust but too complicated for now
        - 2WD w/ caster wheels is easiest; 4WD (coupled left/right wheels) is more robust but causes slip
        - Tank treads too difficult to source
        - Balancing robot not feasible for small bumps
    - Think about payload
        - Need consistent mechanical coupling, electrical, etc. bus for future payloads
        - Probably bolt circle, 12-24V cable, outdoor multipin data connection
        - Robotic arm potentially in future semesters but need to justify
        - Gimbaled camera for operator use and wide view lidar for obstacle detection. Potentially sensor fusion with camera and SLAM
    - Integration with ROS
        - Ideally we can connect robot’s rpi to ROS and get navigation working in a new environment and eventually close loop
    - Need to research previous work
        - Already read last year’s paper via discord
        - Look into any conceptual work and considerations for this robot
    
    
- January 17, 2025 First subteam meeting
    - Discussed team structure and introduced new members
    - Planned kickoff presentation and created slides. Copied old content
    - Worked with Sabina to create Gantt chart, requirements, project overview, etc. Gantt chart shown here.
     ![image](https://github.com/user-attachments/assets/34bf77ff-7e82-435c-bc34-d5d6cb72d590)

- January 19, 2025 ROS learning
    - Read ROS2 humble documentation and read through beginner tutorials
    - Installed ROS on PC using docker and a VNC server for GUI

## Week 3: Begin robot design
- January 21, 2025 Turtlebot and Calculations
  - Set up turtlebot3 environment on PC at home and installed Ubuntu 22.04 on raspberry pi
  - Still troubleshooting apt-install issues on pi but will run quickstart SLAM and Nav2 once operational
  - Nearly finished with first-order calculations on motor sizing. Found suspiciously cheap $15 motors on Amazon and beefy 50A motor controllers, but still fine-tuning the assumptions
  - Next task is beginning CAD work. Thinking of 3D printed pieces connected with aluminum extrusion and potentially plywood as prototype paneling material. Thinking of connecting motors to wheels with tensioned belts instead of directly driving the front/rear wheels as belts allow gear ratio adjustment and can preserve motors of a wheel becomes stuck etc.

- January 23, 2025 Kickoff presentation
  - Presented robot design slides
  - Spoke to Will about robot design, general plan and timeline
  - Started teaching Sabina some CAD
  - Wrapped up motor calculations for now

- January 24, 2025 Begin CAD
  - Taught Sabina more CAD and gave resources for learning Onshape (tootalltoby youtube playlist)
  - Creating rough blockout of robot, starting with wood(?) base to attach mounts onto
  - Need to consider drivetrain and belt tensioning mechanisms
  - Making mostly parametric but starting rough for now and refining soon

- Started motor mount
  - Chose 12V motor (seen in HBOM)
  - Sketched out motor mount dimensions, assigned to Sabina to prototype some 3D printed mounts to go on a 1/4" - 1/2" wooden board
  - Planning to design belt system
  - Need to find encoder and attach direct to a wheel on each side (left/right)

## Week 4: CAD Grind Begins

- January 28, 2025 Start motor mount
  - Gave Sabina crash course on Onshape and how to plan out and design a basic 12V motor mount
  - Researched keyed shafts and ANSI key specs on McMaster for BOM
![image](https://github.com/user-attachments/assets/37cf25a5-fd36-416b-a31b-69bd2b4170a4)
  - Modeled in simple D shaft coupled belt pulley for motor. Will update with keyed model and put on bearing-supported keyed shaft to allow multiple pulleys driven by single motor
  - Started assembly for robot design. Scale can change with belt size but working on motor mounts that we can screw into wooden plate
![image](https://github.com/user-attachments/assets/69582e14-7bdc-42fb-b6d3-79729f568b9c)
![image](https://github.com/user-attachments/assets/bc6c85d6-f58c-4289-99a9-50869094487c)

- January 29, 2025 Motor-side pulley system
  - Upgraded to dual pulley. Need to modify to be swappable with machined McMaster pulley
  - Created D shaft to shaft converter with captive nut set screw implementation
  - Added bearing for shaft support and created bearing mount to be mounted to base
![image](https://github.com/user-attachments/assets/532486e4-b1e8-42e8-a4aa-f64cceaaf3f0)
![image](https://github.com/user-attachments/assets/994bbb28-9cfd-4f4a-9716-9a1c3c5ad45b)
![image](https://github.com/user-attachments/assets/2a67b5e0-0525-4018-91ad-a063a1cb0bfe)




