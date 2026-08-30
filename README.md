# Device Tree for Motorola Moto G10 (capri)

TWRP device tree for the Motorola Moto G10 / G10 Power, codename **capri** (model XT2127).

## Device Specifications

| Feature      | Spec                                   |
|--------------|-----------------------------------------|
| Codename     | capri                                   |
| Model        | XT2127                                  |
| Chipset      | Qualcomm Snapdragon 460 (SM4250/Bengal) |
| Touchscreen  | Novatek / DJN panel                     |

## About

This tree is used to build an unofficial TWRP recovery for capri. Touch support and hardware initialization are functional.

**Note:** Once booted into TWRP, allow about 10 seconds before swiping — the Novatek touch driver needs a few seconds to execute its firmware script and initialize the digitizer node in the kernel.

**Note:** Decryption and module handling are currently configured for stock Motorola ROMs. Compatibility with GSI or custom ROMs is not guaranteed.

Tested on Moto G10. Testing/feedback on Moto G10 Power is welcome.

## Building

```bash
source build/envsetup.sh
lunch omni_capri-eng
mka recoveryimage
```

## Kernel Source

https://github.com/MotorolaMobilityLLC/kernel-msm

(tag: MMI-RRB31.Q1-3-48-2 or later, capri-specific tag)

## Credits

Thanks to everyone in the capri development community for prior work this tree builds on.

## Links

- XDA thread: https://xdaforums.com/t/recovery-unofficial-twrp-3-7-for-motorola-moto-g10-capri.4796995/
- GitHub repo: https://github.com/qoij69/android_device_motorola_capri

## License

Licensed under the Apache License, Version 2.0. See the LICENSE file for details.

## Disclaimer

Flashing custom recovery/firmware carries risk of bricking your device. Proceed at your own risk. Neither Motorola nor the maintainer of this tree are responsible for any damage to your device.
