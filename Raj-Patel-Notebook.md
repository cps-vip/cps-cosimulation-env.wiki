[[Week 1|09/22/2023]]

## 09/22/2023
1) Finally set up my notebook, couldn't edit the page at first but I realized I was logged in to a different Github account. Adding dates as headers to organize entries by week. This website helped: https://docs.github.com/en/communities/documenting-your-project-with-wikis/adding-or-editing-wiki-pages
 
2) When trying to setup nix on my system, I run into an issue: 

![Nix develop issue](https://github.com/cps-vip/cps-cosimulation-env/assets/63601287/b306231b-2488-4e7e-bf3e-70ba0e500c18)

Not sure what the problem is, currently reading through https://github.com/NixOS/nix/issues/3435 for a solution. I suspect that the issue may be about > having performed a [recommended] multi-user install rather than a single-user install.  

3) Edited /etc/nix/nix.conf using Vim and changed the line "experimental-features = nix-command develop flakes" to "experimental-features = nix-command flakes" as per instructor's guidance. Operation not permitted error still persists. 

4) Started working on refreshing Python skills. Watching YouTube videos on some of the basics. There isn't a specific YouTube Channel I am watching, just any related videos that show up in the search. 

[[Week 2|09/29/2023]]
## 09/29/2023
1) Performed a clean single-user-install of Nix. Getting a new error now: 
![Single user install error](https://github.com/cps-vip/cps-cosimulation-env/assets/63601287/05e6f0d9-c5e4-4d29-bfb1-45ce786a9381)

2) Was able to fix above error by copy-pasting command from Nix installation website instead of typing it out. However, running into a new error. 
![bash not found error](https://github.com/cps-vip/cps-cosimulation-env/assets/63601287/a8694543-f8a9-444c-8909-0f40678a056d)

3) Conducted research on HELICS framework to understand it better with questions in mind like: "What information do we get from HELICS" and "What information we send to HELICS". 

4) As per instructor feedback, brachiating robots are very complex and would require a lot of resources. Switched attention to other types of inspection robots, and reading articles on UAVs and UGVs to see if we can find a more suitable robot. A good source: https://ieeexplore.ieee.org/document/7956250.

[[Week 3|10/06/2023]]
## 10/02/2023
1) Started a C++ course on w3schools.com, still brushing up on Python skills as well. Link for C++ tutorials on w3schools: https://www.w3schools.com/cpp/
2) Caught up with missed team discussion that was held on 09/29/2023 by reading through google document created for team meeting notes. 
3) Preparation for upcoming IPR presentation that is on 10/04/2023. Working on "Progress to Date" slide for ROS/HELICS team. The ROS/HELICS team has a clearer approach in how to proceed with the integration of ROS and HELICS, so that is what I included in the "Progress to Date" slide, detailing decisions made, questions to think about in the future and what research is required to answer these questions. 

4) The team has settled on the idea of a line-inspection robot. While looking into them, I discovered that line-inspection robots have become increasingly prominent in industries such as power distribution, where they are employed to inspect and maintain equipment on power lines and other linear structures. These robots are specifically designed for traversing linear paths efficiently, and their compatibility with the infrastructure in substation environments makes them a practical choice as compared to brachiating robots. 

[[Week 4|10/13/2023]]
## 10/13/2023

1) Conducted research on GridLAB-D and HELICS integration, read about federates and federate configuration for the midterm paper. 
2) Still working on the C++ course I started last week. Nearly done brushing up my Python coding. 
3) Looked into an IEEE article that talks about line inspection robots and a focus on its obstacle-detection. Our sub-team has changed the semester focus from a brachiating robot to a line inspection robot. Article link: [IEEE Article ](https://ieeexplore.ieee.org/document/4058919)

[[Week 5|10/20/2023]]
## 10/20/2023

1) Worked on the midterm paper yesterday that was typeset in LaTeX using the [IEEE conference template ](https://www.overleaf.com/latex/templates/ieee-conference-template/grfzhhncsfqn). My sections were about giving a rundown of ROS and discussing renewable sources of energy and how they can be implemented on the line inspection robot. 

2) Had a look at the ROS documentation. YouTube tutorials like these [ROS Tutorials for Beginners ](https://www.youtube.com/watch?v=ehtUb55Rmmg&list=PLk51HrKSBQ8-jTgD0qgRp1vmQeVSJ5SQC&ab_channel=ShawnC) are also helpful. 
3) Finished my Python review. Still working on C++ coding.

