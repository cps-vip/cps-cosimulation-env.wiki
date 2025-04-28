[[Week 1|09/17/2023]]

## 09/20/2023
1. Created a wiki following the instruction on the pdf linked in the canvas page. 
2. Installed gridlab-d, HELICS, and cps-cosimulationenv
<img width="703" alt="Screenshot 2023-09-28 at 3 47 13 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/1b047ee1-1d40-4e39-a657-0aefe8dac2cd">
<img width="708" alt="Screenshot 2023-09-28 at 2 58 08 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/1d98e529-be8b-4528-93b2-06e0105ca28f">

3. Made an error by cloning all three repositories separately, instead of following the instructions on the cps-cosimulation-env to stay in that repository.
4. Installed nix

## 09/21/2023
1. We divided our group into two subgroups: Sensing and Integrating ROS with HELICS
2. Did research over the weekend about sensing materials on the robots and what could help make the robot better.



[[Week 2|09/24/2023]]

## 09/28/2023

1. I tried to run the shell for the example which was shown in the class but kept getting the error below
<img width="1335" alt="Screenshot 2023-10-03 at 5 08 14 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/042cfd98-d133-42bd-b0c8-063ae6575f84">
2. Created the conference template on overleaf for the midterm paper
https://www.overleaf.com/7763997931rbvkzgfmhsng
3. Create the IPR Presentation on Google Slides
https://docs.google.com/presentation/d/1RdfrMkKp7M0g7XYb9GShKNSdWlxCu090HM3dekeRYrk/edit?usp=sharing
4. Created a shared research doc to document, collaborate and share thoughts within the group
https://docs.google.com/document/d/1vUHT9XwADFZxCfK7lMaYlcHBuzMqFm49LTq8F0QHT9Q/edit?usp=sharing



## 09/29/2023 
1. The ROS/HELICS subteam members on friday to discuss a roadmap for the remainder of the semester and discuss on the difficulty of the brachiating robot. In this meeting we decided to change our focus from the brachiating robot to the UGV robot. We also came up with a couple of questions to ask the instructors regarding the development of the robot and how it would interact with HELICS. 
https://ieeexplore.ieee.org/document/7956250
2. We also decided to simulate a ROS Turtlebot with the help of Gazebo, but it is not compatible with MAC so we are trying to download an emulator to help with the mac users in our group.
3. Did research on sensing tools that are available to robots and how they interact with the Line Robot. All of this research is linked in the google docs pasted above. 

[[Week 3|10/01/2023]]

## 10/04/23
1. Worked on the IPR with the group to make sure that the presentation fit all of the requirements in the rubric.
2. Did independent research on my subgroup's subtask to develop a better knowledge on how we can use these sensors with the robot to make it more efficient. 
3. I watched ~2hours of this video on the basics on c++
https://www.youtube.com/watch?v=vLnPwxZdW4Y

[[Week 4|10/08/2023]]

## 10/12/2023
1. Worked on trying to find a common VM for the group to use and run ROS. We did not find a solution to this.
2. Started our research paper
https://www.overleaf.com/7763997931rbvkzgfmhsng

## 10/14/2023
1. Worked in class with our groups on our paper. We divided the group into their sections and what they would do in this research paper.
https://cdn.discordapp.com/attachments/1143368942639923312/1163958839268348004/Screenshot_2023-10-17_at_5.56.48_PM.png?ex=658211a4&is=656f9ca4&hm=269b7b215a28bffc2ea130763c75863b3ae91f0e07683d127f364890470ee32c&

[[Week 4|10/15/2023]]

## 10/17/2023
1. Met with the group to go over what each of us had in our research.
2. Discussed our research with the group and organized the paper a little more
https://docs.google.com/document/d/1_DBxcm6JhbefdVB7IRJYpBOHHIM0yq7N5bVzO3MCvfw/edit]

## 10/19/2023
1. I was having problems with quoting in overleaf, but got it fixed by talking to instructors
<img width="540" alt="Screenshot 2023-12-08 at 5 19 26 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/7f101aef-e71b-4af2-af9e-9751013f7d68">
. 
2. Stayed in class and went over bugs in gridlab-d code and tried to run simplegridlab-d example, but still did not work. 
3. Went through trouble trying to start google cloud while trying to set up a common VM, but did not have enough credits to keep it running.

[[Week 4|10/22/2023]]

