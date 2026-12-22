# Emoncms Network Module 

Network configuration module for emoncms.

## Install

Remove old WiFi module if present:

    rm -rf /var/www/emoncms/Modules/wifi

Install new network module:

    cd /opt/emoncms/modules
    git clone https://github.com/emoncms/network
    ln -s /opt/emoncms/modules/network/network-module /var/www/emoncms/Modules/network

Run install script

    cd /opt/emoncms/modules/network
    ./install.sh

The captive-portal DNS rules include Samsung connectivity-check hostnames, although
the probe used can vary by device and software version. After updating the
installation, reload NetworkManager to apply changes to its dnsmasq configuration;
this briefly interrupts DNS resolution. The rules also affect DNS lookups on the
host, not just hotspot clients.

## WiFi Tweaks

`wifi-tweaks.conf` installs `/etc/NetworkManager/conf.d/wifi-tweaks.conf` to
improve WiFi reliability on Raspberry Pi by disabling WiFi power saving
(`wifi.powersave = 2`) and enabling unlimited auto-connect retries
(`autoconnect-retries-default=0`).

This is installed automatically by `install.sh`. To install only the WiFi tweaks
on an existing system:

    cd /opt/emoncms/modules/network
    sudo ./install_wifi_tweaks.sh

The script reloads NetworkManager's configuration without dropping active
connections; `wifi.powersave = 2` takes effect on the next WiFi reconnect or
reboot.

## Licence

GNU AFFERO GENERAL PUBLIC LICENSE, see emoncms repo:<br>
https://github.com/emoncms/emoncms/blob/master/LICENSE.txt

Credit to: 

- https://github.com/0unknwn/auto-hotspot
- https://raspberrypi.stackexchange.com/questions/100195/automatically-create-hotspot-if-no-network-is-available

for a guide on how to do this with systemd-networkd
