#!/bin/sh
set -e
mkdir -p /dev/usb-ffs
chmod 0770 /dev/usb-ffs
chown shell:shell /dev/usb-ffs
mkdir -p /dev/usb-ffs/adb
chmod 0770 /dev/usb-ffs/adb
chown shell:shell /dev/usb-ffs/adb
# adbd-prepare.service is PartOf adbd.service and restarts with it on every
# replug; its umount fails while adbd still holds the endpoint, so the mount
# can already be there. Mounting again would fail ("already mounted").
if ! grep -qs ' /dev/usb-ffs/adb functionfs ' /proc/mounts; then
    /bin/mount -t functionfs adb /dev/usb-ffs/adb -o uid=shell,gid=shell
fi
exit 0
