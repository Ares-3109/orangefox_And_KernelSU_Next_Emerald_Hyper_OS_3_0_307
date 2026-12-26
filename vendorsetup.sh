#
# SPDX-FileCopyrightText: The OrangeFox Recovery Project
# SPDX-License-Identifier: GPL-3.0-or-later
#
# OrangeFox vendorsetup for emerald.
#

FDEVICE="emerald"

fox_get_target_device() {
local chkdev=$(echo "$BASH_SOURCE" | grep -w \"$FDEVICE\")
   if [ -n "$chkdev" ]; then
      FOX_BUILD_DEVICE="$FDEVICE"
   else
      chkdev=$(set | grep BASH_ARGV | grep -w \"$FDEVICE\")
      [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
   fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
   fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
   export FOX_AB_DEVICE=1
   # Recovery ramdisk lives in vendor_boot (no dedicated recovery partition)
   export FOX_VENDOR_BOOT_RECOVERY=1
   # Reduce recovery ramdisk size to fit alongside HyperOS 3 in 64 MiB
   export FOX_DRASTIC_SIZE_REDUCTION=1
   export FOX_DELETE_AROMAFM=1
   export FOX_DELETE_INITD_ADDON=1
   export OF_USE_LZMA_COMPRESSION=1
fi
