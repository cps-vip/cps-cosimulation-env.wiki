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

![Screenshot of python:not found error](https://imgur.com/el6O5Ol)

I reinstalled python and started getting errors that certain modules weren't found. I installed them one by one until I realized that I hadn't done `nix develop` before running the simulation.

After running `nix develop`, I was back to my original error from last week. 

![Screenshot of libstdc++ file/directory not found](https://imgur.com/PQSqalq)

## October
### 10/1-10/7
### 10/8-10/14
### 10/15-10/21
### 10/22-10/28
### 10/29-11/4
## November
### 11/5-11/11
### 11/12-11/18
### 11/19-11/25
### 11/26-12/2
## December
### 12/3-12/6