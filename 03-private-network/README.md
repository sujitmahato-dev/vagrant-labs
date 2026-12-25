# CentOS 9 Vagrant VM

This project creates a CentOS 9 virtual machine using Vagrant and VirtualBox.
The VM is configured with a private network IP and named resources so it is
easy to identify.

## VM configuration

| Setting | Value |
| --- | --- |
| Box | `generic/centos9s` |
| Hostname | `centos-vm` |
| VirtualBox name | `centos-vm` |
| Private IP | `192.168.56.10` |
| Memory | 2048 MB |
| CPUs | 2 |

## Prerequisites

Install the following tools on the host machine:

- [Vagrant](https://developer.hashicorp.com/vagrant/downloads)
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads)

Verify the installations:

```bash
vagrant --version
VBoxManage --version
```

## Getting started

From the directory containing the `Vagrantfile`, run:

```bash
vagrant up
```

Connect to the VM through SSH:

```bash
vagrant ssh
```

Open the VM from the host at:

```text
192.168.56.10
```

## Common Vagrant commands

| Command | Description |
| --- | --- |
| `vagrant up` | Create or start the VM |
| `vagrant ssh` | SSH into the running VM |
| `vagrant status` | Check the VM state |
| `vagrant halt` | Shut down the VM |
| `vagrant reload` | Restart and reload the Vagrant configuration |
| `vagrant destroy -f` | Delete the VM and its resources |
| `vagrant provision` | Re-run the configured provisioners |
| `vagrant box update` | Update the base box |

## Customization

The configuration can be changed in the `Vagrantfile`:

- Change `config.vm.box` to use a different CentOS box.
- Change `config.vm.hostname` to use another hostname.
- Change the private network IP if it conflicts with the host network.
- Adjust `vb.memory` and `vb.cpus` to match available host resources.
- Update `vb.name` to change the name shown in VirtualBox.

Example:

```ruby
config.vm.network "private_network", ip: "192.168.56.11"
vb.memory = 4096
vb.cpus = 4
```

## Learning key

- **Vagrant** automates the creation and management of virtual machines.
- The **Vagrant box** is the reusable operating-system template used to build
  the VM.
- **VirtualBox** is the provider that creates and runs the VM.
- `config.vm.hostname` sets the hostname inside the guest operating system.
- `config.vm.network "private_network"` creates a host-only network available
  between the host and VM.
- `vb.memory` and `vb.cpus` control the VM's memory and processor allocation.
- `vagrant up`, `vagrant ssh`, `vagrant halt`, and `vagrant destroy -f` cover
  the complete VM lifecycle.
- IP addresses should be unique within the host network to avoid conflicts.
- Keep resource values realistic for the host system; allocating too much
  memory or too many CPUs can reduce host performance.

## Troubleshooting

If `vagrant up` fails:

1. Confirm VirtualBox and Vagrant are installed.
2. Confirm VirtualBox and virtualization in the system BIOS/UEFI are enabled.
3. Confirm no other VM or network uses `192.168.56.10`.
4. Run `vagrant reload --provision` after changing the `Vagrantfile`.

To view detailed logs:

```bash
vagrant up --debug
```
