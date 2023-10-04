# Fall 2023
## August
### Week of 8/21
- First week of the semester: introduced to team and discussed team overview and outlook for the semester. 
- From the subteam, descriptions I researched some of the technologies we would be using, such as ROS, HELICS, GRIDLAB-D, GitHub. 
- I chose to pursue Device-Modeling subteam.

### Week of 8/28
- Second team meeting of the semester: We split into our respective subteams and agreed upon a subteam meeting time of 7:00 PM on Mondays. 
- We agreed that our initial goal is to research the problem domain, which basically means to learn as much as possible about substations.<br>
I reviewed this high-level overview of substation operations and technologies.<br><br>
[[https://www.nationalgrid.com/stories/energy-explained/what-is-a-substation]]<br>
Findings:
- substations play key part in effectively transmitting electricity 
- main role is to convert electricity into different voltages 
- contain specialist equipment that step up or step down voltage via transformers 
- two common types of substations: transmission substations and distribution substations 
- transmission substations are found outside of power generating stations; converts levels received into suitable amounts for transmission 
- distribution substations: lower voltages to useable levels for homes and businesses 
- Also contains specialist equipment that prevents local network failures or power cuts; caused by overload of current in the network, mechanical failure, or adverse weather 
 

# September
### Week of 9/4
- In our subteam meeting, we divided the tasks for our Kickoff Presentation. This week I spent time putting together the project roadmap which detailed our iterative goals/milestones throughout the semester. Briefly we broke down the next few steps as 
1. research: current stage we are in; build up conceptual model of substation
2. modular development: independently prototype basic structures and functionality of substations via code
3. aggregation: combine these components into larger arrangements 
4. simulation: simulate the co-operation of these components


### Week of 9/11
My research for this week included reviewing OSHA's glossary of substation components:<br><br>
[[https://www.osha.gov/etools/electric-power/illustrated-glossary/sub-station]]<br>
Findings: 
- Responsibilities of a substation are to switch generators, equipment, and circuits/lines in and out of a system 
- change AC levels or DC to AC and vice versa 
- Step-Up Transmission Substation: increase voltage for transmission to distant locations; transmission  
- Step-Down Transmission Substation: located at switching points in the electrical grid; source for subtransmission or distribution lines 
- Distribution Substation: located near end-users; change transmission or subtransmission voltage to lower levels for use by end-users

My understanding is that we are modeling a transmission substation, but for future semesters, it could be expanded to distribution substations as well.
### Week of 9/18
Note for future reference:<br>
Proper way to update repository
```
git pull
make
make install
```
Additionally, remember to run `nix develop`

### Week of 9/25
I successfully ran the Gridlab-D simulation with `./run_example.sh`. For reference, I am using an Intel x86 Mac, while my teammates on different OS had difficulties running the example. In class, we discussed the upcoming IPR1 presentation and the midterm paper. <br><br>
For research this week, I watched <br>
[Identify Equipment in a Substation](https://www.youtube.com/watch?v=t-FE-8Sj6cI) <br>
which gave me a better mental model and the ability to identify different components and their functionality when actually looking at substations.

# October
### Week of 10/2
In our subteam meeting, we reviewed the rubric for the IPR1 presentation. We compiled a outline document and a slide deck for our presentation. My individual task within the assignment was to put together a slide on how we will be using Gridlab-D to support the co-simulation of the grid. <br> 
Findings: <br>
- Analysis and Visualization:
* Gridlab-D allows us to visualize our simulated processes and sensor data.
* This allows us to verify the behavior/performance of our model in real time.
- Modular Representation:
* In GLD, we can create detailed distribution system components
* We can model transformers, circuit breakers, switches, and protection devices
- Data Exchange:
* We will exchange data from GLD with simultaneously running Python scripts, such as voltage and current measurements, control signals, and other relevant information
* The Python scripts will use this information to update the states of the internal components of the substation and the behavior of the system.

