# Week 1 (1/14-1/20)

**1/19/2024:** To get up to speed with the ROS-HELICS sub-team, I worked on installing and running the ROS2 Docker Image at https://hub.docker.com/r/tiryoh/ros2-desktop-vnc. Since I am using a M2 Pro chip MacBook on ARM architecture, I tried to install a specific tag with these commands.

```
docker pull tiryoh/ros2-desktop-vnc:humble-20240114T0416

docker run -p 6080:80 --security-opt seccomp=unconfined --shm-size=512m tiryoh/ros2-desktop-vnc:humble-20240114T0416
```

Inside the Ubuntu server, I went to the ROS 2 Humble installation guide for Ubuntu (Debian packages) found here: https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debians.html

At the end of the demo, I was able to get the following talker/listener pair to run inside the Ubuntu image.

<img width="1920" alt="Screenshot 2024-01-28 at 3 51 31 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/c5189c35-51a3-4692-a7f1-eebb7c7a96ce">

I'm hopeful that this is correct and will be able to verify when we start working in ROS2 for our project.

# Week 2 (1/21 - 1/27)

**1/23/2024:** The team met Tuesday to prepare for our kickoff presentation. I was assigned to talk about our proposed solution of using line-inspection robots to collect data and make repairs to parts of power grids. I found these two resources from the sub-team helpful in understanding the project at this phase and used them to develop slides and collect graphics.

Fall 2023 Midterm Research Paper: https://drive.google.com/file/d/1Xx9eKL_qrykQch-r0lwdZmC3rKyrWP0P/view?usp=sharing

Fall 2023 Final Presentation: https://docs.google.com/presentation/d/1I_N87Nr7LH8UvbbR0zB2Erq3luHvZWur0h_-rJcflmg/edit?usp=sharing

**1/25/2024:** On Thursday, I presented the slide talking about our solution and the team discussed the steps we would take this semester to progress.

<img width="864" alt="Screenshot 2024-01-28 at 3 57 18 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/0d22e789-2c3b-47f5-912d-8f44004e2412">


# Week 3 (1/28 - 2/3)

**1/30/2024:** The team met Tuesday to discuss our plans for becoming trained in ROS2. We learned that our original planned online course is behind a paywall, so we looked and talked about alternative plans. We came up with several crash course videos to follow, as well as official ROS documentation in Humble to follow. I will be working on the ROS documentation first, then follow crash courses next week.

**2/1/2024:** Today was a work session in class, so I got started with the CLI tools documentation for Humble at this link: https://docs.ros.org/en/humble/Tutorials/Beginner-CLI-Tools.html

It looks like the Ubuntu image keeps the ROS environment active by saving the shells state - the first two commands to setup the environment did not work, but ```printing | grep -i ROS``` gives the correct results.

<img width="434" alt="Screenshot 2024-02-01 at 3 49 51 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/07256c7d-3386-41a3-a8f9-7b512ab0a6cd">

I read through additional documentation for choosing a ROS_DOMAIN_ID and settled on 0 for simplicity. I followed documentation to install TurtleSim and opened it successfully in Ubuntu.

<img width="1348" alt="Screenshot 2024-02-01 at 3 54 47 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/0ffa2321-53d7-42b5-aee7-b03358b81ea3">

Finally, I was able to install rqt to add GUI services and move and draw with one of the turtles, as well as spawn a second one in.

<img width="1048" alt="Screenshot 2024-02-01 at 4 04 03 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/2a852745-eed7-44bd-ba35-8ec866e84435">

# Week 4 (2/4 - 2/10)

**2/6/2024** The team elected to send status messages by Discord and did not meet as normal due to a member's emergency. I took time today to continue through ROS2 documentation. I completed documentation on nodes, topics, and services, from the above Humble documentation set. Notably, I was able to find the data publishing rate, which may be useful in terms of simulations and time steps.
![Screenshot 2024-02-06 at 4 01 08 PM](https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/bcc14718-c6ca-4774-aeb8-3a0e31db726e)

**2/7/2024** I was able to continue documentation and covered ROS2 parameters.
<img width="1352" alt="Screenshot 2024-02-07 at 7 42 00 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/876abfcd-f445-4e96-9669-61a11f40bb7b">

**2/8/2024** Today we presented during standup and I was able to get through the ROS2 actions tutorial with turtlebot, as well as run rqt_console to view warnings and messages from turtlebot's operations.
<img width="1352" alt="Screenshot 2024-02-08 at 4 02 57 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/e2b27bcd-d219-41a4-9f56-f544ee001344">

<img width="1352" alt="Screenshot 2024-02-08 at 4 12 07 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/122403630/27486a15-f51c-4292-9603-16e8d9e0386d">



