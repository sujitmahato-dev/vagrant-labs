# Vagrant Shell Provisioning

This project demonstrates Vagrant shell provisioning with Ubuntu 22.04.
During VM creation, Vagrant automatically installs and configures Nginx using
shell commands in the `Vagrantfile`.

## Project structure

```text
05-shell-provisioning/
├── Vagrantfile
└── README.md
```

## VM configuration

| Setting | Value |
| --- | --- |
| Box | `ubuntu/jammy64` |
| Hostname | `shell-provisioning-vm` |
| VirtualBox name | `05-shell-provisioning` |
| Private IP | `192.168.56.30` |
| Memory | 1024 MB |
| CPUs | 2 |

## Prerequisites

Install Vagrant and VirtualBox:

- [Vagrant](https://developer.hashicorp.com/vagrant/downloads)
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads)

Verify them:

```bash
vagrant --version
VBoxManage --version
```

## Start the VM

Run this command from the project directory:

```bash
cd 05-shell-provisioning
vagrant up
```

Vagrant creates the VM and runs the shell provisioner automatically. The
provisioner updates the package index, installs Nginx, starts the service, and
creates a basic web page.

## Verify the web server

Open this address from the host:

<http://192.168.56.30>

Or use curl:

```bash
curl http://192.168.56.30
```

Check Nginx from inside the VM:

```bash
vagrant ssh
sudo systemctl status nginx
curl localhost
```

## Run provisioning again

Provisioning runs automatically during the first `vagrant up`. Re-run it
without recreating the VM:

```bash
vagrant provision
```

Reload the VM and run provisioning in one operation:

```bash
vagrant reload --provision
```

## Vagrant commands

| Command | Purpose |
| --- | --- |
| `vagrant up` | Create the VM and run provisioning |
| `vagrant ssh` | Connect through SSH |
| `vagrant status` | Check VM status |
| `vagrant provision` | Re-run the shell provisioner |
| `vagrant reload --provision` | Reload and provision the VM |
| `vagrant halt` | Shut down the VM |
| `vagrant destroy -f` | Delete the VM |

## Learning key

- Provisioning installs software or performs configuration after the VM starts.
- `config.vm.provision "shell"` registers a shell provisioning step.
- `inline: <<-SHELL` provides shell commands directly inside the `Vagrantfile`.
- `apt-get update` refreshes the Ubuntu package index.
- `apt-get install -y nginx` installs Nginx without interactive prompts.
- `systemctl enable nginx` starts Nginx automatically after future boot.
- `systemctl start nginx` starts Nginx immediately.
- `/var/www/html/index.html` is the default Nginx web page location on Ubuntu.
- `DEBIAN_FRONTEND=noninteractive` prevents package installation prompts.
- Provisioning makes VM setup repeatable and removes manual configuration
  steps.

## Customization

Change the private IP:

```ruby
config.vm.network "private_network", ip: "192.168.56.31"
```

Install another Ubuntu package:

```shell
apt-get install -y curl wget git
```

Change the web page contents:

```shell
echo "Hello from Vagrant" > /var/www/html/index.html
```

After changing provisioning commands, re-run:

```bash
vagrant provision
```

## Troubleshooting

If Nginx is not available:

1. Confirm the VM started with `vagrant status`.
2. Run `vagrant provision` and inspect the command output.
3. SSH into the VM and check `sudo systemctl status nginx`.
4. Confirm `192.168.56.30` is not used by another adapter or VM.
5. Reload and provision again:

```bash
vagrant reload --provision
```
