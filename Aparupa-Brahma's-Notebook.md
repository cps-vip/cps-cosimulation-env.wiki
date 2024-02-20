# Week 7
**2/20/24 -- Personal Work**  

*Tasks*
* Get an SSH key
* Pull fixed changes
* Run simple_gridlabd_example
* Read code


***

# Week 6
**2/15/24 -- Class Meeting**  

*Tasks*
* Install Python
* Pull Gridlab-d code
* Read code

*What I Completed*
* I successfully installed Python. While I had Homebrew on my system, running brew install python in the command line did not work. To fix this, I tried to first run brew update && brew upgrade. I found these commands at this tutorial: [Homebrew Tutorial](https://www.scaler.com/topics/python/how-to-install-python-on-macos/). While these commands successfully ran, running brew install python did not work again. So, I ended up installing Python from the Python website at this link [Python Website](https://www.python.org/downloads/). While this downloaded Python, I also needed to install Xcode tools. I installed this using the command given by the terminal. After this, I was able to successfully install Python.
* After installing Python, I attempted to run the simple_gridlabd_example. My first issue was that I was running nix develop only within this directory. To fix this, I ran cd.. to go one directory up. However, when I ran bash run_example.sh, it would not run. We discovered that since I had an M1 chip, gridlabd would not run well on my system. However, gridlabd posted a fix for this last semester. The fixes were simply not merged into the branch that I cloned. Therefore, one member will submit a pull request to the fixed repository and push it to our current branch. After this, I will be able to pull and have the fixes, so that I can run the simple_gridlabd_example.
* Below are the procedures we took to submit a pull request to the fixed repository. 

```
Go to terminal
Git checkout
Copy blue url
Git pull
Git checkout [url]
Git status
Git stash
Git checks [url]
Go up a directory
Git status
Change directory to grid lab-d
Git status
Git remote -v
Git remote add upstream
——
Git checkout git upstream
Git status
Git push origin bugfix-
Git checkout -v macos
Git status
```

# Week 5
**2/8/24 -- Class Meeting**  

*Tasks*
* Install Python
* Pull Gridlab-d code
* Read code

*What I Completed*
* Tried to install Python
* Getting error in image below

**2/7/24 -- Personal Work**  

*Tasks*
* Install Python
* Pull Gridlab-d code
* Read code

*What I Completed*
* Tried to install Python
* Getting error in image below
<img src="https://drive.google.com/file/d/1Sj2WO8NIKggUuFIEoC19OxiK2qe4C3lp/view?usp=sharing" width="500">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;


---
# Week 4

**2/1/24 -- Class Meeting**  

*Tasks*
* Install Python
* Pull Gridlab-d code
* Read code

*What I Completed*
* Went through the README
* Pulled Helics code

**1/31/24 -- Personal Work**  

*Tasks*
* Pull Helics code
* Pull Gridlab-d code
* Read code

*What I Completed*
* Clones repositories of cps-cosimulation-env

**1/28/24 -- Supplementary Team Meeting**  

*Tasks*
* Look at GitHub
* Clone repositories of cps-cosimulation-env
* Get simulation example working
* Go into Distribution, Transmission, Relay and understand .py files

---
# Week 3

**1/25/24 -- Personal Work/Class Meeting**  

*What I Completed*
* Created notebook
* Practiced my part of introductory presentation
* Delivered my part of introductory presentation

---
# Week 2

**1/18/24 -- Class Meeting**  

*What I Completed*
* Listened to kickoff presentations
* Decided what subteam I'd like to be on
* Shared availability for supplementary team meetings

---
# Week 1

**1/11/24 -- Class Meeting**  

*What I Completed*
* Listened to overview of VIP project
* Joined VIP Discord