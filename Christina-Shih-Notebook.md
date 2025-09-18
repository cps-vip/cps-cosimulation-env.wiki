# Spring 2025
## Week 1: 1/9-1/16
* Virtually attended first class of semester, learned about the different subteams and started thinking about which specific team I wanted to join

## Week 2: 1/16-1/23
* Decided which subteam I wanted to be a part of within device modeling (devices)
* Completed Kickoff Presentation
* Did research into DNP3 networking protocol
https://www.dpstele.com/dnp3/index.php

## Week 3: 1/23-1/30
* Completed Github Setup (for co-simulation environment)
* Did more research into the project by reading through notebooks https://github.com/cps-vip/cps-cosimulation-env/wiki/Xin-Zhao-Notebook#power-system
* Going to look into specific substation devices this upcoming week to choose which device I want to work on.
<img width="678" alt="Screenshot 2025-01-30 at 2 54 56 PM" src="https://github.com/user-attachments/assets/ee0b2061-5a5b-4a92-9c1f-396d881a4cf5" />

## Week 4: 1/30-2/6
* Got familiar with the existing device models that the device modeling subteam has already completed
* Poked around Github to read through the implementation and thinking about what I can do to add to them
* Thinking about writing test cases for existing models (but there's no way to actually run the tests...)

## Week 5: 2/6-2/13
* Discussed with my subteam what can be done at the moment
* Device modeling should be completed by the end of the semester, Maria and Chungman already working on the rest of the device models
* Looked into encryption for the existing device models

## Week 6: 2/13-2/20
* Research paper draft due 2/20
* Researched AES-GCM-256 encryption for device models specifically, and why AES-GCM-256 should be used over other methods of encryption. Found that it is best for securing large amounts of traffic while ensuring that overhead is minimized, a
https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-82r3.pdf
https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-38d.pdf

## Week 7: 2/20-2/27
* Discussed with Kaden and Sam the usefulness of encrypting device data and how to go about implementation
* Kaden suggested looking into disk encryption for the data at rest rather than AES encryption

## Week 8: 2/27-3/6
* Researched into disk encryption and how it would be implemented to secure data at rest
* https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-111.pdf
* Disk encryption would be very hard to implement at this stage of the design process, but can be looked into in the future

## Week 9: 3/6-3/13
* Kaden and I had a conversation about the DNP3 integration into the device models, and explored the documentation together to gain a better understanding of how our teams could work together to implement it. 
* https://docs.stepfunc.io/dnp3/1.6.0/rust/dnp3/app/enum.Variation.html

## Week 10: 3/13-3/20
spring break, no device modeling team meeting

## Week 11: 3/20-3/27
* Outlined what variables needed to be updated for DNP3 implementation
* Outlined which priorities should be assigned to device models for different cases

## Week 12: 3/27-4/3
* Outlined which variations should be assigned for each device data point

## Week 13: 4/3-4/10
* Haven't had much time to work on anything recently, as I was away for a week for Collegiate Club Fencing Championships.

## Week 14: 4/10-4/17
* Final presentation on 4/17
* Introduced the device modeling subteam during the presentation and the purpose of the VIP

## Week 15: 4/17-4/24
* Wrote up the DNP3 APIs for devices portion for the final research paper, including information from the DNP3 Protocol Primer
 https://www.dnp.org/Portals/0/AboutUs/DNP3%20Primer%20Rev%20A.pdf

# Fall 2025
## Week 1: 8/20-8/27
* As this was the last week of my internship, I was unable to attend class.

## Week 2: 8/27-9/3
* Team prepared for the kickoff presentation, I decided to switch from the Devices team to the Security team.

## Week 3: 9/3-9/10
* Started doing research into network security, looking into common vulnerabilities in DNP3 and the Sel-751 relay device & how it can be implemented in our existing device models.
* DNP3 vulnerabilities: https://ieeexplore.ieee.org/document/9850291
* SEL751: https://www.mdpi.com/1996-1073/18/17/4691?

## Week 4: 9/10-9/17
* Continuing research into DNP3, security team decided to start doing research into vulnerabilities in existing device models. I am looking into the bay level devices, specifically the switchgear and bay controller. Talked to the device modeling team and they said the device models aren't based off of any specific device versions, so have just been doing general research into the devices used in real-world substations.
* Switchgear:
    * https://library.e.abb.com/public/cad573a9299c439db36c27d7953d8c55/1TGD082018B0201%20Low%20Voltage%20Switchgear%20cyber%20security%20aspects_white%20paper.pdf?x-sign=6YLeWdCYw1WvhhYZqef7DFUHM8MtEPwy1u9y2uv0DqsRBxbc94LaBvU2tgaulxd%2f
    * Key takeaways: controlling authorization is extremely important (no default credentials), minimize open ports that the switchgear is allowed to communicate on, use an allowlist instead of a blocklist.

## Week 5: 9/17-9/24
* Bay Controller:
    * https://www.nozominetworks.com/blog/five-vulnerabilities-on-sel-451-allow-authentication-bypass-and-dos