#!/bin/bash
set -e

# Apply credentials from environment at startup so the image stays generic.
echo "${DEMO_USER:-demo}:${DEMO_PASSWORD:-demo}" | chpasswd

rm -f /var/run/xrdp/xrdp.pid /var/run/xrdp/xrdp-sesman.pid /run/dbus/pid
mkdir -p /var/run/xrdp /var/run/dbus /var/log/xrdp /tmp/.X11-unix
dbus-daemon --system --fork
xrdp-sesman --nodaemon &
exec xrdp --nodaemon
