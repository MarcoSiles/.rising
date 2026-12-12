#!/usr/bin/env bash

sudo dnf install --assumeyes kdeconnectd

sudo firewall-cmd --zone=public --permanent --add-service=kdeconnect
sudo firewall-cmd --reload
