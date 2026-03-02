# 02/19/2026
* Met in the group meeting and discussed the possible side channel attacks against AES-128.
* We need to do some research into AES and how to compromise it and what we can do, as well as what would be an AES implementation that we can create that would be vulnerable to attack in a reasonable amount of time.
* Need to investigate black-box, block cipher, and other aspects of AES.

# 02/12/2026
* I ended up helping out for the Rust password checker. The Rust password checker was running and would assume that the password was a stored static string. It would check each character one after the next and would exit if there was anything that was not matching up. This was where the leak was present. 
<img width="539" height="399" alt="image" src="https://github.com/user-attachments/assets/bfe34009-70a0-438f-a0c3-20f44398eabf" />
* In the attack I helped in order to refine the attack script. The script generates a password based on the most likely character and appends it to the end of a best guess. The longer a password takes to return a fail means that more characters were correct. We ran into some issues with Rust types and updating variables in Rust since Rust variables are not mutable.
* The timer requires that after every check, the checker rest for several milliseconds (8 ms optimally) otherwise the attack executes on the order of nanoseconds and the timing implementation is unable to keep up. Future steps involve figuring out how to decrease the time, and possibly changing the implementation to counting clock cycles instead of measuring time elapsed.

# 02/05/2026
* We have decided to work on a password checker using a side-channel analysis of the time it takes to check a password and log in. We are splitting into two groups. One group, Carter and Estelle, will work on using Rust in order to execute this attack. Piper and I are using python to the same effect. The idea is to use a password checker that terminates when it finds a faulty character in a password. If we guess more correct values, it will take longer to terminate telling us that at least a few of our characters are correct.
* Did team-meeting to discuss preliminary ideas.

# 01/26/2026
* Finished up slides for Kickoff Presentation, divided the slides up and recorded the audio for the slides
* Set up meeting time for team and had our first meeting online, and decided on a time to meet in person each week
* Gave each person a responsibility to work on and started initial research

# 01/19/2026
* Divided into subteams and made a means of communications
* Worked on Kickoff Presentation

# 01/12/2026
* Did the Welcome Quiz and Team Selection quiz
* Went through the introduction presentation
* Joined the Security Team

# 08/21/2025
* Joined the Cyber-Physical Systems Discord
* Learned introductory information about power systems (i.e. substations, distribution systems)
* Learned about federates

# 08/28/2025
* Set up a time for the group to meet
* Submitted Welcome Quiz and Subteam Quiz
* Discussed initial plan for Security subteam

# 09/04/2025
* Presented kickoff presentation to class for network team
* Worked on Conclusions slide
* Listened to presentation of ROS/HELICS team

# 09/11/2025
* Met with Sam Litchfield regarding the future of the Security subteam

# 09/18/2025
* Began researching on existing device models in order to threat model.
* Initial step is to look at SEL-751 relay and find what exploits are currently in it

# 09/25/2025
* Researched on Masterpact MTZ circuit breaker. https://docs.google.com/document/d/1fMJtIl8VHr83QIbiypQGUMjSZ1i8g3dCZYMAzMZe8cg/edit?tab=t.0#heading=h.gdp9zy78n52o

# 10/02/2025
* Began to prepare for the Midterm Presentation and add slides

# 10/09/2025
* Was planning to present the slides, but was unable to due to personal circumstance

# 10/23/2025
* Spoke with Sam about different topics in cybersecurity to work on in the VIP project

# 10/30/2025
* Began research into DNP3 Secure and its applications
* Researched how it DNP3 is currently implemented in our project

# 11/13/2025
* Begin working on Final Presentation Slides
* Worked on making a script for the presentation

# 11/20/2025
* Presented the Final Presentation

# 11/27/2025
* Thanksgiving Break

# 12/01/2025
* Worked on and completed the Final Paper and ensured that it was submitted timely.