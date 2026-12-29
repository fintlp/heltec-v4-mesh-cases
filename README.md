# Heltec V4 mesh cases

3D-printable desk cases for the Heltec WiFi LoRa 32 V4.3 (ESP32-S3, SX1262) with the L76K GPS module, in two variants:

- [`meshtastic/`](meshtastic/) for nodes running Meshtastic® firmware
- [`meshcore/`](meshcore/) for nodes running MeshCore firmware

The two variants differ only in the technical marking on the front: **MT 868** on the Meshtastic case and **MC 868** on the MeshCore case, so each node can be told apart at first sight. Lid, base and keys are the same in both folders.

## Part of the Mesh Monitor Station family

The node cases belong to the same design family as the [Mesh Monitor Station](https://github.com/fintlp/mesh-monitor-station) and [its case](https://github.com/fintlp/mesh-monitor-station#cases): black, with white lettering flush with the front. Here an MT 868 node stands beside the station and a Radtel RT-950 Pro handheld.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/station-family-night.jpg">
  <img src="images/station-family-day.jpg" alt="Mesh Monitor Station on its stand, with a Radtel RT-950 Pro handheld on the left and an MT 868 node in this case on the right">
</picture>

## The cases

| Meshtastic | MeshCore |
| --- | --- |
| ![Meshtastic case](meshtastic/images/heltec_v4_rev8_render_nobase_meshtastic.png) | ![MeshCore case](meshcore/images/heltec_v4_rev8_render_nobase_meshcore.png) |
| ![Meshtastic case, front](meshtastic/images/heltec_v4_rev8_front_nobase_meshtastic.png) | ![MeshCore case, front](meshcore/images/heltec_v4_rev8_front_nobase_meshcore.png) |
| ![Meshtastic case with USB-C cable](meshtastic/images/heltec_v4_rev8_render_usb_meshtastic.png) | ![MeshCore case with USB-C cable](meshcore/images/heltec_v4_rev8_render_usb_meshcore.png) |

Renders made in Blender from the OpenSCAD source. The screens show the stock home screens of Meshtastic 2.7 and MeshCore companion 1.19 with example values.

### Optional base plate

The case stands on its own. The optional base plate slides on from the front. It is as wide as the case and adds weight low down plus 22 mm of depth at the back, so the case is harder to tip over. A narrow shadow gap marks the joint.

| Meshtastic | MeshCore |
| --- | --- |
| ![Meshtastic case with base](meshtastic/images/heltec_v4_rev8_render_meshtastic.png) | ![MeshCore case with base](meshcore/images/heltec_v4_rev8_render_meshcore.png) |
| ![Meshtastic case with base, front](meshtastic/images/heltec_v4_rev8_front_meshtastic.png) | ![MeshCore case with base, front](meshcore/images/heltec_v4_rev8_front_meshcore.png) |

The case stands upright on a shelf or desk. It is screwless: the board clicks in, the back lid slides in from the top and clicks, and the optional base plate slides on from the front and clicks. The marking and the P / R labels are printed as a white inlay in the first layers.

Each variant has the same layout:

| Folder | Contents |
| --- | --- |
| `stl/` | Ready-to-print STL files, already in print orientation |
| `source/` | OpenSCAD source (parametric) |
| `images/` | Renders and print layout |

## Parts

| File | Qty per case | Colour | Orientation on the plate |
| --- | --- | --- | --- |
| `heltec_v4_rev8_body_<variant>.stl` | 1 | black | front face down |
| `heltec_v4_rev8_inlay_<variant>.stl` | 1 | white | load together with the body (see below) |
| `heltec_v4_rev8_lid.stl` | 1 | black | flat, outside face down |
| `heltec_v4_rev8_base.stl` | 1 (optional) | black | standing on its front face |
| `heltec_v4_rev8_key_prg.stl` | 1 | white | upright, on the cone tip |
| `heltec_v4_rev8_key_rst.stl` | 1 | black | upright, on the cone tip |

All STL files are already in print orientation. Do not rotate them, and never move the inlay apart from its body.

## Print settings

Settings for an Anycubic Kobra S1 Max with ACE 2 Pro, Anycubic Slicer Next (OrcaSlicer based), 0.4 mm nozzle, textured PEI plate.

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

- Base (optional): 100 % infill, so it adds weight (about 33 g in PETG). 5 mm brim. It stands tall on a narrow foot, ideally print it on the same plate as a case.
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
- Base (optional): slides on from the front on a dovetail and clicks in. The groove is hidden under the case, so the case also looks clean without the base.
- Screws: none.

## Source

The OpenSCAD file is parametric. Set `part` to `body`, `inlay`, `lid`, `base`, `key_prg`, `key_rst` or `assembly`, and `label` to the marking you want on the front. The default is `"MT 868"` or `"MC 868"`; any short text works, for example `"MT 915"` for a 915 MHz node or `"NODE 1"`. Font and size stay the same. The labels need the font Inter (Bold) installed. Inter is free under the SIL Open Font License.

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

Meshtastic® is a registered trademark of Meshtastic LLC. Meshtastic software components are released under various licenses, see GitHub for details. No warranty is provided - use at your own risk.

This project is not affiliated with or endorsed by Meshtastic LLC. Learn more about Meshtastic at [meshtastic.org](https://meshtastic.org).

MeshCore is the name of the MeshCore project. Heltec is a trademark of Heltec Automation, and Radtel is a trademark of its owner. These names are used only descriptively, and this project is not affiliated with or endorsed by them.

The CC BY-SA 4.0 licence covers the case design only. It does not cover the Meshtastic, MeshCore or Heltec names or logos. The cases carry no project logo or name, only the technical marking.
