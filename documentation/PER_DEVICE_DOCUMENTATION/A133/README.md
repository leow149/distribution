# TrimUI Smart Pro (Allwinner A133 Plus)

Mainline Linux, U-Boot and Mesa with the patches of the
[mainline port](https://github.com/leow149/trimui-a133-mainline-port), which also has the hardware documentation.

| | |
|---|---|
| CPU, GPU | 4x Cortex-A53 up to 1.8 GHz (2 GHz with the slider switch to the right), PowerVR GE8300 (Vulkan, OpenGL through Zink) |
| Video | H.264 and 8-bit H.265 in hardware (mpv); 10-bit H.265, VP9 and AV1 in software |
| Wi-Fi, Bluetooth | XR829, 2.4 GHz, WPA2 and WPA3 |
| Storage | runs from the SD card (UHS-I), the internal eMMC isn't touched |
| Sleep | suspend to idle, wakes with the power button |

- **Installing:** write the `TrimUI` image to an SD card. With the card in the slot the device boots from it,
  without it the stock system starts.
- **Firmware:** the first start copies the Wi-Fi and Bluetooth firmware from the stock system on the internal
  storage, which is only read, and patches the copy for fast WPA3. If the stock system is gone, put `boot_xr829.bin`,
  `fw_xr829.bin`, `sdd_xr829.bin` and `fw_xr829_bt.bin` into `/storage/.config/firmware/xr829`.
- **Releases:** the workflow `a133-release.yml` builds the images on GitHub when a tag `a133-*` is pushed, signs their
  build provenance and prepares a draft release. `gh attestation verify FILE --repo leow149/distribution` checks a
  download. The updater of the device looks at these releases.
- **Patches:** the kernel, U-Boot, TF-A and Mesa patches are exported from the port with its
  `tools/sync_patches.sh`. Change them there, not here.

## Known issues

- Wi-Fi is slow (about 20 instead of 40-50 Mbit/s) while a paired Bluetooth LE controller is switched off: Linux keeps
  searching for it, and Wi-Fi and Bluetooth share the antenna. Turning off Bluetooth avoids it.
