**Week of 4-23**

**Week of 4-16**

**Week of 4-9**

**Week of 4-2**

**Week of 3-26: Spring Break**

**Week of 3-19**

**Week of 3-12**

**Week of 3-5**

Got it working after reinstallation and followed through steps Gala went through to set up disk encryption experimentation on the raspberry pi os within the VM.

1. Added new virtual disk and ran lsblk command to see that the device was added properly.
2. Ran update and installation for cryptsetup before proceeding.
3. Ran sudo cryptsetup luksFormat /dev/sdb (sdb name of added device) to start luks. Had to use sudo since all disk ops needed kernel access.
4. Set up the file system mount by using cryptsetup open, giving the new mapping a name, creating a new ext4 on the disk, and mounted the decrypted disk onto the new file system so that anything put in the encrypted file system would then be encrypted. 

**Week of 2-26**

Still attempting to follow rasp pi OS tutorial and cannot get it to accept set credentials on ssh.

Tried to restart and ended up reinstalling over the weekend. 

In the meantime did more research on how the disk encryption process would translate from the VM OS to the physical device. Found that same cryptsetup/LUKS commands work but kernel modules and boot process differ. 

The physical Pi uses its own bootloader and the firmare loads from the SD cards partition before the kernel which means we have to leave /boot unencrypted.

**Week of 2-19**

Followed Rasp Pi OS tutorial as well https://roboticsbackend.com/install-raspbian-desktop-on-a-virtual-machine-virtualbox/#Virtual_Machine_Name_and_type

Installation was about 3 hours and was unable to make significant progress afterward. Will ask about how to use it more effectively next class.

We are waiting for physical headless raspberry pi that were ordered to arrive so that after we figure out disk encryption on rasp pi OS we can apply knowledge to physical raspberry pi.

**Week of 2-12**

Installed VirtualBox; created Ubuntu Desktop 24.04 LTS VM with minimal resources (2 GB RAM, 1 core, 15 GB disk)

Helped troubleshot black screen issue by switching graphics controller to VBoxSVGA, increasing video memory, disabling 3D acceleration, and booting in safe graphics mode.

Did general Vbox research:

VirtualBox = free, open-source hypervisor for running virtual machines on your host OS

Safe environment to experiment with disk encryption before touching a physical Pi

lsblk inside the VM to verify virtual disks are recognized before encrypting

**Week of 2-5**

