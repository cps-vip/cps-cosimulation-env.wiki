# Fall 2025
## Week One - 8/21/2025
Attended the first group meeting virtually and learned some basics of Cyber Physical Systems as well as the various tasks of each sub team. Will complete the welcome survey and sub team survey.
## Week Two - 8/28/2025
First in person meeting and recapped the work and mission that has been completed thusfar. Gained more detail about GridLab-D, ROS, etc, and how HELICS facilitates communication between them. Briefly discussed the lack of encryption and possibility of man in the middle attacks. Scheduled time for a weekly ROS/HELICS subteam meeting outside of the thursday window. Started discussing ideas and the kickoff presentation.
## Week Three - 9/4/2025
Had our first sub-team meeting and discussed various sub-teams within the ROS/HELICS team. I joined the security sub-team, and we discussed the various security concerns and test we want to address, especially for ROS. Mentioned primary concerns with man in the middle attacks and potential attackers sneaking in commands over time. During the thursday meeting, we presented our kickoff presentation, and I presented the background info on why our research is necessary. Started to familarize myself with ROS outside of the meetings so I can start on security ASAP.
This is the slide I was tasked with presenting.
<img width="1000" height="500" alt="Welcome Presentation Slide" src="https://github.com/user-attachments/assets/c8c3ea2c-5591-44e0-8281-6e17e4cc6aad" />
## Week Four - 9/11/2025
During the second sub-team meeting, we discussed in detail the tasks of each member, and I started on my task of watching the ROS tutorial videos and getting the docker image working. The complete playlist is https://youtube.com/playlist?list=PLwryRfFlSJT3-v8LAOat2KTGAXtGtmhni&si=UeIONITkxkBy3_NT However when it comes to setting up the docker package, I can't seem to figure it out,  nor do I know exactly what questions to ask for troubleshooting, so I will be asking for help in the next in-person meeting.
## Week Five - 9/18/2025
I was able to figure out some of my docker image issues, but for some reason, I'm still having problems, so I will try to schedule a meeting with someone outside of normal meetings to get my image up and running.
<img width="872" height="432" alt="Docker image issues" src="https://github.com/user-attachments/assets/54e682ee-7b5d-4932-ac86-df2b49a923fa" />
We also learned a good bit about how to navigate in Linux, which was very helpful and adds a lot of important context to instructions.
Lastly, I read through some articles provided by Shrayes on security in ROS to better be prepared for when I finally get the docker image running:
https://csci6433.org/Papers/Anatomy%20of%20an%20ARP%20Poisoning%20Attack%20_%20WatchGuard.pdf
## Week Six - 9/25/2025
I first downloaded wireshark at https://www.wireshark.org/download.html and the in the VIP meeting for this week, we did a really neat wireshark exercise and determined how to identify pretty reasonably a cyber-physical system based off the pattern of which devices are speaking to each other, and the frequency/size of data being sent. Learned a good bit about addresses and how devices tend to communicate on a local network in the process of learning how to generally start investigating a network.
<img width="800" height="500" alt="WireShark" src="https://github.com/user-attachments/assets/dd312e5f-aa5c-4c2c-99f0-fd5f2a1bf9ea" />
I also scheduled a meeting with Sabina outside the normal times to get docker help, currently the issue is the file isn't working for my version of windows.
## Week Seven - 10/2/2025
This week, I worked with Gadriel to pull background information on ROSS security risks, and explained our findings in the midterm paper. I specifically discussed the risks of a physical robot, and the potential for an attacker to send faulty commands, data, and steal data from sensors and cameras. This is the portion in the security background that I contributed.

<img width="538" height="518" alt="midterm paper part" src="https://github.com/user-attachments/assets/6c0d9018-6302-4a84-b124-891c2e1802e1" />

And here is the full paper
https://www.overleaf.com/project/68dd49a8e4c028491a8777b5
## Week Eight - 10/9/2025
This week we presented our midterm powerpoint as attached below, and I specifically edited and presented the background research and proposa lslide once more. The presentation went well as we have progressed well with navigation, building a robot, and setting up to actually perform a Man in the Middle attack.
https://docs.google.com/presentation/d/1xBhMsAR3wtNfLIh9K1_uX6pKQGoEuB4NYjrdfMEJkyo/edit?slide=id.g2bdc21486d8_0_11776#slide=id.g2bdc21486d8_0_11776
## Week Nine - 10/16/2025
This week I was unable to attend the thursday meeting, but the wednesday subteam meeting was helpful and updated Gadriel and I on how the preparation for the MiTM attacks are going with Shrayas. In the meantime, I have redownloaded the entire dockerfile from scratch, but I keep getting a computer architecture issue like before whenever I try to build the image. This is odd because the build has worker for others with windows, so I will likely ask for help and start from scratch again during the next in-person meeting so I'm able to start practicing with the docker image. This week, I am unabble to schedule an additional help meeting due to exams.
![docker build error](https://github.com/user-attachments/assets/6914cef3-413f-46ff-a360-e26c26787657)
## Week Ten - 10/23/2025
Since I'm having computer architecture issues with the build command for the docker image (I'm on windows), I asked Will Cook who was helping us out this week, and was told to install WSL Linux. By running (wsl --install) in powershell, I installed the updated version of WSL. Here is the link with more instructions and details for anyone who is having computer architecture issues https://learn.microsoft.com/en-us/windows/wsl/install
I'm now working to get accustumed to WSL and hopefully use this to pull, build, and run the docker container succesfully without further issues.https://docs.docker.com/desktop/features/wsl/ contains further information about using WSL with docker desktop, along with troubleshooting recommendations which I will be working through over the weekend and until I'm able to get the image working. When trying to build the image once more, I'm no longer getting a computer architecture issue, so I think I'm in a better place, and hopefully it's a much smaller problem now. I will be asking about tips during the subteam meeting now that I think I've fixed the architecture issue.
<img width="2306" height="496" alt="image" src="https://github.com/user-attachments/assets/5c9f3be5-94ab-474e-9200-e245f6ba7133" />
## Week Eleven 10/30/2025
I FINALLY FIGURED OUT MY ARCHITECTURE ISSUE! As a note to anyone experiencing the same problem I was, if your system runs on amd64, you will not be able to build the docker provided by the VIP, as it uses arm64. Instead, install WSL if you have not already done so, and download ROS2 and GAZEBO directly. Alternatively, you can download ROS2 following the instructions on the website right here for Windows. https://docs.ros.org/en/humble/Installation/Windows-Install-Binary.html#downloading-ros-2 Key notes: Make sure to open Windows Powershell in Administrator mode, and install Chocolatey here with https://chocolatey.org/install While I figured out that issue, I do still have many questions and clarifications that I will be asking during the next meeting. 
## Week Twelve 11/6/2025
For the security sub-team, it's vital that i'm running the same package as the rest of the security sub-team and team in general. So i asked Shrayes and got clarification that we are using jazzy. I proceeded with downloading ROS2 a bit, but on the sub-team meeting on Wednesday, I was a little confused about Sabina's suggestion so I need to talk about it with her further next week. I'm also considering the fact that my laptop just may not be a good option for this project, however I do have access to another laptop over Christmas break that could totally be compatable with the dockerfile and be able to build the image as I was hoping. If this is the case, I will switch over to that for VIP tasks. I have a pretty solid understanding of how to troubleshoot some docker issues from this whole experience, so despite my frustrations with STILL having issues, I do feel more comfortable with the overall idea. I've also conttinued to research ARP poisoning for our PEN test, but as for specific directives, we are waiting for Shrayes to finish his first attack.
## Week Thirteen 11/13/2025

