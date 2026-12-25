# Vagrant HTML Website

This project creates a CentOS 9 Stream virtual machine and deploys a static
HTML website using Apache HTTP Server. It follows the provisioning pattern
used by the existing `healthCenterIAC` project.

## Project structure

```text
07-html-website/
├── Vagrantfile
└── README.md
```

## VM configuration

| Setting | Value |
| --- | --- |
| Box | `eurolinux-vagrant/centos-stream-9` |
| Hostname | `html-website` |
| VirtualBox name | `07-html-website` |
| Private IP | `192.168.56.28` |
| Memory | 1024 MB |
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

## Start the website

Run this command from the project directory:

```bash
cd 07-html-website
vagrant up
```

Provisioning installs Apache, downloads the Health Center HTML template,
extracts it, and copies the files into Apache's web directory.

Open the website from the host:

<http://192.168.56.28>

## Verify Apache

Connect to the VM:

```bash
vagrant ssh
```

Check Apache:

```bash
sudo systemctl status httpd
curl localhost
```

The deployed files are located at:

```text
/var/www/html/
```

Temporary download and extraction files are removed after deployment.

## Vagrant commands

| Command | Purpose |
| --- | --- |
| `vagrant up` | Create the VM and deploy the website |
| `vagrant ssh` | Connect through SSH |
| `vagrant status` | Check VM status |
| `vagrant provision` | Re-run website provisioning |
| `vagrant reload --provision` | Reload and provision the VM |
| `vagrant halt` | Shut down the VM |
| `vagrant destroy -f` | Delete the VM |

## Provisioning process

The inline shell provisioner performs these steps:

1. Installs Apache HTTP Server, `wget`, and `unzip`.
2. Enables and starts Apache.
3. Creates a temporary deployment directory.
4. Downloads `2098_health.zip` from Tooplate.
5. Extracts the template.
6. Copies the template files to `/var/www/html`.
7. Restarts Apache.
8. Removes the temporary files.

## Learning key

- Apache HTTP Server uses `/var/www/html` as its default CentOS web directory.
- `dnf` installs software on CentOS 9.
- `systemctl enable httpd` starts Apache automatically after boot.
- `systemctl start httpd` starts Apache immediately.
- `wget` downloads the website template.
- `unzip` extracts the downloaded template archive.
- `cp -r` copies the website files into Apache's web directory.
- Shell provisioning makes HTML website deployment repeatable.
- A private network IP allows the website to be opened from the host.

## Customization

Change the private IP:

```ruby
config.vm.network "private_network", ip: "192.168.56.29"
```

To use another Tooplate ZIP template, replace both template names:

```shell
wget -O template.zip https://www.tooplate.com/zip-templates/TEMPLATE_NAME.zip
unzip -o template.zip
cp -r TEMPLATE_NAME/* /var/www/html/
```

Increase the VM resources:

```ruby
vb.memory = 2048
vb.cpus = 2
```

After changing the configuration:

```bash
vagrant reload --provision
```

## Troubleshooting

If the website does not open:

1. Confirm the VM is running with `vagrant status`.
2. Run `vagrant provision` and inspect the output.
3. SSH into the VM and check `sudo systemctl status httpd`.
4. Run `curl localhost` inside the VM.
5. Confirm `192.168.56.28` is not already used.

If the template download fails:

```bash
vagrant ssh
wget -O /tmp/test.zip https://www.tooplate.com/zip-templates/2098_health.zip
ls -lh /tmp/test.zip
```

Check Apache logs:

```bash
sudo tail -n 50 /var/log/httpd/error_log
sudo tail -n 50 /var/log/httpd/access_log
```