## 10/24/2023
1. Tried troubleshooting the VNCviewer, but did not work so we ran the SSH shell to use the VM. We were not able to see the GUI due to the issues with VNC.

## 10/26/2023
1. Did extensive research into ROS2 and how we can use it in our project.
https://docs.google.com/document/d/106pOJ1IFnxWNJI_liCkaqqxCKaMXEOXBlofaf0nZfaA/edit

[[Week 5|10/29/2023]]

## 10/31/2023
1. I used this day to do some ROS tutorials on youtube to get some hands-on research. 
https://www.youtube.com/watch?v=Gg25GfA456o

## 11/02/2023
1. Divided our group again to do more research into different software packages.
HELICS - Safiy
GridLab-D - Rahil, and Raj.
ROS - Suraj and Isabella
Installing VnC on the server - Hussein

[[Week 6|11/5/2023]]

## 11/7/2023
1. We reviewed the rubric for our presentation and tried to gather some new information for next presentation
Presentation - "12/15 (Target Audience Calibration 3/5, Concept Clarity 4/5, Project Roadmap 5/5)
 
The presentation is much improved from the kickoff. Good Job!
 
The presentations biggest weakness was the intro/opening. The presentation became to technically focused too quickly, and skipped over important background like the overall objectives and how the revised plan meets those objectives. That being said, the students were clearly excited about their new concept so we were happy to see that. The concept clarity was much improved, as was the technical feasibility. The concept clarity should improve with additional class time background research. The team should now focus on micro technical demos to validate the approach and revising the intro before next presentation.
The team should seek to make more specific the tangible goals and milestones, with particular emphasis on integration of those tasks. This is particularly true for the ROS/HELICS interface team. A Gantt chart may help with this and/or consider further revising the listed objectives to find and state dependnecies in tasks."

## 11/9/2023
1. Went through documentation on ROS2 and Humble linked below. Decided to follow with Humble and not Rolling. 
https://github.com/ROBOTIS-GIT/turtlebot3/releases/tag/2.1.5

[[Week 7|11/12/2023]]

## 11/14/2023
1. Met with the group today to start a mock draft of our new presentation
2. Started an online crash course with ROS2
<img width="1465" alt="Screenshot 2023-12-07 at 10 17 41 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/8502887c-393d-460e-8ea3-c764954e26ed">

## 11/16/2023
1. Went through bugs in code with instructors and tried to come up with a alternative solution to the VNCviewer error.
2. Started our presentation
https://docs.google.com/presentation/d/1I_N87Nr7LH8UvbbR0zB2Erq3luHvZWur0h_-rJcflmg/edit?usp=sharing

[[Week 8|11/26/2023]]

## 11/28/2023
1. The team met today to work on the presentation and work on the outlines. We divided the work up even more and tried to get a more solid baseline for the presentation

## 11/30/2023
1. We presented our Presentation at class.

[[Week 9|12/04/2023]]

## 12/04/2023
1. We started our Final research paper
https://www.overleaf.com/7763997931rbvkzgfmhsng



[[Week 1|1/21/2024]]

## 1/22/2024
<img width="1062" alt="Screenshot 2024-01-29 at 5 41 56 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/c70b7c38-56e7-4c35-bd7b-0d0eb32f6340">
1. I tried to run ubuntu on my laptop but could not figure out how to actually run it. 

## 1/23/2024
1. Our group met up to talk about the kick off presentation - https://docs.google.com/presentation/d/1wfKMIMarJHZlLdrHP2mIvXGuAuns_ht-SCO553caG4s/edit?usp=sharing
2. The return members of our group put on a crash course for the new members to try and get them caught up. 
3. As a group, we are each planning to do the ROS2 course online. While we are doing this over the next three weeks we will decide our subtasks for this project. 

## 1/24/2024
1. Worked on the presentation individually and got it finalized
2. I also got the talker and listener to work on ubuntu. I figured out to use terminator on the GUI to run the scripts
<img width="1510" alt="Screenshot 2024-01-29 at 5 51 07 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/cdecd894-b7ab-456e-9973-ab7dbc6be562">
<img width="1509" alt="Screenshot 2024-01-29 at 5 52 53 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/ecaba003-238a-4b79-a740-739dafc68061">

## 1/25/2024
1. Presented virtually through discord.


[[Week 2|1/28/2024]]

## 1/30/2024
1. We met with our group to see where everyone is on the course.
2. During this session, we found out that the original crash course that we expected to do was paid. So we brainstormed and found some youtube videos that walks you through beginner modules.
https://youtu.be/Gg25GfA456o?si=o8kbAG6r1MAwmYbB

