# Vagrant Multi-VM Environment

This project creates three virtual machines:

| VM name | Operating system | Private IP | Purpose |
| --- | --- | --- | --- |
| `web0` | Ubuntu 20.04 | `192.168.56.10` | Nginx web server |
| `web02` | Ubuntu 24.04 | `192.168.56.11` | Nginx web server |
| `db01` | CentOS 9 Stream | `192.168.56.12` | MariaDB database server |

## Project structure

```text
04-multi-vm/
├── Vagrantfile
├── README.md
└── provisioning/
    ├── web.sh
    └── db.sh
```

## Prerequisites

Install Vagrant and VirtualBox:

- [Vagrant](https://developer.hashicorp.com/vagrant/downloads)
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads)

Verify the installations:

```bash
vagrant --version
VBoxManage --version
```

## Start all VMs

Run this command from the project directory:

```bash
cd 04-multi-vm
vagrant up
```

Vagrant will create the web and database servers, configure private network IP
addresses, and run the provisioning scripts.

## Start one VM

```bash
vagrant up web0
vagrant up web02
vagrant up db01
```

## Connect to a VM

```bash
vagrant ssh web0
vagrant ssh web02
vagrant ssh db01
```

## Verify the web servers

From the host, open:

- <http://192.168.56.10>
- <http://192.168.56.11>

Or test them with curl:

```bash
curl http://192.168.56.10
curl http://192.168.56.11
```

## Verify the database server

Connect to `db01` and check MariaDB:

```bash
vagrant ssh db01
sudo systemctl status mariadb
mysql -u root
```

Exit MariaDB with:

```sql
exit;
```

## Vagrant commands

| Command | Purpose |
| --- | --- |
| `vagrant up` | Create or start all VMs |
| `vagrant up web0` | Start only `web0` |
| `vagrant ssh web02` | SSH into `web02` |
| `vagrant status` | Display all VM states |
| `vagrant halt` | Shut down all VMs |
| `vagrant halt db01` | Shut down only `db01` |
| `vagrant reload` | Reload all VM configurations |
| `vagrant provision web0` | Re-run provisioning for `web0` |
| `vagrant destroy -f` | Delete all VMs |

## Provisioning

### Web provisioning

`provisioning/web.sh` runs on both Ubuntu web servers:

- Updates packages
- Installs Nginx
- Enables and starts Nginx
- Creates a basic HTML page

### Database provisioning

`provisioning/db.sh` runs on the CentOS database server:

- Installs MariaDB Server
- Enables and starts MariaDB
- Configures the MySQL service through the firewall, when firewalld exists

Provisioning runs automatically during `vagrant up` for a new VM. Re-run it
with:

```bash
vagrant provision
```

## Learning key

- `config.vm.define "web0"` creates one named VM within a multi-VM environment.
- Each named VM has its own box, hostname, private IP, provider settings, and
  provisioning script.
- `private_network` allows VMs and the host to communicate through static IP
  addresses.
- The web servers use Ubuntu, while the database server uses CentOS.
- Shell provisioning performs setup commands automatically after OS boot.
- `apt-get` manages packages on Ubuntu; `dnf` manages packages on CentOS 9.
- `systemctl` starts and enables services on modern Linux distributions.
- A unique private IP must be assigned to every VM.
- Resource values should remain within the host machine's available memory and
  CPUs.

## Customization

Change an IP address in `Vagrantfile`:

```ruby
web0.vm.network "private_network", ip: "192.168.56.20"
```

Change provider resources:

```ruby
vb.memory = 2048
vb.cpus = 2
```

Reload after configuration changes:

```bash
vagrant reload
vagrant provision
```

## Troubleshooting

If a VM fails to start:

1. Confirm VirtualBox and virtualization are enabled.
2. Confirm each private IP is unique and unused.
3. Run `vagrant status` to identify the affected VM.
4. Use `vagrant up <vm-name>` to isolate the startup.
5. Inspect provisioner output from the terminal.

If provisioning fails, re-run it directly:

```bash
vagrant provision web0
vagrant provision db01
```

To keep one VM from being created during testing, comment out its
`config.vm.define` block and reload the environment.
