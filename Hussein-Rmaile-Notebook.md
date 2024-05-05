# 8/24

* The first semester of a new project!
* Our goal is to build a CPS cosimulation of a powergrid in ROS/HELICS w/ gridlab-d.
* Filled out my subteam preference survey and my gitHub username survey for a future github invitation.

# 8/31

* Subteams were finalized in class. I am on the ROS/HELICS subteam, along with Rahil Vasa, Safiy Malik, Isabella Jemal, Suraj Shekar, and Raj Patel.
* Decided when our subteam meetings would be. Every Friday at 3:00pm we will meet to discuss project plans.

# 8/32

* Created a plan for starting research. We are going to research the basics of power grid maintenance as well as currently implemented maintenance solutions and solutions that have been considered but failed for whatever reason. Through the research of these ideas, we will see which one appears to have the most potential to make maintenance more cost efficient and effective, and present why we want to simulate that solution.

# 9/5

Met in library to choose a type of robot to propose as a solution. There were a few options:

* UAV:
  * Pros:
    * high vantage point
    * highly mobile
    * fast
  * Cons:
    * uses much more fuel
    * unnecessary level of mobility in many situations
    * can only do surveillance from high, not maintenance

* UGV:
  * Pros:
    * highly mobile
    * can do some maintenance itself in addition to sensing when maintenance is necessary
    * lower fuel usage than some other options
  * Cons:
    * cannot do all types of maintenance itself

* Brachiating Robot:
  * Pros:
    * Can do inspection and maintenance
    * Has close to ideal amount of mobility for the task
    * 2-in-1 robot
  * Cons:
    * Complex parts/machinery more likely to fail and harder to calibrate
    * Expensive

We chose a brachiating robot as our solution.

# 9/7

* Kickoff presentations

  * I identified required skills for our project, such as:
    * Modeling and Simulation:
      * Understanding of power systems, including transmission lines and power grid operations.
      * Proficiency in C++ for coding tasks related to HELICS software, as well as an openness to improving current skills levels as the project progresses.
      * Familiarity with version control systems such as GitHub for collaborative coding and documentation.
    * Cost Analysis:
      * Analytical skills to calculate and research labor costs for implementing robots in specific areas of the power grid, to ensure any proposed solutions can be feasibly implemented
    * Collaboration:
      * Effective documentation of research findings and proposed solutions, as well as implemented solutions.
      * Strong oral and verbal communication skills as a team when identifying problems and proposing solutions, and good communication when tracking progress and setting deadlines.


# 9/15

* Decided on research subteams. We split up into a sensing subteam and a ROS/HELICS subteam. I am on the sensing subteam along woth Rahil, Raj, and Suraj.

* My specific area of interest is the cost efficiency of different types of sensors. I will be finding out how energy intensive each sensor is, as well as how effective it is at improving the robot's required maintenance identification. After finding out these statistics, I will give different sensors an energy efficiency rating, so that the amount of value they add to the robot's inspection ability relative to the amount of energy consumption they have is considered, for more efficient energy usage in the robot.

# 9/21

* Ran HELICS demo in class.
* Was demoed how to run it, use it, what to type into terminal, common issues, etc.

# 9/29

* Changed direction of project
  * realized brachiating robot was a cool concept, but maybe not the most feasible solution
  * Line Inspection Robot:
    * Pros:
      * uses much less fuel
      * simpler parts/less complex mechanisms
    * Cons:
      * can't do much maintenance, mostly just inspection

# 10/4

Worked on IPR1 presentations
* Current Transformer Failures Slide
  * Significant increase in 230 kV and 400 kV Substation Current Transformer (CT) failures affecting Mexico grids
    * GRIDS ARE CRITICAL INFRASTRUCTURE defined by the government
    * Disruption of essential services, causing economic losses and public safety risks
  * Failures linked to environmental conditions: CTs are susceptible to corrosion, contamination, and insulation degradation due to environmental stress and partial discharges
  * Violent failures involve explosions and fires, causing extensive equipment damage
  * Solution: Line Inspection Robots monitor environmental factors (humidity, pollution, partial discharge), inspect seals, and collect data for maintenance to enhance CT resilience