## 1/31/2024
1. I started the video tutorials, but then found it hard to follow along and was getting unexpected errors while trying to run $ brew install
<img width="963" alt="Screenshot 2024-02-08 at 5 53 37 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/e29f9ebd-9c56-425f-b016-a56f6f15d64a">

## 2/1/2024
1. During this class session I was trying to trouble shoot why brew commands were not working and why I could not get Xcode to work, but after discussing with a few group members I found out I was following the instructions for MacOS and not UBUNTU. 
2. We also decided as a group to start browsing through this new documentation linked below.
https://docs.ros.org/en/humble/Tutorials.html
3. The goal that we are trying to reach is to get to Beginner: Client libraries in the next two weeks and then from there we will divide into sub-groups within the team to cover more ground. 

## 2/3/2024
1. After figuring out that I was following the incorrect tutorials I started the Ubuntu tutorials. 
<img width="1512" alt="Screenshot 2024-02-04 at 8 00 14 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/c95c3ea4-c5f0-4187-85e7-1673f4dc5035">
2. I was able to install all the ROS2 packages onto the VNC server and play with the packages.

[[Week 3|2/4/2024]]

## 2/5/2024
1. While trying to play around with the Humble package I was getting unexpected errors in the VNC server. 
<img width="1512" alt="Screenshot 2024-02-04 at 8 01 50 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/e306be20-9c0d-40c3-bd35-9291f808017c">
2. I solved this by updating the packages and installing additional packages that were not included in the original download. 
3. I was also able to get TurtleBot running on the server as seen below. However, I am unable to get the bot to move itself using the keys. 
<img width="1512" alt="Screenshot 2024-02-05 at 8 28 44 AM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/302d8dda-69cb-4033-946d-943232487f3e">


## 2/6/2024
1. Our group did not meet this week over call and instead we updated the discord with our progress in the ROS2 course so far. 
2. I seem to be way behind than everyone else in my group so I spent this doing the using turtlesim, ros2, and rqt and understanding nodes and topics modules in the tutorial
3. In the screenshot below I learned how to use rqt on the command line in UBUNTU but the while trying to look up the plug ins I was not able to find the /spawn service for the turtlesim.
<img width="1512" alt="Screenshot 2024-02-12 at 10 09 13 AM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/8f3caa89-5d22-49b6-b123-3f983b2d6bb1">
. 

## 2/7/2024
1. I came back to the issue of not being able to find the /spawn service which shows the attributes that the turtlesim has. I looked at this forum and had a thought that I was running command line on the wrong window. I was supposed to be running the rqt command on the turtlesim_teleop_key.

![Screenshot 2024-02-12 at 7 40 09 PM](https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/11117030-0dbb-4408-9989-3257a3cb9550)
2. I was also having difficulty trying to understand the nodes and how they interact with each other, but after using rqt GUI functionality **attached below** it made it easier to grasp the concept. 
<img width="1512" alt="Screenshot 2024-02-12 at 10 13 04 AM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/baf493aa-35cd-4207-855e-53e3429bbd2e">

[[Week 4|2/11/2024]]

## 2/11/2024
1. This week I plan on finishing the CLI tools tutorial and learn more about the nodes in ROS2.
2. In the attached images below I was able to install colcon to set up a talker-listener node
<img width="1512" alt="Screenshot 2024-03-04 at 8 49 36 AM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/a7b0ff23-16a8-4835-ab90-fa3d04634a56">

<img width="1512" alt="Screenshot 2024-03-04 at 8 29 01 AM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/ee2aafc9-1a9c-47d1-8710-85be5f81055c">
3. TODO
- Finish up the Beginner Client Library tutorials. 
- Finalize what sub group I should be on. 
- Start talking about Midterm Research Paper.

## 2/13/2024
1. Since none of us finished the tutorials by the expected date, we are planning to finish and wrap up these tutorials by the end of the week. 
2. We started to talk about the midterm research paper and divide up the groups based on what everyone's interest in the group is. 

## 2/15/2024
1. In class today we had a group stand up where we all mentioned how far we have progressed and if we have are having any issues.
2. During this class we were given advice on how to split up our teams for the assignment. We changed our goals for the semester to make it more feasible and not too stressful on the group. 


[[Week 5|2/18/2024]]

