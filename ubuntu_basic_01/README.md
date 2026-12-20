# Lab 01: Getting Started with Vagrant

## Objective

Learn how to create and manage a Linux virtual machine using Vagrant and VirtualBox.

## Technologies
   - Vagrant
   - VirtualBox
   - Linux
   - Git

## What I Learned
   What Vagrant is
   How Vagrantfiles work
   How to create a virtual machine
   How to connect using SSH
   How to stop and destroy virtual machines



## Project Structure
01-basic-vagrant/

├── Vagrantfile

└── README.md

## Prerequisites
   Vagrant installed
   VirtualBox installed
   Hardware virtualization enabled
   Required Vagrant box available

## How to Run
   Navigate into this lab directory.
   Validate the configuration: vagrant validate
   Start the VM: vagrant up
   Connect to the VM: vagrant ssh  
   Check the operating system: cat /etc/os-release
   Stop the VM: vagrant halt

## Important Commands

| Command | Description |

| vagrant init | Initialize a Vagrant project |
| vagrant up | Start the VM |
| vagrant ssh | Connect to the VM |
| vagrant status | Check VM status |
| vagrant halt | Stop the VM |
| vagrant destroy | Delete the VM |

## Author
Sujit Kumar Mahato

