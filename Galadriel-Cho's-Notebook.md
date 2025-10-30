# Fall 2025

## Week 1 - 08/21/25
- Joined the Cyber-Physical Systems Discord
- Learned introductory information about power systems (i.e. substations, distribution systems)
- Learned about simulation: HELICS, PYPOWER

## Week 2 - 08/28/25
- Learned more about how simulation is performed as a part of the Cyber-Physical Systems team (ROS, HELICS) 
- Learned more about the different subteams (device modeling vs ROS/HELICS)
- Determined a weekly meeting time with the ROS/HELICS team

## Week 3 - 09/04/25
- Learned about the Device Modeling team's past work and goals for the semester
- Presented with the ROS/HELICS team on past work and goals for the semester
- Discussed potential security threats (need for encryption, protection from Man-in-the-Middle attacks)
- Joined the security team
- Watched an [introductory ROS video](https://www.youtube.com/watch?v=KAASuA3_4eg&list=PLwryRfFlSJT3-v8LAOat2KTGAXtGtmhni&index=1)
- Learned about the ROS network and the Pub/Sub model of topics and messages between nodes.
- Learned about services, parameters, remapping, launching, packages, workspaces, and Quality of Service (QoS)

- Downloaded the [Docker container](https://hub.docker.com/r/tiryoh/ros2-desktop-vnc) and setup the environment in accordance to the [ROS2 Docs](https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debs.html)

Ran into some issues with mismatched sources (ROS vs ROS2) when trying to run sudo apt upgrade (or update).
<img width="1798" height="119" alt="image" src="https://github.com/user-attachments/assets/9f1ce1ea-148f-4459-837c-2de91fa078b1" />
I changed "ros" to "ros2" in ```sudo vim /etc/apt/sources.list.d/ros2.list```, which fixed the issue and allowed me to upgrade my ROS2 packages.

- Worked through the talker-listener demo listed in the docs

<img width="959" height="472" alt="Screenshot 2025-09-11 113704" src="https://github.com/user-attachments/assets/d7ec2156-92c6-43b9-a662-9bea1cf2c4f6" />

## Week 4 - 09/11/25
- Completed ["Getting Ready to Build Robots with ROS series"](https://www.youtube.com/watch?v=BcjHyhV0kIs&list=PLwryRfFlSJT3-v8LAOat2KTGAXtGtmhni&index=7) by Articulated Robotics
- Learned about how Denial of Service, Man in the Middle, and MAC Flooding is performed through ARP Poisoning Attacks through this [article](https://csci6433.org/Papers/Anatomy%20of%20an%20ARP%20Poisoning%20Attack%20_%20WatchGuard.pdf).

My notes:
**ARP (Address Resolution Protocol)**
An ARP Request: Computer A asks network who has the IP address
An ARP Reply: Computer B tells A they have the IP and discloses its MAC address
A Reverse ARP Request (RARP): Computer A asks who has this MAC address
A RARP Reply: Computer B tells A it has that MAC address and what its IP address is.
All network devices have an ARP table: short-term memory of all the IP addresses and MAC addresses the device has already matched together, so that ARP requests are not repeated
No authentication method: simply trusts that the ARP reply comes from the correct device

ARP Cache Poisoning (ARP Poisoning)
Because  victim’s computer will blindly accept ARP entry into ARP table, can force a gullible computer into thinking any IP is related to any MAC address. Can broadcast faked ARP reply to a network and fool all computers
**Denial of Service**: An operationally significant IP address can be associated with a false MAC address. Your computers believe they know where your default gateway is, but in reality they’re sending a packet to a destination not on the local segment
Hacker cut off network from Internet
**Man in the Middle**: A hacker can intercept network traffic between two devices in your network. Sending a malicious ARP “reply” to your router, associating his computer’s MAC address .Router thinks the hacker’s computer is your computer. Hacker sends malicious ARP reply to your computer, associating his MAC address with router. Now machine thinks the hacker’s computer is your router. hacker turns on IP forwarding, forwarding any network traffic it receives from your computer to the router. intercepting all network traffic, sniffing clear text passwords, hijacking your secured internet sessions
**MAC Flooding**: Aimed at network switches. When certain switches are overload, drop into hub mode where port security features are paused and all network traffic is broadcasted to every computer in network. Flooding switch’s ARP table with spoofed ARP replies, hacker can overload vendor’s switches and packet sniff the network
**Major Mitigating factor**: only local attackers can exploit ARP’s insecurities. Physical access or control of machine on local network needed. Remote exploitation impossible
**Small Networks**: Use static IP addresses and static ARP tables to prevent hackers from adding spoofed ARP entries to devices in network
**Port Security features**
force switch to allow only one MAC address for each physical port. Prevents hackers form changing MAC address of their machine or trying to map more than one MAC address to their machine. Mitigates Man-in-the-middle attacks

- Completed ROS tutorial [playlist](https://www.youtube.com/playlist?list=PLwryRfFlSJT3-v8LAOat2KTGAXtGtmhni)
- Learned about Gazebo, LIDAR, depth cameras, SLAM

## Week 5 - 09/18/25
- Learned the basics of UNIX terminal during class
- Downloaded and set up Wireshark
- Read "Security on ROS: analyzing and exploiting vulnerabilities of ROS-based systems" by Teixeira, Maurell, Drews-Jr and learned about how an ARP Poisoning MITM attack can compromise the confidentiality, integrity, and availability of a ROS system's data

## Week 6 - 09/25/25
- Investigated pcap file of a timing critical system of robot system (taking note of frequent small packets being sent, broadcast messages being favored)
- Familiarized self with past subteam work and technology terms used (GridLab-D, ROS2, Gazebo) by reading last semester's midterm paper "Enhancing Power Line Maintenance through
Integration of ROS and HELICS for Line Inspection Robots"

## Week 6 - 10/2/2025
- Wrote background research section in Fall 2025 Midterm Paper about ARP attacks
- Edited other sections of Fall 2025 Midterm Paper
- Practiced and prepared for Fall 2025 Midterm Presentation

## Week 7 - 10/9/2025
- Presented Fall 2025 Midterm Presentation
- Read up on MitM and ARP attacks in general, particularly came across the paper [“A Comprehensive Approach for Detecting and Handling MitM-ARP Spoofing Attacks”](https://ieeexplore.ieee.org/stamp/stamp.jsp?arnumber=11062892&tag=1
)
- Network host solution to detect MitM-ARP spoofing attack:
   - Based on the destination host’s IP address, capture initial snapshots of the destination host’s MAC address and its maximum RTT from five pings
   - Monitoring: observe ping RTT anomalies within a 1-second time interval. If there is a ping RTT anomaly where the current ping RTT to the destination host is greater than the snapshot ping RTT, then send an ARP request to the destination host.
   - Check for change in MAC address of the destination host in the ARP reply. If there is one, fix the host’s poisoned ARP cache by overwriting the poisoned entry with the previously saved snapshot.
   - To make sure this was correct, the solution should ping the destination host again after using the static ARP entry
- A plus for this solution is that there is no modification to existing ARP, no additional hardware or servers, no complementary protocol, and no installation required on all hosts

## Week 8 - 10/16/2025
- Researched about SROS in order to better understand the security work Shrayes did last semester
- Read through https://ubuntu.com/blog/what-is-sros-2 and other sites, some summarizations:
  - DDS-Security is a spec that defines five plugins:
    - Authentication: verifying the identity of a given domain participant
    - Access Control: enforcing restrictions on DDS-related operations that can be performed by a participant
    - Cryptography: encryption/signing/hashing
    - Logging: providing the ability to audit DDS-Security-related events
    - Data tagging: provide the ability to add tags to data samples
    - ROS 2’s security features only utilize the first three
    - ROS2 uses Data Distribution Service (DDS) as its middleware