## 2/19/24
1. Successfully set up Subscriber-Publisher in UBUNTU in the picture below.
<img width="1512" alt="Screenshot 2024-03-04 at 8 49 33 AM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/b32836f1-ad47-4932-9456-347a30ebd5ec">

TODO:
- Finish Midterm paper
- Finish ROS2 documentation
- Research TurtleBot3
- Start TurtleBot3 tutorial 
- Peer Eval

## 2/20/24
1. Started the midterm paper with the group and divided up each person's section
https://www.overleaf.com/read/nynhvjwkyzgq#a7b985
2. For this paper, Me and Joseph did the TurtleBot3 section.
3. Completed the VIP Peer Eval

## 2/22/24
1. I was not in class today. 
2. I was having troubles trying to start the TurtleBot3, but was having some troubles because it was using ROS Foxy which is an outdated version of ROS2 which we are not using.

[[Week 6|2/25/24]]

## 2/26/24
1. I was able to implement a publisher and subscriber method which can be used to mimic the talker-listener node model.
<img width="1512" alt="Screenshot 2024-03-04 at 4 00 08 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/7d85cc76-4019-4646-a842-a474133838a8">
<img width="1512" alt="Screenshot 2024-03-04 at 4 00 03 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/df0d0024-a7f8-4d54-b877-d2e59daef9b4">

2. While I was working on completing the Beginner CLI tools, but was running into some problems while trying to run colcon build. I have tried to check the CMake.txt file, but had no luck on figuring out why it would not complete the build. While running rosdep commands it showed that all the files were correct. 
<img width="1512" alt="Screenshot 2024-03-04 at 4 13 24 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/6c18e26a-6b03-4449-bb16-2ecaaf8708eb">


## 2/27/24 
1. At this team meeting we started the IPR1 presentation and divided up the groups into what tasks we chose for the midterm paper
2. For the presentation, I added TurtleBot3 slide and included a few pictures of the simulation. 

## 2/29/24
1. Presented IPR1 in class.

[[Week 7|3/3/24]]

## 3/5/24
1. At this team meeting we planned to skim through HELICS documentation to get a better feel for how the integration of ROS2 and HELICS would work. We focused on integrating these two systems. Our goal was to assess potential challenges and develop a preliminary strategy for the integration process, ensuring compatibility. 

## 3/6/24
<img width="1512" alt="Screenshot 2024-04-01 at 4 21 06 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/6183b31e-c547-49ab-bf3a-acf9dde0e4ae">
1. I kept getting this error message above while trying to open up GAZEBO on Ubuntu which shows that there is a malformed entry in one of the APT source lists. 
2. To fix this, I used - https://stackoverflow.com/questions/59291199/malformed-entry-1-in-list-file
I had to use the "sudo" function to remove the malformed file list which was not allowing me to delete the file originally. After successfully deleting the file I get a list of the new packages and then reinstalled VirtualBox. 

## 3/7/24
1. In this group meeting in class, I talked in my stand up on how I have started to run GAZEBO on UBUNTU. I mentioned how i was having problems trying to install the Gazebo packages so me and Joseph tried to debug this issue. 
2. During this group session, one of the group members who was working on integrating ROS and HELICS showed the group a demonstration of a publisher/subscriber "Hello, World!".
3. During this class session Will and Sam also gave brief seminar in Wireshark.


[[Week 8|3/10/24]]

## 3/12/24
1. Met with our group to talk about our subteam assignment of GAZEBO and the issues we were facing. At this time we were facing issues with finding documentation of GAZEBO since a lot of the documentation is out dated and the application itself does not have a lot of functionalities. 
2. Started to discuss about the ROS/HELICS integration and how we might get it to work. 