[[Week 6|10/27/2023]]
## 10/27/2023

1) I tried to log in to the ECE linux machines since our team is trying to find a different way to run the GridLAB-d example through a virtual machine, however, I get the following error when I try to perform an installation of Nix. It seems that I cannot use sudo and OIT would need to be contacted to help with this issue. 

![vip1](https://github.com/cps-vip/cps-cosimulation-env/assets/63601287/d6c1cfb1-aa2a-4317-b1a1-89e3b6caef7c)

2) Looked through relay_config.json which defines the parameters and requirements for the relay federate in a simulation environment, and relay_simulator.py script which demonstrates the usage of the HELICS library for federate communication and synchronization. These files can be found in the simple_gridlab_d/relay folder. 

3) IPR1 and Paper grades were released to our team leader who then informed us about them. I looked through the feedback to see what I can work on to help the team for IPR2 which is coming up in 2 weeks. 

4) The team is now focusing on research on key areas such as ROS/HELICS, GridLAB-D, and installing a VM. The team has been further subdivided so that members of the team are parallelizing the research progress, with different sub-teams "specializing" in different key areas. 

[[Week 7|11/03/2023]]
## 11/03/2023

1) I carried out my research on GridLAB-D to better prepare myself for the upcoming subteam meeting where each team member will discuss their research about installing the VM, ROS, HELICS and GridLAB-D. In doing so, I learned about nodes, lines and recorders. 

2) Met up with my subteam on 10/31/2023 to discuss my findings on GridLAB-D, as well as research done by other members of the team on ROS and HELICS. I talked about what GridLAB-D is, how it is useful for our purpose and how it is integrated with HELICS. In the meeting, we also discussed the structure of a .glm file including modules, classes and objects. 

3) This week, we had in-person paper reviews where each subteam reviews the midterm research paper written by the other subteam. One of the instructors, Will Stuckey, showed us how he went through with the process of reviewing research papers. A few things mentioned by him that stood out to me were: Looking for familiar diagrams for those within the field or its related disciplines, clarity and for the introduction and conclusion to match for either a subsection or the entire paper itself. 

4) TO DO:  

- [X] look at code progress on robot created by team members working on ROS.  
- [X] Find a way to log into VM (Google Cloud). 

[[Week 8|11/10/2023]]
## 11/10/2023

1) I installed ROS Noetic Ninjemys for Ubuntu 20.04. Read through the tutorials section at [ROS Tutorials ](http://wiki.ros.org/ROS/Tutorials) which have been really helpful in setup and getting started. One thing that was frustrating is every time I start the terminal, I have to set up the environment using the line: "source /opt/ros/noetic/setup.bash" 

2) I was finally able to run the Gridlab-D example. I had to perform a fresh installation, and this time I made sure that it was a single user installation using the flag "--no--daemon". Refer to week 1 entries in my notebook to get more information on the issues I was facing. 

3) First attempt at writing a python script that acts as a subscriber federate in the HELICS framework. Obviously didn't work out but it has definitely helped my understanding of the publisher-subscriber mechanism. I will take a look at YouTube links and documentation linked in earlier notebook entries to see how well I can improve to make it work. 

- [X] upload HELICS error screenshot
![helics error](https://github.com/cps-vip/cps-cosimulation-env/assets/63601287/42a86672-5bf1-4cad-8a82-388beaebbca3)


[[Week 9|11/17/2023]]
## 11/17/2023
**team switch to ROS2, and why

[[Week 10|11/24/2023]]
## 11/24/2023
**Thanksgiving break week 

[[Week 11|12/01/2023]]
## 12/01/2023

1) The team got together on Tuesday to discuss how we should best work on the final presentation. Slides were assigned to everyone from the subteam. My slide was to work on "The Big Idea - MVP". MVP means Minimum Viable Product which by definition, and in our case, is a version of our robot with very basic features to enable us to test interactions with substation equipment in a simulated environment. The function of our robot is very simple; it moves in a straight line and we may consider adding a robotic arm for interaction. Furthermore, I was also supposed to talk about the integration of ROS and HELICS (which as you can see from previous weeks' notebook entries) and how we tried to achieve it, why it was necessary. I am still to work on these slides and will update the notebook as I make progress. 

2) ![image](https://github.com/cps-vip/cps-cosimulation-env/assets/63601287/29fe7f7c-5a3f-4a67-acd4-66a04e8b3be9)




[[Week 12|12/08/2023]]
## 12/08/2023

**last week of school 
final paper 
final notebooks 
final code 