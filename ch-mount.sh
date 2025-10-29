#!/bin/bash

function mnt() {
	echo "Mounting file system ..."
	sudo mount --bind /dev ${1}dev
	sudo mount -t devpts devpts ${1}dev/pts -o gid=5,mode=620
	sudo mount -t proc proc ${1}proc
	sudo mount -t sysfs sysfs ${1}sys
	sudo mount -t tmpfs tmpfs ${1}run
	chroot ${1}
}
function umnt() {
	echo "UnMounting file system ..."
	umount ${1}run
	umount ${1}sys
	umount ${1}proc
	umount ${1}dev/pts
	umount ${1}dev
}

if [[ $EUID -ne 0 ]]; then
   echo "Error:This script must be run as root!" 1>&2
   exit 1
fi
if [ "$1" == "-m" ] && [ -n "$2" ] ;
then
	mnt ${2}
elif [ "$1" == "-u" ] && [ -n "$2" ];
then
	umnt ${2}
else
	echo ""
	echo "Either 1'st, 2'nd or both parameters were missing"
	echo ""
	echo "1'st parameter can be one of these: -m(mount) OR -u(umount)"
	echo "2'nd parameter is the full path of rootfs directory(with trailing '/')"
	echo ""
	echo "For example: ch-mount -m /media/sdcard/"
	echo ""
	echo 1st parameter : ${1}
	echo 2nd parameter : ${2}
fi