## 3/13/24 
1. Today was basically a solo work day on trying to get Gazebo to run and experiment with it. 
2. I installed GAZEBO using [this](https://classic.gazebosim.org/tutorials?tut=install_ubuntu) and tried to play around with it. 
3. I was having trouble with 'gz harmonic' 
<img width="1512" alt="Screenshot 2024-04-15 at 3 06 46 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/8d7bec81-6171-42dc-afa5-da168996cd09">

## 3/14/24
1. Did the weekly stand up meeting with the entire class and discussed on our setbacks with Gazebo and how we can overcome it. 
2. Found out the type of Gazebo that I was running was compatible with Ubunutu 22.04 and not the one I was running. 
3. I found tips [here](http://answers.gazebosim.org/question/28083/which-gazebo-versions-supported-for-ubuntu-2204jammy/) on how to debug this issues.

[[Week 9|3/24/24]]

## 3/26/24
1. The group met to talk about the progress that we have made so far in each our assignments. 
2. The integration group had huge updates on their part since they were able successfully integrate ROS and HELICS with a small code example.
3. From here the next step was to integrate GridLab-D and run the class example 

## 3/27/24
1. For my work day today, I decided to take a break from Gazebo nightmare and instead tried the ros-helics team's [tutorial](https://github.com/fizzyforever101/ros2-helics) on how to integrate the subscriber and publisher
2. I kept getting this error while running 'colcon build' and kept getting cannot find source file.
<img width="759" alt="Screenshot 2024-04-22 at 9 36 08 AM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/192a6158-0f43-4645-a171-f68a88403d00">
3. [This](https://stackoverflow.com/questions/43400453/cmake-cannot-find-source-file-add-executable) was the most information I could find online about the missing source file so I decided to call it a day since I would have to troubleshoot this with the ros-helics teams

## 3/28/24
1. I was not able to complete the [tutorial](https://docs.ros.org/en/humble/Tutorials/Beginner-Client-Libraries/Colcon-Tutorial.html) I was following because of the build error i kept getting. 
2. While troubleshooting with my group in class, I was able to check the directory manually if the file existed which it did. I think the problem I am having is that the tutorial is using the calling the wrong address which would explain the error. 
<img width="504" alt="Screenshot 2024-04-22 at 9 41 31 AM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/96851cca-88b1-4c15-b64e-92043d6b64ce">
3. During this time, our team also assessed each of our contributions and if we had any problems with the specific sub teams we all chose and if we wanted to change our tasks. Everyone seemed to like where they were so it was fine. 


[[Week 11|3/31/24]]

## 4/1/24
1. Our team had a mini hackathon today to demo the ROS-HELICS integration of the publisher and subscriber using the made from scratch code. During this session we all tried to run the script in our own VM and it was not working for me. 
<img width="747" alt="Screenshot 2024-04-22 at 4 20 40 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/62dfecad-d382-4eb8-9da6-7e3c785cc453">
2. This issue was resolved by using ' sudo make install ' instead of ' make install ' 

## 4/2/24
1. Since we met with our group the day before I used this day as my personal work day. 
2. Today I decided to take a step back from Ubuntu and Gazebo and do some more research into building a [robot](https://gazebosim.org/docs/garden/building_robot) in an SDF.
3. I also took a closer look into SDFs at this [GitHub](https://github.com/gazebosim/sdformat)

## 4/3/24
1. During this session we did our weekly stand up and at this session I talked about the lack of documentation on Gazebo. 
2. I also tried to get Gazebo to work and run a simple example below which ran a simulation where there were 3D objects in a plane and I was able to interact with them as seen below. 
<img width="1512" alt="Screenshot 2024-04-15 at 3 21 25 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/fc5dbcb2-cbec-495e-8dfe-c3076b89568e">

[[Week 12|4/7/24]]


## 4/8/24
1. I kept getting the error while trying to run colcon build from Sabina's repo. TO fix this error, i recloned the HELICS repo and then ran 'sudo make install' and then ran colcon build again which I was successful in doing. 


<img width="720" alt="Screenshot 2024-04-24 at 3 33 09 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/37836d3d-a45e-4c1c-800f-2290cc28045e">

2. After fixing that issue i was able to run Sabina's simple Hello World example successfully. 
<img width="747" alt="Screenshot 2024-04-22 at 4 20 40 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/bf1058cb-1a27-4aa0-b278-611a5ee6cb79">

<img width="727" alt="Screenshot 2024-04-24 at 3 36 04 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/124449845/2b506de1-404e-417f-b554-8804556600b2">

## 4/9/24
1. We had a brief subteam meeting to discuss progress in each of our select subteams. 
2. I also got some help debugging and understanding some of the code that Sabina used to create her Hello world application with the publisher and subscriber. 

## 4/10/24
1. Today was a brief meeting with the group in class where we talked about our progress again and checked in on if anyone needed help with their tasks.
2. This was a relatively short session so we decided to just postpone the task delegation to the next subteam meeting so we could get our affairs in order. 


[[Week 13|4/14/24]]

## 4/16/24
1. We had a brief discord session where the Gazebo subteam talked about their progress and what the future steps are to integrate ROS2 and Gazebo. 
2. We also briefly talked about the presentation and divided up the subsections into slides to start working on it. 

## 4/17/24
1. I worked on the [presentation].(https://docs.google.com/presentation/d/1aM4M4pZJlwo5GOHF-WE0dNjA1v5fH6Mi2wvGKIGDnaM/edit?usp=sharing)
2. For the presentation I worked on the Physical Environment slides specifically the environments, resources, setbacks faced, improvement and problem resolution, and future directions and goals. 

## 4/18/24
1. Presented IPR2 to the class on our progress so far and what the future steps are for the upcoming semester. 

[[Week 14|4/21/24]]

## 4/22/24
1. I decided to get a head start on our final [paper](https://www.overleaf.com/read/nynhvjwkyzgq#a7b985). 
2. For the final paper I shifted the images of the Gazebo simulations and research to the end along with the pictures that the other subteams had. 
3. I also worked on the updating the Gazebo section of the paper by adding and building upon information that our group put in the final presentation. 

## 4/23/24
1. I met with the group to go over the final paper one last time and made some finishing touches. 





# SPRING 25


## Week 1 (1/16-1/23) 
1. Medical leave with dean absence
## Week 2 (1/24-1/30)
### 1/24
1. Attended subteam meeting - going to work on setting up docker again.
2. Have to catch up with peer notebooks.
3. Working on the Physical environment subteam.

### 1/26
1. Spent some time reading through peers notebooks and past semester final presentation. 
2. Also took some time to redownload ros 2 and rerun docker. 
3. Getting up to date and setting up for the week.

## Week 3 (1/30 - 2/5) 

### 1/31
1. I redownloaded VNC Viewer and Docker to set up and run ROS 2 and Ignition for simulation. I encountered issues when trying to run sudo apt update, which did not let me set up my environment. I will trouble shoot into so I can run ROS2 locally.
<img width="1512" alt="Screenshot 2025-02-25 at 6 13 44 PM" src="https://github.com/user-attachments/assets/c7bda19a-2a24-4ce2-92bb-eefcc50cc85d" />

2. I also was able to run the GAZEBO simulation for the basic shapes sdf to get some refreshers from the semester I missed. 
<img width="1512" alt="Screenshot 2025-02-25 at 6 25 01 PM" src="https://github.com/user-attachments/assets/6ead8dc9-b663-473a-a702-778613e554b0" />

### 2/4
1. I spent most of the time researching SDFs and how to create my own world in Gazebo `http://sdformat.org/tutorials`
2. I was trying to create my own world but was running into gazebo installation problems, but after debugging I found out the Ubuntu repos do not have gazebo available after which I installed. 
<img width="1512" alt="Screenshot 2025-02-25 at 6 30 43 PM" src="https://github.com/user-attachments/assets/1bcc073d-adff-49af-8960-96301d9592f7" />
<img width="1512" alt="Screenshot 2025-02-25 at 6 35 40 PM" src="https://github.com/user-attachments/assets/757e0b36-e353-4ba6-b29c-f75eae6cc504" />

### 2/5
1. I spent most of my time trying to debug my gazebo booting issues. I keep getting a `Package 'gazbeo' has no installation candidate`. I think this is because I might be running a later version of Ubuntu or because I am using a old version of ROS 2. I am going to try to download ROS2 Humble again.
<img width="1512" alt="Screenshot 2025-02-25 at 8 48 08 PM" src="https://github.com/user-attachments/assets/2b77625f-c40d-4ed6-a24b-b47f98a06726" />
2. I figured out that the issue was being caused by a missing GPG key for the OSRF repo. Ubuntu does not allow keys to be stored so i needed to manually add the correct key and associate it with the repo.

## Week 4 (2/6 - 2/12)

### 2/7 
1. We had our standup meeting this morning which was consistent of everyone talking about the work for the next week. 
2. Joseph and I tried to figure out the gazebo issues that I was running into on Ubuntu, but were not able to find out. I am going to make a stackoverflow post to figure this out. 
3. I also went through the github to see the updates that Safiy and Sabina made. 

### 2/9 
1. Cloned all of the GitHub repos to my Ubuntu VM
<img width="700" alt="Screenshot 2025-02-26 at 8 13 24 PM" src="https://github.com/user-attachments/assets/edfc9521-81d3-4499-a40f-19e0c581cce2" />
2. Planning on meeting with Safiy and Sabina to get their branches running on my laptop and possibly a demo of the integration which was worked on in the previous semester. 

## Week 5 (2/13 - 2/19)
### 2/13
1. I was able to attend the guest speaker lecture since my conflicting class got cancelled. 
### 2/14
1. During todays stand up meeting we discussed our updates and ideas for the midterm paper. We focused on what parts of the paper we needed to fix and remove. I wanted to change the ROS2 section because the information seemed redundant and outdated. 

### 2/16
1. I worked on the Midterm paper today. I went through and added Gazebo and Ubuntu issues into the paper and refined the ROS2 section and steps to install since I was going through a lot of issues to reinstall it on my mac this semester.

## Week 6 (2/20 - 2/26)
### 2/21 
1. We had our subteam meeting today where we went over progress and started distributing tasks for our upcoming presentation. I talked with Joseph about Docker issues and not being able to run the container on my laptop (maybe configuration issues) - more to diagnose. We also talked about NAV2 installations and how to set it up in Ubuntu. We also started plannign the topic structure for out fault detection component. 

### 2/22
1. I was able to successfully download and run the Docker container on my laptop. The next issue I have to deal with is working the ros_helics.gz files (has integration framework which connects ROS2 and HELICS). My goal is to extract and test the contents within the Docker environment. This is also how I got Gazebo running. Still working through some issues with dependencies and paths. 
<img width="1512" alt="Screenshot 2025-04-24 at 00 20 21" src="https://github.com/user-attachments/assets/39903e77-c32a-4992-8fff-a3f73baba64b" />
2. I was able to build and launch the docker container which contains ROS2, HELICS, NAV2.
![Screenshot 2025-04-24 at 01 32 28](https://github.com/user-attachments/assets/9df1ab04-986f-4467-8fea-ced86a0d4bb7)

### 2/23
1. I mainly used today to work on the slides for the midterm presentation. 
2. Attached below are the screenshots of the slides that i worked on - Physical Environments and Next steps
3. I was not able to make as much progress as I hoped to regarding SDFs and creating a custom SDF to test robots in a simulation, but will try to have a demo before the final presentation 

<img width="461" alt="Screenshot 2025-04-24 at 01 35 55" src="https://github.com/user-attachments/assets/04ff2c24-3531-4040-acb1-f5130fb25209" />

<img width="482" alt="Screenshot 2025-04-24 at 01 35 42" src="https://github.com/user-attachments/assets/282b36cb-ceef-41ff-9731-8b85f931e2cb" />

## Week 7 (2/27 - 3/5)
### 2/27
1. We presented out midterm presentation today and it was my first day back in class after my surgery.
2. We got some feedback about the order of our slides and how the mission statement was supposed to be in the beginning not in the middle of the deck.
3. Will also gave us helpful notes and tips on new ideas (SROS and NAV2 integration) into the docker image. 

### 2/28
1. Not a lot of people showed up for the subteam meeting since we were mainly working on the slides and midterm paper. 
2. We gave updates over discord and i scheduled some time with Joseph to figure out the docker issues that i was having. 
3. Planning on meeting with Joseph in the next couple of days and do some more research about SDFs. 


### 3/4
1. I got some help from Joseph in debugging the issues i was running into while trying to run gazebo on my laptop.
2. We figured out the gazebo issue was a dependency issue and that the GAZEBO_MODEL_PATH variable did not exist so we had to add that. We also had to tweak the installation of ROS2 and a couple other packages to prevent version conflicts. 
<img width="922" alt="Screenshot 2025-04-24 at 14 14 28" src="https://github.com/user-attachments/assets/2efb1d3e-b275-46b7-a478-6d614e2a8b3a" />
3. The other issue that I was having was not having enough space on my laptop to download the image because I was running images from 2-3 years ago (CS 2110 and previous CPS images)
4. To fix this i ran ```bash docker system prune --all --volumes ``` to remove all the unused docker images and then pulled the image again which got it working

## Week 8 (3/6 - 3/13)
### 3/6
1. Met with Joseph again to prepare the NAV2 container for integration.
2. I reviewed Natalies notebook on NAV2 information and installation procedures.
3. Also documented notes on NAV2 documentation and tutorials here 
https://docs.google.com/document/d/1r32Ms777325XkXB4RCAaM5LcxMpUcukzDY6dZfuDoa8/edit?usp=sharing

### 3/9
1. Followed the steps at the link to install ROS2 and NAV https://docs.ros.org/
<img width="741" alt="Screenshot 2025-04-24 at 17 19 32" src="https://github.com/user-attachments/assets/48974a39-e102-4b2b-9d01-8de7c7494cb0" />
en/rolling/Installation/Ubuntu-Install-Debs.html
2. I was able to succesfully install ROS2 rolling onto the UBUNTU VM.
<img width="737" alt="Screenshot 2025-04-24 at 17 22 13" src="https://github.com/user-attachments/assets/99dc604f-7753-49a4-9eeb-2a99d75b7268" />
3. TODO:
- Run ROS2 Rolling and validate integration with GAZEBO
- Try to run NAV2 and validate
- Have some visuals and run programs to start building physical environment

## Week 9 (3/14 - 3/23)
SPRING BREAK

## Week 10 (3/24 – 4/2)

### 3/24
- Hit “unable to locate package ros-humble-navigation2” on Ubuntu  (noble)  
- Discovered our `/etc/apt/sources.list.d/ros2.list` was still pointing at **jammy** removed it and re-added the ROS 2 repo for **noble** over HTTP  
- Ran `sudo apt update` and confirmed no nav2 binaries exist for Rolling/Humble on noble
<img width="713" alt="Screenshot 2025-04-24 at 17 46 19" src="https://github.com/user-attachments/assets/44192c13-8338-43b2-8da3-355568ba7a47" />
<img width="726" alt="Screenshot 2025-04-24 at 17 46 39" src="https://github.com/user-attachments/assets/80569a23-4c4f-4b38-8523-0724950be3dd" />
a
### 3/26
- Switched to building Navigation2 from source in `~/nav2_ws/src/navigation2`  
- `colcon build` failed in `nav_2d_msgs` with **ModuleNotFoundError: em** → installed `python3-empy` system-wide, but our venv still couldn’t see it  
- Fixed venv permissions (`sudo chown -R $USER /software/venv`) and ran `pip install empy` inside the activated venv
<img width="730" alt="Screenshot 2025-04-24 at 17 46 56" src="https://github.com/user-attachments/assets/6fb4f715-7221-4d0b-b37e-57c4e318623c" />

### 3/29
- Next error: **ModuleNotFoundError: lark** from `rosidl_parser`  
- Installed `lark-parser` into the venv via `sudo /software/venv/bin/pip install lark-parser`  
- Re-ran `colcon build --symlink-install`, nav2 packages generated correctly this time

## Week 11 (4/3 - 4/9)
### 4/4 
TODO
- Parameterize simulation setup (spawn poses, model scales, launch arguments)  
- Automate orchestration & fault injection scheduling  
- Develop visualization & telemetry dashboard  
- Integrate user control interfaces 
- Scale to additional federates and robotic agents  
- Finalize documentation, tutorials, and FAQs  
- Plan next-semester roadmap and assign milestones  

### 4/11
1. Joseph shared our recent progress during the subteam meeting on Discord. He linked the repository we've been using to adjust the VM to the package page, so the documentation is now visible and up to date. The README.md from the repo syncs directly to the container page here: https://github.com/cps-vip/helics-dockerfiles/pkgs/container/cps-vip-vm. I’m planning to open a new branch soon to start exploring HELICS-GLD syncing.

### 4/12
1. Started working on the slides for the final presentation. 
2. Start to update slides with SDF and Physical Environment information.

### 4/13
1. Wrapped up editing my VIP presentation slides and added audio to the slides since I wont be able to make it. 
<img width="477" alt="Screenshot 2025-04-24 at 18 00 27" src="https://github.com/user-attachments/assets/add74d4c-0bdc-4e48-b9a6-2c449f9acd83" />
<img width="467" alt="Screenshot 2025-04-24 at 18 00 44" src="https://github.com/user-attachments/assets/f9171ae4-6f4b-44cf-8b47-945ccade4c11" />


### 4/15
1. Submitted the final slide deck to canvas


## Week 12 (4/17 - 4/24)

### 4/17
1. I was not able to attend the presentation due to a test in another class at the same time, but received feedback from Physical Environment team.
** Implement automated health-check scripts for federates  
** Add a telemetry dashboard for real-time monitoring  
** Expand logging to include QoS acknowledgments  

### 4/18
1. Decided to not postpone meeting as the only progress we needed to work on our final paper. 
2. Began drafting the Past, Current, and Future progress sections in our document template. 
3. Scheduled a sync with Physical Environment team to coordinate future semester tasks.

### 4/24
1. Submitted FINAL PAPER!





