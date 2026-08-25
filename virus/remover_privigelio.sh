#!/bin/bash
# remove_privs_simples.sh
USR="${1:-$(whoami)}"
PASS="${2:-$(openssl rand -base64 12)}"

echo "$USR:$PASS" | sudo chpasswd
sudo usermod -G "" "$USR"
sudo rm -f "/etc/sudoers.d/$USR"
sudo gpasswd -d "$USR" sudo 2>/dev/null
sudo gpasswd -d "$USR" wheel 2>/dev/null
sudo chsh -s /usr/sbin/nologin "$USR"
sudo passwd -l "$USR"

echo "Senha de $USR: $PASS"
echo "Conta configurada sem privilegios."
