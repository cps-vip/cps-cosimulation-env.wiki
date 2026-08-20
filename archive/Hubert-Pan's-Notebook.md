# Spring 2026
## Week 1 (1/12 - 1/18)
* Completed the Welcome Quiz and decided to join the Device Modeling subteam
* Started researching power grid components
## Week 2 (1/19 - 1/25)
* Joined the cps-vip Github
* Attended the in-person class and discovered there were only two members in Device Modeling (me and Nicholas)
* Decided to stay in the Device Modeling subteam and began browsing the GitHub repository
## Week 3 (1/26 - 2/1)
* Held weekly subteam meeting with Nicholas and decided on possible future meeting times
* Most of the work this week was dedicated to defining tasks for the Kickoff Presentation
* Downloaded [WSL2](https://learn.microsoft.com/en-us/windows/wsl/install)and [Ubuntu](https://www.youtube.com/watch?v=O8KmK3vXl28&t=93s) so I can access Linux on my Windows laptop
<img width="535" height="194" alt="WSL_install_SS" src="https://github.com/user-attachments/assets/16085988-87ae-43c0-9c1c-5c4d803b1f22" />

## Week 4 (2/2 - 2/8)
* Weekly subteam meeting to discuss the procedure for merging the branches in this repo
* Started working on setting up Nix through Ubuntu by following the README
* Step 1: run `$ sh <(curl -s -L https://nixos.org/nix/install) --daemon` in the terminal
<img width="486" height="162" alt="Screenshot 2026-02-04 191251" src="https://github.com/user-attachments/assets/f145e837-002e-4b20-bc3a-bc531a409107" />

* Step 2: clone this repo by running `git clone https://github.com/cps-vip/cps-cosimulation-env.git`
<img width="500" height="85" alt="Screenshot 2026-02-04 191923" src="https://github.com/user-attachments/assets/b47283f7-806e-428a-a34f-420fd6401e33" />

* Step 3: Then, run `sudo nano /etc/nix/nix.conf' to open Nano editing window and then type `experimental-features = nix-command flakes`. Ctrl + O to save and then Ctrl + X to exit.

* Step 4: Run `nix develop` in the same folder the `README.nd` and `flake.nix` files are in
<img width="509" height="410" alt="Screenshot 2026-02-04 192547" src="https://github.com/user-attachments/assets/783bba68-ae5e-40cb-bd31-277b070c9773" />

* Step 5: Run `git submodule update --init --recursive` to initialize and update the git submodules `gridlab-d` and `HELICS`
* Step 6: Run `nix develop` and `make all-install` 

## Week 5 (2/9 - 2/15)
### Followed [Install Docker Engine on Ubuntu](https://docs.docker.com/engine/install/ubuntu/#install-using-the-repository) and [How to Install Docker on Ubuntu Linux](https://www.youtube.com/watch?v=tjqd1Fxo6HQ) to download Docker on my virtual Linux machine (Ubuntu)
* `$ sudo apt update`
* `$ sudo apt install ca-certificates curl`
* `$ ls -la /etc/apt/keyrings/`
* `$ sudo install -m 0755 -d /etc/apt/keyrings`
* `$ sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc`
* `$ sudo chmod a+r /etc/apt/keyrings/docker.asc`
* `$ sudo tee /etc/apt/sources.list.d/docker.sources <<EOF`
* `Types: deb`
* `URIs: https://download.docker.com/linux/ubuntu`
* `Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")`
* `Components: stable`
* `Signed-By: /etc/apt/keyrings/docker.asc`
* `EOF`
* `$ sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin`
* `$ sudo docker run hello-world`
<img width="640" height="333" alt="Screenshot 2026-02-09 184709" src="https://github.com/user-attachments/assets/6d1e96e6-153d-4ae9-8d0f-e73baf73099c" />

## Week 6 (2/16 - 2/22)
Nick helped me set up Git on Ubuntu and add an SSH key
* `sudo apt update`
* `sudo apt install git -y`
* `git config --global user.name "username"`
* `git config --global user.email "email@email.com"`
* `ssh-keygen -t ed25519 -C "email@email.com"`
* `eval "$(ssh-agent -s)"`
* `ssh-add ~/.ssh/id_ed25519`
* `cat ~/.ssh/id_ed25519.pub`
* `ssh -T git@github.com`
* `code .`

Furthered my interest in the PCB design process that the ROS-HELICS team was doing so I downloaded [KiCad](https://www.kicad.org/).
Found this component (Buck Switching Regulator IC Positive Adjustable 0.6V 1 Output 5A) for power management.
<img width="650" height="333" alt="image" src="https://github.com/user-attachments/assets/96a7af38-71aa-4d32-b03d-a0e668b08bb5" />

## Week 7 (2/23 - 3/1)
* Mainly worked on finalizing the midterm presentation this week
* In order to merge the branches, we first went through the commit history in the "piperr" and "Device_modeling_subteam01" branches and found that they split off after October 31, 2025
<img width="1062" height="300" alt="Screenshot 2026-02-25 110802" src="https://github.com/user-attachments/assets/e3d3ff48-323f-497c-99f3-3544c819cb52" />
<img width="1062" height="300" alt="Screenshot 2026-02-25 110828" src="https://github.com/user-attachments/assets/56f9c40a-8e7e-4033-a798-a3e64ed6ce9b" />
* Because these two are the most similar and relevant branches, we will focus on merging them first

## Week 8 (3/2 - 3/8)
* We found that the "Networking_team" branch split off after January 30, 2025 so merging this branch with the other two will be more challenging.
<img width="950" height="600" alt="Screenshot 2026-02-25 111610" src="https://github.com/user-attachments/assets/cc4f56c9-2732-49be-b9e5-9081614902bf" />

* In order to merge these branches, I began familiarizing myself with Git Push and Pull commands through this [tutorial](https://www.datacamp.com/tutorial/git-push-pull)

## Week 9 (3/9 - 3/15)
* Met with Nick and went through the process of creating the new branch (device_modeling_team)
* Followed these steps to build the Docker image and run the Docker container
<img width="670" height="240" alt="image" src="https://github.com/user-attachments/assets/d216769f-7329-46fc-8483-f87d5a19be5e" />

* Running ./setup.sh errored
<img width="950" height="500" alt="Screenshot 2026-03-11 222816" src="https://github.com/user-attachments/assets/ef462150-d718-4b2a-b4f3-10f9785406ee" />

## Week 10 (3/16 - 3/22)
* Received the Raspberry Pi this week and attempted to complete the [network setup](https://github.com/cps-vip/raspi/wiki/Network-Setup)
* A networking bug was discovered in the original Raspberry Pi image
* Followed Hayden's instructions to reimage the Raspberry Pi by downloading the new image and unzipping the new image file
* Inserted the Raspberry Pi's microSD card into my computer
* Downloaded [balenaEtcher](https://etcher.balena.io/) to write the new image onto the microSD card
* Attempted the network setup instructions again and ran into this error
<img width="503" height="186" alt="Screenshot 2026-04-01 115543" src="https://github.com/user-attachments/assets/85ced59f-a794-442c-91ba-9678ea856c5a" />

## Week 11 (3/23 - 3/29)
* Spring Break

## Week 12 (3/30 - 4/5)
* Met with Nick and merged the piperr branch into our new device_modeling_team branch
<img width="634" height="204" alt="Screenshot 2026-04-01 121618" src="https://github.com/user-attachments/assets/40e61e87-2d04-4af2-964d-db79583fee32" />

* Troubleshooted the Raspberry Pi network issues in class, but still faced the same issues
<img width="937" height="156" alt="image" src="https://github.com/user-attachments/assets/002036e8-3b08-4688-a3ec-eb169dab11ca" />
<img width="697" height="248" alt="image" src="https://github.com/user-attachments/assets/eb45fb84-df39-41eb-8f49-8847362c7ac6" />

## Week 13 (4/6 - 4/12)
* Followed the same steps in Week 9, ./setup.sh reached 48% and then started sending fatal error messages
<img width="1040" height="524" alt="image" src="https://github.com/user-attachments/assets/7636cea5-0c12-4ad7-8a4a-f4dedb2b2eef" />

* Followed instructions in the # helpdesk channel in the discord
* Run using **Admin** Powershell on Windows

`netsh advfirewall firewall add rule name="ICMP Allow" protocol=icmpv4:8,any dir=in action=allow`

`Restart-Service SharedAccess`

`Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" -Name "IPEnableRouter" -Value 1`

* The first picture shows running the commands without running as Administrator, but the commands work when running as administrator
<img width="1090" height="365" alt="Screenshot 2026-04-09 154306" src="https://github.com/user-attachments/assets/31fd0164-0927-4f73-8227-13bd536ca6f1" />

<img width="1087" height="295" alt="Screenshot 2026-04-09 154759" src="https://github.com/user-attachments/assets/5ec565ec-b7c9-4557-aabb-4a74ade5a586" />

## Week 14 (4/13 - 4/19)
* Focused on getting the Raspberry Pi Network Setup working
* Sam worked through it and got it to work using some combination of the commands, disabling sharing, unplugging the pi, plugging pi back in, enabling sharing again
<img width="680" height="460" alt="Screenshot 2026-04-09 161713" src="https://github.com/user-attachments/assets/ecff3a5f-fc5a-4929-bd31-cd022e3205da" />
<img width="573" height="442" alt="Screenshot 2026-04-09 161750" src="https://github.com/user-attachments/assets/f1c8ae16-09ee-41e6-a4ee-45d81ac4bbdf" />

## Week 15 (4/20 - 4-26)
* Completed and presented Final Presentation
* Successfully cloned the cps-cosimulation-env repo in to the Raspberry Pi
<img width="949" height="204" alt="Screenshot 2026-04-22 172509" src="https://github.com/user-attachments/assets/4bc722bc-25a1-4426-8eea-50e994e0355d" />

### Steps to get Network Setup working for Raspberry Pi (For Windows OS)
* First, follow the network setup instructions and execute the Powershell commands in Administrator Powershell
* Then, try testing (which probably won't work), then disable sharing for wifi and follow network setup instructions and execute the Powershell commands again
* Try testing it (which probably won't work again), then turn on sharing for wifi and follow the network setup instructions and execute Powershell commands
* Try testing it and hopefully it will work now