Read through paper Galadriel found about LUKS disk encryption: [paper on full disk encryption with LUKS](https://eprint.iacr.org/2016/274.pdf)

Did research on raspberry pi emulation and how to use headless raspberry.

Headless = no monitor, keyboard, or mouse — all interaction over the network
Pre-configure before first boot via Raspberry Pi Imager: set hostname, enable SSH, add Wi-Fi credentials, set username/password.

Key tools: raspi-config, cryptsetup, dropbear-initramfs, initramfs-tools

**Week of 1-29**

Formally joined Disk Encryption subteam, and did basic background research on disk encryption, specifically for raspberry pi.

Studied LUKS architecture: two-level key hierarchy (master key + user keys), anti-forensic splitter, salt + key derivation functions, iteration count tuning.

Compared LUKS1 vs LUKS2 header formats and discussed why LUKS2 is now the default in cryptsetup.

Sources: The original LUKS spec (https://gitlab.com/cryptsetup/cryptsetup/-/wikis/LUKS-standard/on-disk-format.pdf), the cryptsetup FAQ (https://gitlab.com/cryptsetup/cryptsetup/-/wikis/FrequentlyAskedQuestions), dm-crypt page (https://wiki.archlinux.org/title/Dm-crypt)

**Week of 1-22**

Switched from networking subteam to device security subteam.

Will decide what specific team within device security I will join next week.

Either PUF, Side Channel, or Disk Encryption subteams, leaning towards side channel or disk encryption.

Will do preliminary research on each of the teams and what type of work they would entail.

Deleted remaining files from time in network subteam, if I need to set the VM back up later I will follow Kaden tutorials again.

------------------------------
Start of Spring 2026 Semester
------------------------------
Week of - 4/24/2025

No class, finals week. Finalized notebook by reformatting all weeks to have the same syntax (same spacing between entries, confirmed all dates, compared wiki entries with rubric on Canvas). I finished my portion of the final paper by restructuring and confirming all content in the executive summary portion.

Executive Summary before:
![executive summary before](https://github.com/user-attachments/assets/15bbc72a-69ed-4abe-ae72-8dac5586d97f)

Executive Summary after: 
![executive summary after](https://github.com/user-attachments/assets/b91d6c0b-e2d1-4f0f-866c-71ac5cecae25)

Week of - 4/17/2025

Began working on my portion of final paper, however, had to wait until later to finish executive summary portion as it is dependant on the other changes made to the paper by other group members.

Presented a networking team slide in class in final presentation on tasks completed by the networking team and future goals for the networking team.

Week of - 4/10/2025

Began working on slides for final presentation, working on networking presentation section as well as conclusion slides for networking portion.

Met with instructor over discord to help fix issue with password permission. Attempted to change share file permissions again, and attempted to verify ip address across files and on my machine, however none of the changes fixed the issue. Will do more reseach as to how I can debug and will get more help from instructor next class in person.

Week of - 4/3/2025

Scheduled meeting with over discord with instructor to fix password permission issue. In class attempted to do debugging research using past stackoverflow entries from people with similar issues, however did not find a fix for my issue.

Redid steps from Kaden's VM installation guide from beginning to potentially fix issue with changes done by editing files with vim. Followed steps all the way through to the point in which I have to enter my machine's password but could not get the permissions to work. Will leave as is until meeting with instructor.

Week of - 3/27/2025

Read ControlHandler interface DNP3 1.6.0 documentation, specifically noted sections on handling select and handling operate. 

Read through Kaden's explanation of DNP3 outstation on how to write callback functions using python callback functions. From what I gathered it seems that in a real world scenario the substation will have to be given function pointers to appropriately act on the information given. This is important for my tasks specifically and in the DNP3 example because it gives me a better understanding of why some of the code is structured the way it is. For example:
This code - dnp3_outstation_t* add_outstation(dnp3_outstation_server_t *server, dnp3_address_filter_t *filter, dnp3_outstation_config_t *config) {
    dnp3_outstation_t *outstation = NULL;
    dnp3_param_error_t err = dnp3_outstation_server_add_outstation(
        server,
        *config,
        get_outstation_application(),
        get_outstation_information(),
        get_control_handler(),
        get_connection_state_listener(),
        filter,
        &outstation
    );
...

Shows the function pointers that are called when a new value is received (callback functions). 

Week of - 3/20/2025

Week of spring break, did slight research on password permission issue, but did not find anything of note.

Week of - 3/13/2025

In class Kaden attemped to help with VM installation issue and find qemu workaround for VM installation. Trying to download different VM to avoid permission issue, left overnight to download.

Met with group on discord to discuss progress with tasks and then met with Kaden after to attempt to fix VM password issue and share file permissions. Also had vim functions and keybinds explained to me in more depth to hopefully be able to do work in vim myself at a later date. 

Read Database documentation on DNP3 1.6.0. I now understand the two different database access methods, as well as how to add points to database. 

Week of - 3/6/2025

Reviewed individual feedback for midterm notebook check and made changes as necessary. Added more information retrospectively to some entries and made sure to begin keeping better note of work done for the future. 

Met with group again and discussed how to move forward with tasks even though I am unable to finish VM installation. Kaden instructed me to skip steps to "next steps section" in VM installation guide. Continued until the end CPS-cosimulation-env steps command nix develop, waiting for download.

Left computer overnight to download nix and did make all-install command, left again overnight to download.

Week of - 2/27/2025

Worked on conclusion slide for midterm presentation. Met with Kaden to attempt to debug password issue. Tried to work around by changing share file permissions to allow read and write from everyone but did not solve issue. Attempted to use vim to change file path to different share location, did not work. Kaden explained some vim functions to me and now I feel that I have a better understanding of how to change files using it.

Presented midterm presentation slides on my task in networking section and portion of conclusion section. Continued working on trying to find workaround for password issue but did not find anything applicable to my situation.


Week of - 2/20/2025

Assigned myself executive summary portion of midterm paper, however, paper link no longer worked for me so had to ask for new link. 

Kaden distributed tasks for semester. Task 1 required for everyone, I was assigned task 2. Attempted to get DNP3 example repo running for task 1 but ran into same password issue when trying to run VM. Attempting to find workaround by using seperate VM but need help with installation. Read over C code in vim in an attempt to begin task 2 but share directory was not working so I could not actually make changes.

Completed web based peer evaluations as well as finalizing changes made to midterm paper before sumission.


Week of - 2/13/2025

Continued following along with Kaden's VM installation instructions, but got stuck on step 16, password for machine did not work, was given a permission error. Attempted to debug by running powershell in administrative mode but did not work. Attempted to debug in class with Kaden by changing permissions on share folder, did not work. More research to be done on issue.

Read portion of dnp3 library documentation and watched as other group members ran DNP3 example repo in class. Met with group on discord and discussed upcoming paper, work to be divied up next week.

Also reviewed feedback on notebook so far and made changes as necessary. 

Week of - 2/6/2025

Formally joined networking subdivision of Device Modeling team. Networking Team did not meet this week. Followed github cosimulation guide to best of ability with help in class. Currently attempting to install through powershell following steps on github installation guide. Followed discord correspondence and now downloading VM xfce4.

Week of - 1/30/2025

Device Modeling team did not meet this week, however I looked through the resources in the discord and through Vidur's notebook to somewhat acquaint myself with what the team is doing.

Met the group in person for the first time and introduced myself to the Device Modeling and Networking subteams, as of right now I'm not sure what subteam I am actually going to be working with. Networking subteam was working on trying to figure out how to run DNP3 protocals on a VM on architecture other than linux (Mac and Windows OS).

Week of - 1/23/2025

Attended kickoff presentation for ROS Helics and Device Modeling teams. Decided to work with device modeling team as the information presented seemed to be more in accordance with my prior knowledge and future interests. Joined discord and github as well as started notebook.