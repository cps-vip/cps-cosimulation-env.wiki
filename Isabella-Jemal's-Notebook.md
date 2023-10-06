# 8/24 - 8/31
Researched ROS/Helics and read/examined the GridLab-D files in the git in class and on my own. Researched utility power grids, HELICS/ROS, and the elements of a substation to brainstorm ideas for the semester project. Examined commit files in the git to familiarize myself with the structure of gridlab-D.
Resources: https://www.cbsnews.com/news/physical-attacks-on-power-grid-rose-by-71-last-year-compared-to-2021/

![image](https://github.com/cps-vip/cps-cosimulation-env/assets/103383648/f2a0df27-30f3-4f6b-a649-065601d835b5)

# 9/-9/9
Worked on Kickoff Presentation leading to Thursday. Decided to present the idea of a brachiating robot that can perform inspection and maintenance tasks. 

Link to Kickoff Pres: https://docs.google.com/presentation/d/15490h0M_5-xv-1Q4tV9VQxXZRbNctMNfSbw7KUxmiaY/edit?usp=sharing

# 9/10 - 9/16
Researched about FINISH 

# 9/17 - 9/23
Was running into an issue setting up Helics on MAC and running GridLab-D example co-simulation from git. Could not run nix-develop using the instructions from the ReadMe. 
![image](https://github.com/cps-vip/cps-cosimulation-env/assets/103383648/caf019ba-3a5b-437d-a5c6-dffc44601348)

Went to office hours and edited the command I entered on my terminal to successfully run nix-develop and grid lab-D sim

<img width="1058" alt="Screenshot 2023-10-05 at 4 01 30 PM" src="https://github.com/cps-vip/cps-cosimulation-env/assets/103383648/2b59fa16-357d-4a12-adfb-9569f79c7cf1">


## 9/24-9/30
Met with ROS subteam members on Friday to outline the plan for our IPR 1 presentation. Changed our focus from designing a brachiating robot to a line inspection robot. Researched the different components of the substation for the robot, and decided to further expand on the current transformers. Split our team into different subteams (Sensing and ROS/HELICS integration) and set research and goals that needed to be accomplished by each.

Subteam Meeting Notes:
Link to research/notes doc: https://docs.google.com/document/d/1vUHT9XwADFZxCfK7lMaYlcHBuzMqFm49LTq8F0QHT9Q/edit?usp=sharing

To-do List:
           IPR Project Meeting (9/29)

* Substation Equipment, a specific device and interface (MPI)
* Rundown of GridLab-D
* Where is each component of each physical object?
* We will need to create a version of each object physically in robot sim.
* How do we send our changes to other sims (substations)?
* Positioning and dimensions of each object in the sim
* How to simulate damage 
* We need to parallel the grid lab-d substation in our robot sim
* Roadmap: Focus on ONE piece of equipment


QUESTIONS FOR EACH SUBTEAM

## 10/1 - 10/5
Narrowed down our timeline/roadmap for the presentation and successfully ran a TurtleBot simulation.
TurtleBot sim: https://drive.google.com/file/d/1Jw-3UQCub5xBX9W4nsl_s0jxCm7aVVn4/view?usp=sharing 

Studied examples of gridLab-D simulations (environment and climates code files in git) to further understand the physical components of our robot's substation and their relations to each other in the simulation). LINK TO GITHUB BRANCH

Mapped out a tentative timeline for the rest of the semester with deliverables for each week to successfully run a simulation of a line inspection robot interacting with its physical environment. 
Project RoadMap: 