* Roadmap Changes Slide
  * Specialized teams
    * We needed a more focused as well as efficient approach In the old organization, we just had 2 teams: Research and Coding 
    * We have a sensing subteam and a ROS/HELICS subteam
      * Each subteam has research and coding subtasks
  * Clarification of new roles
    * In these roles, we can define subtasks and objectives of each team, and how it ties together in the team as a whole
  * Final goal clarity
    * We will get a better perspective on what our final goal is, since we are researching while sharing our research with one another

# 10/3

* Studied Gridlab-D examples and also presented our research on ROS/HELICS as well as gridlab-D to each other.

* Got turtlebot simulation running
  *  https://drive.google.com/file/d/1Jw-3UQCub5xBX9W4nsl_s0jxCm7aVVn4/view?usp=sharing

# 10/5

* IPR1 presentation
  * Feedback: Our proposed solution and plan is much more thorough than the one we had in the kickoff presentation. While ambitious, it is a well made plan, and might take longer to execute, but will deliver a satisfactory MVP which the customers liked. Target audience calibration was also good, they really enjoyed hearing the Mexican power grid failures real world example and recommended we go more into detail about real world examples like that.

# 10/10 - 10/12

  * Compiled all of our research and findings for the midterm paper.
    * I've used latex for CS 3510 and 4510, but never learned how to do citations, Rahil gave us a guide
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/c2cfa332-1512-46f9-8259-14c8e8bb6943)

# 10/17

  * Delegated different sections of the midterm paper to different teammates depending on what work they mostly did (shown below):

Research topic: Being able to successfully model a line inspection robot, taking all factors (physical environment, structure, functionality) into consideration.

1. Executive Summary:
   - Giving a brief summary of the main findings and contributions of your research. -- Isabella

2. Introduction:
   - Introduction to your research topic, its significance, and the objectives of your study. Mention the research questions or hypotheses you aim to address. -- Rahil

3. Previous Work:
   - Background research relevant to your topic:
      o Case studies (Talk about Mexican case study, and 1 more) -- Hussein
      o HELICS rundown -- Safiya
      o GridLab-D rundown -- Isabella
      o ROS rundown -- Raj
      o Line inspection robot (Talk about the working, the reason we chose this particular robot, constraints faced by it, and its MVP -- Refer to slide 2 of IPR 1 presentation) -- Safiy

4. Research Sections:
   o ROS & HELICS simulation integration with Gazebo -- Safiya
   o Sensing Team:
      - Sensors on the robot & interaction (Lidar, IRs interaction with current transformer -- Refer to Slide 9 of IPR presentation) -- Suraj
      - Pros of using renewable energy on the robot, and how it can be implemented (solar, electromagnetic, etc...) -- Raj
      - Testing the model on lines with different voltages, and simulating damage on the robot -- Rahil
   o Future solutions to challenges in our MVP (refer back to slide 6 in IPR), and physical environment -- Hussein

5. Conclusion:
   - Roadmap (including Gantt chart) -- Rahil

6. References
   - Everyone include 2 citations down here. Make sure that one citation is an academic article.

# 10/24

Set up a VnC server to try as an option for mac users who can't currently run the simulations because M1 chip incompatability. SSH key wasn't working for everybody though, so we discussed possible alternatives and did some research into trouble shooting.

![Screenshot 2023-12-08 224759](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/eddaa80e-a123-4671-8a1b-22b67aabeb4b)

# 10/31

One alternative we found was installing the VnC server on google cloud, using Safiy's free credits. It worked, but it was very slow when trying to run turtlebot3 sims in ROS 2, and it wasn't a good long term solution anyhow since we had a limited number of credits.

* Turtlebot3 simulations: https://github.com/ROBOTIS-GIT/turtlebot3

# 11/7

We reassigned research to different members to be more efficient, being able to cover more breadth and having team members describe their research to the others during the next team meeting.
![Screenshot 2023-12-08 230306](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/286d545f-93be-4751-852a-3d520c4c00e5)

* I did research on VMs
    * Virtually access a more powerful machine
    * Your device essentially becomes a GUI, other machine you are accessing does computing and processing
    * Depending on the VM you choose/set up, many quirks and things specific to each one

* Running VNC on Google Cloud: https://stackoverflow.com/questions/31104226/installing-vncserver-on-google-cloud-computing-vm-ubuntu

