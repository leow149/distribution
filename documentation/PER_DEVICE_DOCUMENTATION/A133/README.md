# TrimUI Smart Pro (Allwinner A133 Plus)

Mainline Linux, U-Boot and Mesa with the patches of the
[mainline port](https://github.com/leow149/trimui-a133-mainline-port), which also has the hardware documentation.

| | |
|---|---|
| CPU, GPU | 4x Cortex-A53 up to 1.8 GHz, PowerVR GE8300 (Vulkan, OpenGL through Zink) |
| Video | H.264 and 8-bit H.265 in hardware (mpv); 10-bit H.265, VP9 and AV1 in software |
| Wi-Fi, Bluetooth | XR829, 2.4 GHz, WPA2 and WPA3 |
| Storage | runs from the SD card (UHS-I), the internal eMMC isn't touched |
| Sleep | suspend to idle, wakes with the power button |

- **Installing:** write the `TrimUI` image to an SD card. With the card in the slot the device boots from it,
  without it the stock system starts.
- **Firmware:** `projects/ROCKNIX/devices/A133/packages/a133-firmware` has the GPU and XR829 firmware; see its
  `sources/NOTICE` for the licenses. The build patches its copy of the Wi-Fi firmware for fast WPA3.
- **Patches:** the kernel, U-Boot, TF-A and Mesa patches are exported from the port with its
  `tools/sync_patches.sh`. Change them there, not here.
