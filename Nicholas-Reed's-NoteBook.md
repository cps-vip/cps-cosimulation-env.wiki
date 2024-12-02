# Fall 2024
***

## September
### Week of 9/08/2024

* Set up WSL2 on my machine so that I can contribute to the project. 
* Installed Nix using the instructions on the README.
* setup the Nix development environment.
* Cloned the github repository onto my machine and pulled all the listed submodules
* Attempted to build HELIX and Gridlab-D; however, ran into an issue while attempting `make all-install`

![Screenshot (167)](https://github.com/user-attachments/assets/8c466e5c-9658-4c46-a753-d14901c07d1b)

### Week of 9/15/2024

* Resolved issue with building HELICS and Gridlab-D.
* If you are using wsl2, make sure you have enough memory. 
* Change the configuration settings so that only 1 core is building HELICS and Gridlab-D

### Week of 9/22/2024

* Did some research on substation devices, focusing on fault tolerance.
* Took a look at the repository to understand the code. Noticed that there is no implementation for circuit breakers.
* Refreshed some of my Python Knowledge.

## October
### Week of 9/29/2024

* Worked on the Research paper this week. Mostly focused on research for device models.
* Was super busy and could not contribute much to the project, so I looked over some of the source code in the repo.
* Did a little more research on circuit breakers.

### Week of 10/06/2024

* Did some work on the midterm presentation.
* Briefly reviewed some python, HELICS, and Gridlab-D.
* Here are the resources I used:
[Python](https://docs.python.org/3/)
[HELICS](https://docs.helics.org/en/latest/)
[Gridlab-D](https://www.gridlabd.org/started.stm)

### Week of 10/13/2024

* Took a look through the repository and did research on substation devices.
* Here is the website I used for introducing myself to substation devices [Quick Overview](https://electrical-engineering-portal.com/equipment-distribution-substation)
* I noticed that many of the devices in the repository have not been completed. For example, the switchgear at bay level is completely empty.
* Additionally, I was also a little confused about the organization of the models. There are two files named circuit_breakers.py in the bay level and process level.
* It might be worth it to consider re-organizing the src directory. 

### Week of 10/20/2024

* Attended this week's meeting. The device modeling work in the repo was mostly done by someone named Xin Zhao. I will look over his notebook this week.
* Ended up not doing that much this week. I got super busy with my other courses.
* To-Do:
- [ ] Look through Xin Zhao's notebook.
- [ ] Start refactoring the src directory
- [ ] Begin drafting the new device models 

### Week of 10/27/2024

* Attended this week's meeting. 
* Looked through Xin Zhao's notebook during class, specifically the section labeled "Substation System Layers"
* I think the base classes for every device should be in the device_base directory. Some of the system layers have contradicting information, such as the duplicate circuit_breaker.py in the bay level and process level. 
* To-Do:
- [X] Look through Xin Zhao's notebook.
- [ ] Start refactoring the src directory
- [ ] Begin drafting the new device models 

## November
### Week of 11/03/2024

* Could not attend this week's meeting. 
* Did a little bit of research on switch gears since that is the device we decided on.
* Read through the Wikipedia: [SwitchGear Wiki](https://en.wikipedia.org/wiki/Switchgear) 

### Week of 11/10/2024

* Could not attend the meeting this week.
* Worked on drafting a python class for the switchgear.
* Here is what I drafted:
`
class Switchgear:
    def __init__(self, name, max_voltage, max_current):
        """
        Initialize the switchgear with essential attributes.
        :param name: Name or identifier for the switchgear.
        :param max_voltage: Maximum voltage rating (in volts).
        :param max_current: Maximum current rating (in amperes).
        """
        self.name = name
        self.max_voltage = max_voltage
        self.max_current = max_current
        self.isolated = False
        self.circuit_status = "CLOSED"  # "CLOSED" or "OPEN"
        self.fault_detected = False
        self.monitored_parameters = {"voltage": 0, "current": 0}
        self.logs = []

    def control_circuit(self, action):
        """
        Control the circuit by opening or closing it.
        :param action: 'OPEN' or 'CLOSE'
        """
        if action.upper() in ["OPEN", "CLOSE"]:
            self.circuit_status = action.upper()
            self.logs.append(f"Circuit {self.circuit_status} at {self.name}.")
            print(f"Circuit {self.circuit_status}.")
        else:
            print("Invalid action. Use 'OPEN' or 'CLOSE'.")

    def protect(self, voltage, current):
        """
        Protect the system by detecting faults like overcurrent or overvoltage.
        :param voltage: Current voltage in the system.
        :param current: Current flowing through the system.
        """
        self.monitored_parameters["voltage"] = voltage
        self.monitored_parameters["current"] = current

        if voltage > self.max_voltage or current > self.max_current:
            self.fault_detected = True
            self.control_circuit("OPEN")
            self.logs.append("Fault detected. Circuit opened for protection.")
            print("Fault detected! Circuit opened.")
        else:
            self.fault_detected = False
            print("System operating within safe parameters.")

    def isolate(self, status):
        """
        Isolate the system for maintenance or safety.
        :param status: Boolean to isolate (True) or reconnect (False).
        """
        self.isolated = status
        action = "Isolated" if status else "Reconnected"
        self.logs.append(f"System {action} at {self.name}.")
        print(f"System {action}.")

    def distribute_power(self, load):
        """
        Simulate power distribution to a specific load.
        :param load: The load (in kW) to distribute power to.
        """
        if self.circuit_status == "CLOSED" and not self.isolated:
            self.logs.append(f"Power distributed to load: {load} kW.")
            print(f"Distributing {load} kW to the load.")
        else:
            print("Cannot distribute power. Check if circuit is open or system is isolated.")

    def monitor_parameters(self):
        """
        Display the current voltage and current readings.
        """
        print(f"Voltage: {self.monitored_parameters['voltage']} V")
        print(f"Current: {self.monitored_parameters['current']} A")

    def view_logs(self):
        """
        View the activity logs for the switchgear.
        """
        print("\nActivity Logs:")
        for log in self.logs:
            print(log)
`

### Week of 11/17/2024

* Briefly discussed the final presentation at this week's meeting.
* Edited some of the Device slides for the final presentation.
* For the most part, the device modeling slides for the final presentation are the same as the midterm presentation.
* The only difference is the addition of the transformer and switchgear devices. 

### Week of 11/24/2024

* We did not meet this week for any meetings since the only thing left is the final paper.
* Not really any work done this week. We will most likely begin work on the final paper next week before it is due.
* To-Do:
- [X] Begin drafting the new device models
- [ ] Finish the final paper before 12/04/2024 

## December
### Week of 12/02/2024

* 

