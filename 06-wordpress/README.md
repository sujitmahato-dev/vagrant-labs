# Vagrant WordPress

This project creates an Ubuntu 20.04 virtual machine and uses shell
provisioning to install Apache, PHP, MySQL, and WordPress.

## Project structure

```text
06-wordpress/
├── Vagrantfile
└── README.md
```

## VM configuration

| Setting | Value |
| --- | --- |
| Box | `ubuntu/focal64` |
| Hostname | `wordpress-vm` |
| VirtualBox name | `06-wordpress` |
| Private IP | `192.168.56.37` |
| Memory | 1600 MB |
| CPUs | 2 |

## Prerequisites

Install:

- [Vagrant](https://developer.hashicorp.com/vagrant/downloads)
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads)

Verify both tools:

```bash
vagrant --version
VBoxManage --version
```

## Start WordPress

Run this command from the project directory:

```bash
cd 06-wordpress
vagrant up
```

Provisioning may take several minutes while Ubuntu installs Apache, PHP,
MySQL, and WordPress dependencies.

Open WordPress from the host:

<http://192.168.56.37>

Complete the initial setup by choosing a site title, administrator account,
password, and email address.

## Database credentials

| Setting | Value |
| --- | --- |
| Database | `wordpress` |
| Database user | `wordpress` |
| Database password | `Admin123` |
| Database host | `localhost` |

> These credentials are for a local learning environment. Change them before
> using the VM outside a trusted development environment.

## Verify the installation

Connect to the VM:

```bash
vagrant ssh
```

Check the services:

```bash
sudo systemctl status apache2
sudo systemctl status mysql
curl localhost
```

Test the WordPress database login:

```bash
mysql -u wordpress -p wordpress
```

Enter `Admin123` when prompted. Exit MySQL with:

```sql
exit;
```

## Vagrant commands

| Command | Purpose |
| --- | --- |
| `vagrant up` | Create the VM and run provisioning |
| `vagrant ssh` | Connect through SSH |
| `vagrant status` | Check VM status |
| `vagrant provision` | Re-run WordPress provisioning |
| `vagrant reload --provision` | Reload and provision the VM |
| `vagrant halt` | Shut down the VM |
| `vagrant destroy -f` | Delete the VM |

## Learning key

- `config.vm.provision "shell"` executes setup commands after the VM boots.
- Apache is the web server that serves WordPress.
- PHP processes the WordPress application code.
- MySQL stores WordPress posts, users, settings, and configuration data.
- WordPress files are installed in `/srv/www/wordpress`.
- Apache configuration is stored in
  `/etc/apache2/sites-available/wordpress.conf`.
- `wp-config.php` stores the database connection details.
- `a2ensite wordpress` enables the WordPress Apache site.
- `a2dissite 000-default` disables Apache's default site.
- Shell provisioning makes the complete WordPress setup repeatable.

## Customization

Change the private IP:

```ruby
config.vm.network "private_network", ip: "192.168.56.38"
```

Increase the VM resources:

```ruby
vb.memory = 2048
vb.cpus = 2
```

Change the database password in the provisioning commands and then reload:

```bash
vagrant reload --provision
```

## Troubleshooting

If WordPress does not open:

1. Confirm the VM is running with `vagrant status`.
2. Run `vagrant provision` and inspect the output.
3. SSH into the VM and check `sudo systemctl status apache2`.
4. Run `curl localhost` inside the VM.
5. Confirm `192.168.56.37` is not already used.

To inspect MySQL and Apache directly:

```bash
vagrant ssh
sudo systemctl status mysql
sudo apache2ctl configtest
sudo tail -n 50 /var/log/apache2/error.log
```
