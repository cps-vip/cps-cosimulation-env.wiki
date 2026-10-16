# VIP Linux Server

We have a server for our VIP class that can be used to run tools and access hardware. This also provides common development environment for simulation tools and software side channel experiments.

The Linux server must be accessed through GT's VPN. It's IP address is 130.207.202.21. Email me to request an account. Include your GT username

Currently, it can be accessed via the Remote Desktop Protocol (RDP) or SSH. Tutorials for both are included below. Tool specific tutorials will also be linked to help you run tools like Vivado.

If you are new to the Linux command line, I recommend going through this tutorial: [https://ryanstutorials.net/linuxtutorial/]


**Disclaimer** AI was used to write most of the Remote Desktop setup guide. If you spot anything that's wrong, feel free to edit this page and correct it.


## Table of Contents

1. [Tool Tutorials](#tool-tutorials)
2. [Remote Desktop Setup](#remote-desktop-setup)
   - [Guacamole (Web Browser - All OS's)](#guacamole-web-browser---all-oss)
   - [Windows (RDP)](#windows-rdp)
   - [Mac (RDP)](#mac-rdp)
   - [Linux (RDP)](#linux-rdp)
3. [SSH Tutorial (Advanced)](#ssh-tutorial-advanced)
   - [SSH Configs](#ssh-configs)
   - [SSH Keys](#ssh-keys)
   - [X-Forwarding](#x-forwarding)
     - [Installing an X11 Server](#installing-an-x11-server)
       - [Windows](#windows)
       - [Mac](#mac)
     - [X-Forwarding Test](#x-forwarding-test)
     - [X-Forwarding Troubleshooting/Tips](#x-forwarding-troubleshootingtips)
   - [Development over SSH](#development-over-ssh)
     - [Setting Up SSH on VS Code](#setting-up-ssh-on-vs-code)



# Tool Tutorials

These tutorials will help you get tools up and running on the class Linux server.

1. [Vivado](Vivado-Tutorial.md)

# Remote Desktop Setup

Once you are connected to the GT VPN, you can access the classroom server's desktop to use text editors, run code, and interact with GUI programs. You can use either a web browser via Guacamole or your operating system's native RDP client.

## Guacamole (Web Browser - All OS's)

Guacamole lets you access the desktop directly inside your web browser without installing any extra software. This is the easiest method if you do not want to configure a local RDP client.

1. Make sure you are connected to the GT VPN, then go to [https://130.207.202.21/](https://130.207.202.21/)
2. The server uses a self-signed certificate, which your browser will flag as a security risk. 
    1. In Chrome or Edge, click "Advanced" and then click "Proceed to 130.207.202.21 (unsafe)".
    2. In Firefox, click "Advanced", click "Accept the Risk and Continue".
    3. In Safari, click "Show Details" and click "visit this website".
3. Log into Guacamole using the shared classroom credentials:
    1. Username: `student`
    2. Password: `cpsvip42`
4. Click on the desktop connection tile to launch the session.
5. When the XRDP login window appears, enter your personal Linux username and password.


## Windows (RDP)

This guide assumes you are using Windows 11 with the built-in Remote Desktop client.

1. Open the start menu and search for "Remote Desktop Connection".
2. In the computer field, enter `130.207.202.21`.
3. Click "Connect". If a certificate warning pops up warning you about an untrusted or unverified certificate, click "Yes" or "Continue" to proceed.
4. A login window will appear asking for your credentials. Enter your personal Linux username and password, then click OK.


## Mac (RDP)

1. Install the official Microsoft "Windows App" (formerly Microsoft Remote Desktop) from the Mac App Store.
2. Open the app and click "+" to add a new PC.
3. In the PC name field, enter `130.207.202.21`.
4. Save the connection and double-click the tile to launch it.
5. Accept any certificate verification warnings that appear.
6. When the XRDP prompt opens, enter your personal Linux username and password.

## Linux (RDP)

1. Open your preferred RDP client (Remmina is pre-installed on many distros, or you can install it via your package manager).
2. Create a new connection, set the protocol to **RDP**, and enter `130.207.202.21` as the server address.
3. Click connect. Accept the certificate warning when prompted.
4. Enter your personal Linux username and password in the XRDP login prompt.

**Notes:**
- Ensure your client is set to ignore or accept self-signed certificates if it blocks the connection outright.


# SSH Tutorial (Advanced)

SSH (**S**ecure **Sh**ell) allows you to securely access a remote terminal over a network. The command should be available by default on all up-to-date Windows and MacOS computers. The most straightforward way to SSH into the VIP server is to run the following command in the system terminal.

```bash
ssh <username>@130.207.202.21
```

The command will prompt for your password, and, if entered correctly, you will be logged in to a remote bash terminal on the VIP server.

## SSH Configs

If you don't want to type out your username/IP address each time, you can create a bash config. To do so, first create a file at <Home Directory>/.ssh/config. Then add the following entry and save the file.

```ssh-config
Host vip
   HostName 130.207.202.21
   User <username>
   ForwardX11Trusted yes
```

You can then login with

```bash
ssh vip
```

## SSH keys

To avoid typing in your password everytime you SSH, you can generate a SSH key. This can be done with

```bash
ssh-keygen
```

Then keep pressing enter to select all the default options. To copy your public key to the VIP server, you'll have to run

```bash
ssh-copy-id <username>@130.207.202.21
```

or if you setup your ssh config

```bash
ssh-copy-id vip
```

**Note** that Windows users will have to have either git bash or an updated version of OpenSSH installed for the ssh-copy-id command to work.

## X-Fowarding

X-Forwarding will allow you to open up graphical user interface (GUI) programs on the server.

To enable X-Forwarding over SSH, you have to add the `-Y` flag

First we have to add a flag:

```bash
ssh -Y <username>@130.207.202.21
```

or if you have the `ForwardX11Trusted yes` included in your SSH config file, you can just do 

```bash
ssh vip
```

However, even with this flag/config, you need to install an X11 server before you can get X-Forwarding working.

### Installing an X11 Server

First, we need to make sure we have an X11 server on our host machine. X11 is a protocol Linux uses to display graphical applications, and so the VIP server needs an X11 server it can connect to on your computer to send the graphical programs to.

Links on how to install X11-servers on Windows and Mac can be found below.

#### Windows

The recommended way to get an X11-server running on Windows is to install the Windows Subsystem for Linux or (WSL). This is a lightweight Linux VM that is built by Microsoft to integrate directly into Windows. WSL2 includes a built-in X11 server.

Instructions on how to install WSL2 can be found here: https://learn.microsoft.com/en-us/windows/wsl/install

Once installed, you will use WSL to SSH into the server, instead of cmd/PowerShell (you will also have to re-setup your SSH config on the WSL2 side).

If you do not want to install WSL2, you can also install and configure a standalone X11 Server: [VcXsrv](https://vcxsrv.com/).

#### Mac

Mac uses XQuartz as it's the previously-official (but now community supported) X11 Server. The steps are as follows:

1. Download XQuartz from www.xquartz.org.
2. Install XQuartz.
3. Make sure XQuartz is running whenever you SSH into the server.

#### X-Forwarding test

Now that you have the an X11-server up and running you can test it by SSHing into the server.

```bash
ssh -Y <username>@130.207.202.21
```

and running

```bash
xeyes
```

If you've done everything correctly you should see a pair of eyes that are always looking at your mouse.

Congratulations! You can now run any graphical program over SSH on the server.

#### X-Forwarding Troubleshooting/Tips

1. Error: Error: Can't open display: or DISPLAY is not set

Windows: Ensure VcXsrv/Xming is actively running in your system tray (bottom-right corner near the clock) before opening your SSH session.

Mac: Ensure you logged out and back in after installing XQuartz. Try running export DISPLAY=:0 before starting your SSH session if it fails.

2. Graphics are very laggy/slow

X11 sends graphics commands over the network. If your internet connection is slow or off-campus, windows may lag.

Enable compression by adding the -C flag to your SSH command:

ssh -YC <username>@130.207.202.21


Alternatively, ask your professor or TA if your server supports VS Code Remote - SSH or Jupyter Notebooks, which are usually much faster over remote connections than X11.

3. "Permission denied" or Security Errors

Try using -X instead of -Y:

ssh -X <username>@130.207.202.21


(The -Y flag enables "Trusted X11 Forwarding", which bypasses security controls that sometimes block X11 applications on modern OS versions).

## Development over SSH

Now that you've connected to SSH, how do you edit files?

One way is by using a command line text editor, such as [vim](https://en.wikipedia.org/wiki/Vim_(text_editor)). While some claim these CLI (command line interface) editors boost productivity, they have a rather steep learning curve.

Instead, I recommend using an IDE with an SSH plugin. There are many such IDEs out there, but my personal favorite is the lightweight VS Code.

### Setting Up SSH on VS Code

VS Code is a lightweight IDE (not to be confused with Visual Studio Code) that allows you to add functionality through extensions. One such extension is the `Remote - SSH` extension. This extension allows you to access and edit files and directories over SSH using VS Code running on your host machine.

Here's how to get SSH w/ VS Code up and running:

1. [Download](https://code.visualstudio.com/download) and install VS Code.
2. [Install the "Remote - SSH" extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-ssh)
3. Click on the remote explorer icon in the sidebar:

<img src="https://code.visualstudio.com/assets/blogs/2019/07/25/remote-on-activity-bar.png" alt="drawing" width="200"/>

4. If you've set up an SSH config file, the server's connection will appear in this window automatically. 
Alternatively you can add it manually with the plus button at the top of the remote explorer window.
5. Click on the + window icon next to the server's name to open up a remote VS Code session.

<img src="https://code.visualstudio.com/assets/docs/remote/ssh/ssh-explorer-connect.png" width=200>