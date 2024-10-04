# Week 6:
_9/26/24-10/2/24_
## Class Meeting
* Met online due to weather
* Continued research
* Began discussing the paper
## Team Meeting
* I missed the meeting because I had to work, but we began writing the paper and assigning sections (I am working on the substation networking architecture section)

# Week 5:
_9/19/24-9/25/24_
## Class Meeting
* Shared my research on substation networking architecture and we decided to use DNP3 as it is easier to work with and IEC61850 could be implemented later or even used as a comparison protocol
* Kaden shared his work on the python bindings for the new DNP3 library we are using
## Team Meeting
* Began discussing what we could do with the DNP3 api available to use through the library we are using
* Kaden created an [example DNP3 repo](https://github.com/cps-vip/dnp3-example) that I was able to get working on my own computer by following his README

# Week 4:
_9/12/24-9/18/24_
## Class Meeting
* Assisted in getting the simulation up and running
* Discussed the nature of the networking side of the project
   * We decided to focus on DNP3 rather than juggling it and Modbus as DNP3 is more efficient and reliable despite being harder to work with
* Created Trello board for our sub team
* I Decided to research networking structure of substations
## Team Meeting
* Added tasks to Trello board
* Decided to split team meeting into monitoring, networking, and device modeling
## Tasks
- [x] Research Substation Networking Structure
## Notes
* Found another newer standard for substations called IEC61850 which is mainly found in Europe while DNP3 is predominately in North America
   * IEC61850 is a more robust standard that allows for more complex data to be transferred and greater operability on the Human Machine Interface side of the network
* Possibly integrate IEC61850 into DNP3?
[Substation Networking Research.pdf](https://github.com/user-attachments/files/17251672/Substation.Networking.Research.pdf)

# Week 3:
_9/5/24-9/11/24_
## Class Meeting
* Joined and reviewed GitHub repo
* Presented Kickoff presentation
* Did some initial research on DNP3 protocol
## Team Meeting
* Talked about getting the simulation an development environment working on our own devices
## Tasks
- [x] Run simulation by following setup instructions in the README on GitHub repo (used [WSL](https://learn.microsoft.com/en-us/windows/wsl/install) as I am on Windows)
- [x] Review past notebooks in wiki section of GitHub repo
- [x] Setup my own notebook in GitHub
## Notes
* I had some issues running nix initially which was fixed by reinstalling
* Got an error when running `./run_example.sh` to test the example
`bash:$'\r': command not found`
   * Fixed by using the `dos2unix` command on the file (alternative command: `sed -i 's/\r$//' filename`)
* DNP3 vs Modbus
   * DNP3 is faster, more efficient, and more secure (newer)
   * Modbus is easier to use and setup (older)

# Week 2:
_8/29/24-9/4/24_
## Class Meeting
* Went more in depth on the co-simulation and how to use it
* I chose to join the device modeling team with a focus on networking
   * Our sub team decided to meet every Sunday at 3:30 pm
*Kickoff presentation is next week
   * Reviewed the rubric
   * Reviewed final presentation from last year as a basis
## Team Meeting
* Discussed overarching goals of sub team based off the last semester's final presentation
   * Main goal to find and integrate a networking structure into the co-simulation (testing and security later)
* Assigned slides to each member
## Tasks
- [x] Kickoff presentation: Networking Tasks & Goals Slides

# Week 1:
_8/22/24-8/28/24_
## Class Meeting
* Missed the first class due to not feeling well, but I reviewed the introduction slides posted on Canvas
* Did some preliminary research on [GridLAB-D](https://gridlab-d.shoutwiki.com/wiki/GridLAB-D_Wiki:GridLAB-D_Tutorial_Chapter_0_-_Introduction) and [HELICS](https://helics.org/introduction)