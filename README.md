# Heltec V4 mesh cases

3D-printable desk cases for the Heltec WiFi LoRa 32 V4.3 (ESP32-S3, SX1262) with the L76K GPS module, in two variants:

- [`meshtastic/`](meshtastic/) for nodes running Meshtastic firmware
- [`meshcore/`](meshcore/) for nodes running MeshCore firmware

The two variants differ only in the name on the front. Lid, base and keys are the same in both folders.

| Meshtastic | MeshCore |
| --- | --- |
| ![Meshtastic case](meshtastic/images/heltec_v4_rev7_render_meshtastic.png) | ![MeshCore case](meshcore/images/heltec_v4_rev7_render_meshcore.png) |
| ![Meshtastic case, front](meshtastic/images/heltec_v4_rev7_front_meshtastic.png) | ![MeshCore case, front](meshcore/images/heltec_v4_rev7_front_meshcore.png) |

Renders made in Blender from the OpenSCAD source. The screens show the stock home screens of Meshtastic 2.7 and MeshCore companion 1.19 with example values.

### Without the base

The case also stands on its own without the base plate, for example with the USB-C cable plugged in from the side.

| Meshtastic | MeshCore |
| --- | --- |
| ![Meshtastic case with USB-C cable](meshtastic/images/heltec_v4_rev7_render_usb_meshtastic.png) | ![MeshCore case with USB-C cable](meshcore/images/heltec_v4_rev7_render_usb_meshcore.png) |
| ![Meshtastic case without base](meshtastic/images/heltec_v4_rev7_render_nobase_meshtastic.png) | ![MeshCore case without base](meshcore/images/heltec_v4_rev7_render_nobase_meshcore.png) |
| ![Meshtastic case without base, front](meshtastic/images/heltec_v4_rev7_front_nobase_meshtastic.png) | ![MeshCore case without base, front](meshcore/images/heltec_v4_rev7_front_nobase_meshcore.png) |

The case stands upright on a shelf or desk. It is screwless: the board clicks in, the back lid slides in from the top and clicks, and the base plate slides on from the front and clicks. The name and the P / R labels are printed as a white inlay in the first layers.

Each variant has the same layout:

| Folder | Contents |
| --- | --- |
| `stl/` | Ready-to-print STL files, already in print orientation |
| `source/` | OpenSCAD source (parametric) |
| `images/` | Renders and print layout |

## Parts

| File | Qty per case | Colour | Orientation on the plate |
| --- | --- | --- | --- |
| `heltec_v4_rev7_body_<variant>.stl` | 1 | black | front face down |
| `heltec_v4_rev7_inlay_<variant>.stl` | 1 | white | load together with the body (see below) |
| `heltec_v4_rev7_lid.stl` | 1 | black | flat, outside face down |
| `heltec_v4_rev7_base.stl` | 1 | black | standing on its front face |
| `heltec_v4_rev7_key_prg.stl` | 1 | white | upright, on the cone tip |
| `heltec_v4_rev7_key_rst.stl` | 1 | black | upright, on the cone tip |

All STL files are already in print orientation. Do not rotate them, and never move the inlay apart from its body.

## Print settings

Tested on an Anycubic Kobra S1 with ACE Pro, Anycubic Slicer Next (OrcaSlicer based), 0.4 mm nozzle, textured PEI plate.

- Material: PETG for all parts. The lid, base and board clips flex, PLA can crack.
- Layer height 0.2 mm, first layer 0.2 mm
- 4 walls, 5 top and 5 bottom layers, infill 25% gyroid
- Nozzle 240 °C (245 °C first layer), bed 75 to 80 °C
- Part cooling about 40%, bridges 100%, outer walls about 80 mm/s
- Supports off for all parts. The short bridges (USB opening, board clips, GPS shelf) print fine on their own.
- Elephant foot compensation 0. With compensation on, the white letters come out thin and get hairline gaps.
- Wall generator Arachne, first layer line width 0.42 mm
- Number of slow layers 3, first layer speed about 30 mm/s (walls) and 40 mm/s (infill)

Extra settings per part:

- Base: 5 mm brim. It stands tall on a narrow foot, ideally print it on the same plate as a case.
- Keys: about 3 mm brim, minimum layer time about 8 s, 0.12 mm layer height for a smooth dome. Print several at once.
- Lid: ironing on the topmost surface (flow about 10%, spacing 0.1 to 0.15 mm, about 30 mm/s) for a smooth inner face.

### White letter inlay (multi-colour printer)

1. Import the body STL and its matching inlay STL in one go.
2. Confirm "load as a single object with multiple parts". Both parts keep their exact position.
3. Assign white to the inlay part and black to the body.
4. Check the slice preview: layers 1 to 3 show white letters in the black front, layer 4 is all black.

Use a prime tower and a generous flush from black to white, otherwise the letters turn grey. Do not flush into the object. That is about 6 colour changes per case, all in the first minutes.

Without a multi-colour printer, print the body alone. The letters are then engraved 0.6 mm deep, black on black.

## Fit and assembly

- Board: Heltec WiFi LoRa 32 V4.3, mounted with the display facing out. It clicks in behind four flexing clips and is held at the antenna end by two end stops, so plugging in USB-C does not push it away.
- GPS: the L76K module lies flat on the shelf at the top, patch antenna facing up.
- Antenna: SMA bulkhead on the top, for the kit pigtail (about 9 cm) and the straight kit antenna.
- USB-C: opening on the left side, for power. No battery space, the case is for mains-powered stationary nodes.
- Keys: P (PRG) is the white domed key, 1.5 mm proud. R (RST) is flush with the front, so it is not pressed by accident.
- Lid: slides down into the side grooves from the top and clicks into two detents.
- Base: slides on from the front on a dovetail and clicks in. The groove is hidden under the case, so the case also looks clean without the base.
- Screws: none.

## Source

The OpenSCAD file is parametric. Set `part` to `body`, `inlay`, `lid`, `base`, `key_prg`, `key_rst` or `assembly`, and `label` to the name you want on the front. The labels need the font Inter (Bold) installed. Inter is free under the SIL Open Font License.

## Related projects

These cases were made for stationary nodes that connect an OpenClaw agent to LoRa mesh networks:

- [openclaw-meshtastic](https://github.com/fintlp/openclaw-meshtastic): OpenClaw channel plugin for Meshtastic
- [openclaw-meshcore](https://github.com/fintlp/openclaw-meshcore): OpenClaw channel plugin for MeshCore

## Licence

The models, source files and images in this repository are licensed under
[Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)](LICENSE).
You may print, remix and sell them, as long as you credit this repository and share
remixes under the same licence.

## Trademarks

Meshtastic® is a registered trademark of Meshtastic LLC. MeshCore is the name of the
MeshCore project. Heltec is a trademark of Heltec Automation. The names are used here
only to describe compatibility. This project is not affiliated with or endorsed by any
of them. Trademarks and logos are not covered by the CC BY-SA licence above.
