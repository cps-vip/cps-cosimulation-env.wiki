

# 8/29/24
Fresh start. 
Currently running Kali instead of Windows for the OS. Hopefully will be better, make reinstalling the packages easier. Currently listening to the overview of the course. Grouped back into the Device Modeling Subteam and now am working on general details for the team.

# 9/5/24
No new notes, just prepped the presentation

# 9/12/24
Attempted to prep nix again, using the Kali distro of Linux. Currently facing the issue of: 
![image](https://github.com/user-attachments/assets/a80033de-715d-4143-9603-9632b2a8d27c)

Solve is [found here](https://discourse.nixos.org/t/nix-var-nix-daemon-socket-socket-permission-denied/39142)

![image](https://github.com/user-attachments/assets/cb170d9c-3f19-4679-8d3c-caf1fa86fd64)

Will ask to add me to the nix-users list.

The HELICS and gridlab-d submodules should be updated and cloned.

## Brief Update:

The command for adding yourself to nix should be: 

`sudo usermod -aG nix-users (your user here)`

Issues with nix, another permission error, reinstalled it using the 

https://nix.dev/manual/nix/2.18/installation/uninstall

Other issue I faced: I ran `make all-install` after running `nix develop` and my laptop effectively exploded. You have to open the Makefile in the repository (I ran `nano Makefile`), and remove the `-js` and the following command (the thing that starts with ` $(...)`).

***

# 1/28:
Created Notebook

# 1/31:
Attempted to install nix, was unsuccessful. Tutorials online were not very helpful because I did not know which terminal to use or how to access it, and tutorials at that level presume that you are aware of basic elements such as that.

# 2/1:
Nix installed with the help of some individuals in class, notably I have to use the WSL app rather than command prompt. In addition, steps 5 and 6 are outdated and are not necessary anymore.

# 2/8: 
Have been struggling to get the nix develop command to run, think I may not have enough space on my laptop. Will clear out 40 GB of RAM to try and run it later with the "make all-install" command.

#2/15:
Tried to build today, a lot of stuff got spat at me from the terminal, nix develop is still not working for me

Got Sam to try and help me here is a brief overview of what he tried:
- tried to make new directory to try and run things
- apparently one of three submodules was misbehaving:
 - we fixed this by updating the other two submodules (not the one misbehaving), this way when running "make all install", we did not run into the misbehaving submodule.

I am for sure able to access nix, you can tell because (cps-cosim-env) appears to the left of the root command.

Now talked to Will since "make all install" failed, apparently not enough swap space. I have a lot of memory remaining (66 GB), but WSL is not using it.
Fix this by creating new file called .wslconfig in my user profile (in File Explorer), then edited with a text editor to say 
[wsl2]
swap=32G

