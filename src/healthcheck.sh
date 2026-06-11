#!/bin/ash

#
# Licensed under the EUPL-1.2 or later.
# You may obtain a copy of the licence at https://joinup.ec.europa.eu/collection/eupl/eupl-text-eupl-12
#

#check if tun device has ip
if ip -4 addr show tun0 | awk '{ if($1=="inet") print $2 }' | grep -qE '^([0-9]+\.){3}[0-9]+'; then
  exit 0
else
  exit 1
fi
