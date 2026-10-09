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

XForwarding will allow you to open up GUI programs on the server.