# 11/14

Did more research as a group into simple ROS tutorials, as well as reading through code examples and documentation for ROS to gain more experienece.
* TurtleBot3 (ROS2 Humble): https://github.com/ROBOTIS-GIT/turtlebot3/releases/tag/2.1.5
* ROS Development Studio: https://www.theconstructsim.com/the-ros-development-studio-by-the-construct/

# 11/21

Thanksgiving Break

# 11/28

Discussed final presentation, and delegated sections
![Screenshot 2023-12-08 235612](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/28758df6-85fb-4635-9c37-5433e5ecc027)
![Screenshot 2023-12-08 235634](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/06fe391f-4ee4-484b-a82a-11208c63ea63)

Final presentation: https://docs.google.com/presentation/d/1I_N87Nr7LH8UvbbR0zB2Erq3luHvZWur0h_-rJcflmg/edit?usp=sharing

# 12/5

Split up final term paper sections:
![Screenshot 2023-12-08 235937](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/995f18fe-2340-452d-9620-8a72a6ec44aa)

My section:
![Gantt Chart](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/9b4ad8bb-3273-4c96-9580-0f23a373b570)

[Hussein_Final_Term_Paper_Section.docx](https://github.com/cps-vip/cps-cosimulation-env/files/13622736/Hussein_Final_Term_Paper_Section.docx)

# Spring 2024:

# Week 1:

## 1/11

* syllabus week
* first VIP meeting of the Spring 2024 semester
* met all of the new members
* discussed project with new members

# Week 2:

## 1/18

* Split into new members into the subteams based on their preferences from the survey, and met each of them and discussed the goal of the project with them
* Decided when our subteam meetings would be held
  * Every Tuesday from 3:30 - 4:20, since everybody should be free at that time since that is when the VIP meets on Thursdays
* our team is Quentin, Safiy, Joseph, Isabella, Suraj, and Sabina

* Docker container was created for running ROS/HELICs to avoid issues with macs/m2 chips, Will shared it with us today
  * https://github.com/Tiryoh/docker-ros2-desktop-vnc

## 1/19

* got the docker container installed and running using this command in terminal:
docker run -p 6080:80 --security-opt seccomp=unconfined --shm-size=512m tiryoh/ros2-desktop-vnc:humble

![building docker install](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/85cd5bb5-7724-46bb-a9d1-b3be2ffd0040)

![docker browser](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/5a6d32a2-6b59-4ace-ad7e-630ef7388b49)

# Week 3:

## 1/23

* Met to discuss kick-off presentation, as well as come up with our new plan for this semester based on how much we were able to accomplish last semester and the skills of the new members joining this semester

  * new member Sabina has some experience working with ROS from her summer 2023 internship, which is great

  * Created a new plan for this semester, taking some inspiration from the generalized plan made last semester for spring 2024
    * Gantt Chart of general plan made last semester (created by me for last semester's final presentation)

![Gantt Chart (final presentation)](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/aa5648fa-92ef-436d-b91b-cf67a1a661f8)

Full Notes from our meeting: https://docs.google.com/document/d/1YrfRtfqJ-8Sp38xcAWemr9T-_OnCfSPBzRrkhOjC2qM/edit

Section regarding our new plan:

Key Items from KickOff Rubric:

What is the big idea and why should you receive funding? 
• Preliminary Project Roadmap 
o What tasks are necessary to make progress?
Integrate ROS (Gazebo) and HELICS
Get working ROS Turtlebot with arm
Understand Gridlab-D simulation and how we can merge it with Gazebo
 o How do these tasks fit into the co-simulation use case?

 o How will you measure progress at the first check-in? 
	Weekly subteam meeting and tasks
• Which of your peers are helping with which tasks? 
	Subteams: 
Required Skills:
ROS - Course
C++ - Learn along with the course, most team members only need to know syntax

Do at least mention all subtasks briefly, even if you don’t think it is the most relevant to the audience.

Plan:
Take 3 weeks to complete the course and C++
Split into subteams:
Integrating ROS and HELICS
ROS prototype 
GridLab-D (Integrate with Device Modeling Team)

Week 4 to week 8 - Split into subteams
ROS/HELICS Integrations - How to get the federates in ROS/Gazebo and publish to the broker
ROS prototype - Remote controlled robot, have a moving
Gridlab-D - Research on how to integrate device modeling equipment into Gazebo

Week 8 to Week 10 -
Merge everything together - get a simulation running, rudimentary communication between cosimulations and try to parallel equipment in gazebo

* We also finalized assigned slides by writing names next to each slide title, with everybody getting 3 slides

Slides Assigned to Me:
* Required Skills
* Roadmap (Timeline)
* Measuring Progress

Finally, we decided we will take a 20 hour course on ROS over the next 3 weeks, to learn the basics and get more comfortable with C++
* https://www.theconstructsim.com/the-ros-development-studio-by-the-construct/

## 1/24

Worked on and completed my slides in the morning

Slide prep:
[Kickoff presentation slide prep.docx](https://github.com/cps-vip/cps-cosimulation-env/files/14118768/Kickoff.presentation.slide.prep.docx)
* took our loose plan decided yesterday and made a Gantt chart visual for it, also decided what the required skills would be based on our discussion yesterday but also just what would be necessary to accomplish our goal

Finished Slides:
* Required Skills

![Required Skills slide](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/1adf6418-05a8-41fb-851b-403016e788ae)

* Roadmap (Timeline)

![Roadmap (Timeline) slide](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/054a94dd-5646-4e25-8fc6-c431f180ce3b)
[Spring Semester Plan Gantt Chart.xlsx](https://github.com/cps-vip/cps-cosimulation-env/files/14118821/Spring.Semester.Plan.Gantt.Chart.xlsx)

* Measuring Progress

![Measuring Progress slide](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/e8aecdc9-9b20-425d-8328-8d23520af128)

## 1/25

* presented kick-off presentations over discord

# Week 4:

## 1/28

* got the talker/listener demo to work from our ROS tutorial in ubuntu

![talker](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/75995d55-5443-4ad4-8720-781dd48f529a)

![listener](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/76a2e6a8-8691-4de5-8078-9c4976cab3bc)

## 1/30

* The ROS course we were taking ended up asking for a $40 subscription fee, so it was really only a demo
  * ROS course: https://www.theconstructsim.com/the-ros-development-studio-by-the-construct/

* We looked at alternate options
  * https://youtu.be/Gg25GfA456o?si=o8kbAG6r1MAwmYbB (youtube video found by Suraj)
  * https://www.youtube.com/playlist?list=PLK0b4e05LnzYNBzqXNm9vFD9YXWp6honJ (youtube playlist found by Safiy)
  * https://foxglove.dev/tutorials (Website with tutorials found by me)

* We decides to try the tutorials provided in the ROS documentaion:
  * https://docs.ros.org/en/humble/Tutorials.html
  * We are going to try and finish the tutorial up until Beginner: Client libraries in the next two weeks. Next meeting we will track our collective progress and adjust our plan accordingly

![ros tutorials website](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/fd8b7db3-1285-4ddf-9976-7899bfa83daf)

## 2/1

* got the turtle sim running in ubuntu following the Ros documentation tutorial

![turtle sim terminal](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/8fb2f5b6-b1cb-4819-a7cd-f0784ab56634)

![turtlesim](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/5fb69655-b862-478d-b121-d94257d14ced)

* also learned about how the nodes in ROS2 interact with each other:
  * Nodes have a singular purpose and can send and receive data to other nodes through topics, services, actions, or parameters.
  * Publisher nodes can publish a topic which all subscriber nodes can then access
  * alternatively, a node can request a service, and another node can provide a response, as shown in the diagram below

![ros 2 diagram](https://github.com/cps-vip/cps-cosimulation-env/assets/113719604/82c35669-8fc1-4a2a-98c8-b5f5b0b7c275)

# Week 5:

## 2/6

## 2/8

# Week 6:

## 2/13

## 2/15

# Week 7:

## 2/20

## 2/22

# Week 8:

## 2/27

## 2/29

# Week 9:

## 3/5

## 3/7

# Week 10:

## 3/12

## 3/14

# Week 11

## 3/19

## 3/21

# Week 12

## 3/26

## 3/28

# Week 13

## 4/2

## 4/4

# Week 14

## 4/9

## 4/11

# Week 15

# 4/16

# 4/18

# Week 16

# 4/23

# 4/25