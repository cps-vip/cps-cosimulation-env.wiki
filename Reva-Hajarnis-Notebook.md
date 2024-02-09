# Week 1
## 1/11/24
* Discussed CPS basis concepts
* Explored the two sub teams: ROS/HELICS and Device Modeling
* Completed the Welcome Survey and joined the CPS Discord server and Github

# Week 2
## 1/18/24
* Discussed Kickoff Presentation requirements and future presentation dates.
* Split into sub team groups and reviewed where the team left off last semester and what this semester's goals are.
* Picked a secondary meeting time: Sunday around 1pm. This is to plan the Kickoff Presentation.
* Learned about what goes into making a simulation from scratch. Continuous processes are modeled discretely on computers. Time stepping and picking the appropriate time for different simulations.
* Discussed how HELICS runs 3 simulators: Grid Lab D, ROS2 and Gazebo, and PyPower.

## 1/21/24
* Had a remote meeting with the Device Modeling subteam.
* Planned the kickoff presentation by dividing slides between members, looking at past presentations as a guide and choosing which subtask we are going to work on for the semester.
* Aiming to finish my slide (Conclusion slide) by Wednesday night.

# Week 3
## 1/25/24
* Practiced Kickoff Presentation with team before VIP meeting.
* Presented Kickoff Presentation and received feedback such as equally splitting up the subteams.
[Spring 2024 Kickoff Presentation: Device Modeling](https://strath-my.sharepoint.com/:p:/g/personal/filippos_sofias_2020_uni_strath_ac_uk/EROtWCIky09Pkank23lJOPkB6raqocX5rZ4zPJ-DEm8WiA?e=NmffjY)

## 1/28/24
Online Meeting Notes:
* Goals before Thursday: Run HELICS simulation, Clone repository, read the READ ME for the GitHub page and follow instructions.
* Directory: cps-cosimulation-env > gridlabd testing environment > Transmission_simulator.py
* Run simple_gridlab_example, run_example_sh, Relay, Transmission Distribution folders, understand how they work by looking at code

# Week 4
## 2/1/24
Spent the entire meeting following the Read Me on the git repo and trying to get nix installed. In terms of steps and commands that I managed to get through:
![](https://drive.google.com/file/d/1KmrhlLDGMSOx_W_5KJlgHXao_vWvXx_M/preview)

## 2/6/24
The main error I keep running into is when running the command `make all`:
![](https://media.discordapp.net/attachments/1143367768658415639/1204528624817021038/image.png?ex=65d50fb3&is=65c29ab3&hm=d2dd59f97f960b6e0f77559c7a8703349d1ee04e02ae5496da8655727e17a9fd&=&width=2566&height=952)
I attempted to fix this by clearing out the HELICS and gridlab-d folders of any build folders or extraneous items, but this didn't work.

# Week 5
## 2/8/24
Worked through trying to build HELICS and gridlab-d and realized that Mac has a `.DS_Store` file that was preventing the command `make all-install` and `git submodule update` from running. Once we deleted those files from gridlab-d and HELICS, I was able to build both of them with the command `make all-install`.
My goal for this week is to run the example files and work through the code to understand what everything is doing.