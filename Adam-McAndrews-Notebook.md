# Fall 2023
## September
### 9/17-9/23
- [x] Create GitHub notebook

Researched [GitHub's basic formatting syntax](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax) and used it to set up this notebook.

Downloaded and set up [WSL2 (Windows Subsystem for Linux)](https://learn.microsoft.com/en-us/windows/wsl/install)

Worked on getting the simple_gridlabd_example to work on my computer by using './run_example.sh'. Initial error was that had no file or directory found to write to.
```
/results/broker.log
/results/DistributionSim.log
/results/TransmissionSim.log
```
The solution was to create the 'results' folder manually. Then, the log files were created by the script.

Now encountering the following error, `libstdc++.so.6: cannot open shared object file: No such file or directory`.

### 9/24-9/30
I decided to run `./run_example.sh` again this week to solve the error. I was surprised to find that I was getting a new error. 

<img src="https://github.com/cps-vip/cps-cosimulation-env/assets/105577115/835d04ab-be63-45b7-a848-1a7bccea0bdd" height="40">

I reinstalled python and started getting errors that certain modules weren't found. I installed them one by one until I realized that I hadn't done `nix develop` before running the simulation.

After running `nix develop`, I was back to my original error from last week. 

<img src="https://github.com/cps-vip/cps-cosimulation-env/assets/105577115/c2a43d7a-f0cc-4576-b71e-8140c2d3dc10" height="250">
<br/><br/>
This week, our group began compiling our research from earlier this semester into [one document](https://github.com/cps-vip/cps-cosimulation-env/files/12827328/Research.Documentation.pdf). This houses a lot of information that will be useful once we can start creating devices and implementing communication protocols (Modbus).


## October
### 10/1-10/7

After some fixes were pushed to GitHub by the instructors, I am now able to run simple_gridlabd_example. However, there is no popup with a GUI that shows the graphs associated with the example. That is something to look into for the future.

<img src="https://github.com/cps-vip/cps-cosimulation-env/assets/105577115/3dda7a47-f1bb-46ac-9407-2fd5c38737b6" height="250">

This week we had our [first Interim Progress Report (IPR)](https://github.com/cps-vip/cps-cosimulation-env/files/12827216/Device_Modeling_Presentation_IPR_1.2.pdf). As the Device Modeling subteam, we took on the role of an employee at Pacific Northwest National Laboratory (PNNL) as we did for the Kickoff presentation. In this hypothetical scenario, we presented the progress we had made with the $1M program funding we had won from our earlier presentation. My individual responsibility in the slide was to create and present the introduction as well as an overview of our progress to date. The presentation was scored by [this rubric](https://github.com/cps-vip/cps-cosimulation-env/files/12827464/IPR1.Ruberic.pdf)

One of the most important outcomes of this presentation was breaking down the roles of individual team members for the rest of the semester. I will be working with Filippos to focus on Network Protocol Research and Integration. Now that this has been decided, I can narrow my research to specifically focus on the networking/communication side of our simulated substation. As the semester progresses, I may choose to organize recurring 1 on 1 meetings with Filippos to discuss our research and plans for implementation.

Our work for next week will primarily focus on the [midterm paper](https://github.com/cps-vip/cps-cosimulation-env/files/12827417/Paper.Guide.pdf). We will use our IPR1 presentation and our research documentation to write a research paper. Unfortunately, we haven't been able to perform much research of our own within the simulation because we are working out bugs. Therefore the paper will mainly be our research and some suggestions for future work.


### 10/8-10/14
### 10/15-10/21
### 10/22-10/28
### 10/29-11/4
Happy Halloween!

![Ghost gif](https://media4.giphy.com/media/xT0xew8iMxOxyjBl6M/giphy.gif?cid=ecf05e47tzzharwb3znfa99cc9bi473j8zsjetbi0p50f3sr&ep=v1_gifs_search&rid=giphy.gif&ct=g)
## November
### 11/5-11/11
### 11/12-11/18
### 11/19-11/25
Happy Thanksgiving

![Turkey gif](https://media2.giphy.com/media/u7x4Qc39eZ4bbus3TR/giphy.gif?cid=ecf05e475vl99ir44msqeug0gosattlgrzankf7ay4bv8z4e&ep=v1_gifs_search&rid=giphy.gif&ct=g)

On a serious note, no further progress was made on account of Thanksgiving break.
### 11/26-12/2
## December
### 12/3-12/6
***

***

***
