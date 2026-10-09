# VIP Linux Server

We have a server for our VIP class that can be used to run tools and access hardware. This also provides common development environment for simulation tools and software side channel experiments.

The Linux server must be accessed through GT's VPN. It's IP address is 130.207.202.4. Email me to request an account. Include your GT username

Currently, it can only be accessed via SSH. The tutorials below will help you setup SSH and XForwarding. Tool specific tutorials will also be linked to help you run tools like Vivado.

If you are new to the Linux command line, I recommend going through this tutorial: [https://ryanstutorials.net/linuxtutorial/]

**Note:** Currently, we are borrowing a server from another VIP class. We will hopefully have our own server soon. Until then, we are limited in software versions and attaching hardware.

## SSH Tutorial

SSH (**S**ecure **Sh**ell) allows you to securely access a remote terminal over a network. The command should be available by default on all up-to-date Windows and MacOS compuaters. The most straightforward way to SSH into the VIP server is to run the following command in the system terminal.

```bash
ssh <username>@130.207.202.4
```

The command will prompt for your password, and, if entered correctly, you will be logged in to a remote bash terminal on the VIP server.

### SSH Configs

If you don't want to type out your username/IP address each time, you can create a bash config. To do so, first create a file at <Home Directory>/.ssh/config. Then add the following entry and save the file.

```ssh-config
Host vip
   HostName 130.207.202.4
   User <username>
   ForwardX11 yes
```

You can then login with

```bash
ssh vip
```

### SSH keys

To avoid typing in your password everytime you SSH, you can generate a SSH key. This can be done with

```bash
ssh-keygen
```

Then keep pressing enter to select all the default options. To copy your public key to the VIP server, you'll have to run

```bash
ssh-copy-id <username>@130.207.202.4
```

or if you setup your ssh config

```bash
ssh-copy-id vip
```

**Note** that Windows users will have to have either git bash or an updated version of OpenSSH installed for the ssh-copy-id command to work.

## XFowarding

XForwarding will allow you to open up graphical user interface (GUI) programs on the server.

What if you want to run to run commands that use Graphical User Interfaces (GUIs)? Well now it gets a little bit more complicated.

First we have to add a flag:

```bash
ssh -X pi@192.168.2.2
```

The `-X` flag simply tells the Pi to allow for X-Forwarding. Easy, right?

...Wrong! We also need to make sure our host machine has an X11 Server running, or commands for GUI programs will error out, even with the `-X` flag.

### Installing an X11 Server

First, we need to make sure we have an X11 server on our host machine. X11 is a protocol Linux uses to display graphical applications, and so the Pi needs an X11 server it can connect to on your computer to send the graphical programs to.

Links on how to install X11-servers on Windows and Mac can be found below.

#### Windows

The recommended way to get an X11-server running on Windows is to install the Windows Subsystem for Linux or (WSL). This is a lightweight Linux VM that is built by Microsoft to integrate directly into Windows. WSL2 includes a built-in X11 server.

Instructions on how to install WSL2 can be found here: https://learn.microsoft.com/en-us/windows/wsl/install

Once installed, you will use WSL to SSH into the Pi, instead of cmd/PowerShell.

If you do not want to install WSL2, you can also install and configure a standalone X11 Server: [VcXsrv](https://vcxsrv.com/).

#### Mac

Mac uses XQuartz as it's once-official (but now community supported) X11 Server. Luckily, setting XQuartz is a lot easier than whatever those Windows people have to do. The steps are as follows:

1. Download XQuartz from www.xquartz.org.
2. Install XQuartz.
3. Make sure XQuartz is running whenever you SSH into the Pi.

#### X-Forwarding test

Now that you have the an X11-server up and running you can test it by SSHing into the Pi

```bash
ssh -X pi@192.168.2.2
```

and running

```bash
xeyes
```

If you've done everything correctly you should see a pair of eyes that are always looking at your mouse.

Congratulations! You can now run any command on the Pi 

