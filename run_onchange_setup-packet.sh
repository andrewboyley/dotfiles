#!/bin/sh
# Packet (Quick Share) needs a fixed port so ufw can allow inbound transfers from the LAN.
set -eu
gsettings set io.github.nozwock.Packet enable-static-port true
gsettings set io.github.nozwock.Packet static-port-number 9300
sudo ufw allow from 192.168.1.0/24 to any port 9300 proto tcp comment 'Packet Quick Share'
sudo ufw allow from 192.168.1.0/24 to any port 5353 proto udp comment 'mDNS'
