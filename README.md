OrangeFox Recovery R12.0 + KernelSU-Next | A16 (fox_16.0) | UNOFFICIAL Repack (Stock HyperOS 3) | for REDMI Note 13 Pro 4G / POCO M6 Pro 4G #emerald
Released: 26/12/26

⚠️ IMPORTANT: For Stock HyperOS 3 (3.0.307) ONLY! Do NOT flash on HyperOS 2, AOSP, or different kernel versions — always back up your stock vendor_boot.img first.

Notes:
• All-in-one vendor_boot (header v4, 64 MiB, gzip): combines @oldramdll's OrangeFox Build 30 (R12.0-V28 / fox_16.0) with Stock HyperOS 3 + KernelSU-Next in the same image (no separate boot partition needed)
• Tested on Stock HyperOS 3: system boots normally with KernelSU-Next active — Camera, Bluetooth, VoWiFi/VoLTE, and Dual SIM all work
• Recovery fully working: auto-boots past splash, FBE/PIN decryption (MITEE KeyMint + SPL sync), .img flashing inside recovery verified, USB OTG / NTFS intact
• Touch fixed: automatically loads stock touch modules (ft3683g / gt9916) from vendor_dlkm and cleanly unmounts before UI starts
• Fixed VINTF manifest conflict & SELinux permissive in recovery init (fixes keystore2 crash / splash hang on Stock HOS3)
• Slimmed down to fit 64 MiB with gzip: English UI only; removed fastbootd, aapt, bash, and gnutar

Flashing instructions:
1. Back up your stock vendor_boot.img first
2. Boot into Fastboot and run:
   fastboot flash vendor_boot OrangeFox-R12.0-KernelSU-Next-emerald-StockHOS3.img
   fastboot reboot
   (Or add --slot=all to flash both A/B slots. Ignore the "Fetching super ... FAILED" warning on newer platform-tools as long as Sending/Writing shows OKAY)

SHA256:
fdb4736719f742fe29e2c735a734ee02561f05ecb0512fe0b5d0cb1d4a2f8cd8

Credits:
• @oldramdll for the emerald device tree and OrangeFox R12.0 base recovery
• OrangeFox Recovery Team / TeamWin for the recovery base
