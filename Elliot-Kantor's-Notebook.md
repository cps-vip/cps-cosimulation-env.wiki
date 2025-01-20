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

- January 19, 2025 ROS learning
    - Read ROS2 humble documentation and read through beginner tutorials
    - Installed ROS on PC using docker and a VNC server for GUI
