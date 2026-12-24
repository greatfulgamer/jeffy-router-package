# Step 1 — Identify the router (do this first)

1. Turn the router over. Photograph the **label** (sticker on the bottom/back). We need:
   - **Model** (e.g. Archer A9, Archer C7, Archer A7, TL-WR…)
   - **Hardware version / Ver** (e.g. `v2`, `v5`) — this is the critical one
   - Serial number, MAC address, default LAN IP/credentials (for access)
2. Check the OpenWrt support:
   - Table of Hardware: https://openwrt.org/toh/start (search the model + version)
   - Firmware selector: https://firmware-selector.openwrt.org/ (pick the exact version; current stable is **25.12.7**, released 2026-12-21)
   - If the exact version is not listed, **do not flash** — there may be a different image, or it may be unsupported.
3. Check the stock firmware page: log in to the router (default http://192.168.0.1 or 192.168.1.1),
   look at the firmware/hardware version line, and back up the stock config if offered.
4. Send the commander: model, hardware version, serial, photo of the label, current firmware version.

**Why so careful:** TP-Link often ships several hardware revisions under one name; the flash image is
revision-specific and the wrong one bricks the unit (then you need TFTP/serial recovery).
