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

**2/1/2024:** 



