### Trying to Boot Ubuntu on Lenovo Z5 Pro GT

## Device Information
This device was released by Lenovo in 2019 and uses the Qualcomm SM8150 Snapdragon 855 (7 nm) chipset.
Currently, second-hand units sell for around 350 RMB, while a motherboard or broken screen costs about 150 RMB.

## Current Progress
I tried to boot Ubuntu on the Lenovo Z5 Pro GT.
I compiled the mu_aloha_platforms project and was able to reach the GRUB menu, but due to DTB issues, the system fails to boot.
The log stops at:

```
arch_timer: No interrupt available, giving up  
Failed to initialize 'soc/timer': -22  
arch_timer: Frame missing virt irq.  
Failed to initialize 'soc/timer@0x17c200000': -22  
timer_probe: no matching timers found  
rtc-efi rtc-efi.0: hctosys: unable to read the hardware clock
```
Additional notes:
Refer to these resources for related information:
	-[Renegade Project: 835/845/855 UEFI + Arch Linux](https://forum.renegade-project.tech/t/835-845-855-uefi-archlinux/2497)
	-[Renegade Project: Mi MIX 3 Ubuntu Desktop](https://forum.renegade-project.tech/t/mix3-ubuntu-desktop/572)
	-[linux](https://gitlab.com/lveitas956/linux.git)

## Notes
The esp directory corresponds to the ESP partition.
Mount ubuntu.img to the ubuntu directory, and copy the boot contents into ubuntu/boot.

## Remarks
At this point, the rest seems beyond my current ability. I’ll continue learning when I have time.
If anyone else is interested, I’m happy to share what I’ve discovered so far.
