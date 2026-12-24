# Step 2 — Flash OpenWrt (after the exact image is confirmed)

Only do this once the commander confirms your model/version and sends the matching image + sha256.

## Before you start
- [ ] Wired PC connected directly to a **LAN** port of the router (not WAN).
- [ ] Internet access for downloading the image; verify `sha256sum` matches what the commander sent.
- [ ] Stock config backed up (if the stock UI offers export).
- [ ] Note current router admin password / default credentials from label.
- [ ] Do NOT use Wi-Fi for the flashing PC; do not power-cycle during the flash.

## Flash from TP-Link stock web UI
1. Browse to the router admin page (usually `http://192.168.0.1` or `http://192.168.1.1`).
2. Log in; open **Advanced → System Tools → Firmware Upgrade** (or similar).
3. Select the matching **factory** OpenWrt image (`...-factory.bin` for TP-Link) → Upgrade.
4. Wait 2–5 minutes; the router reboots into OpenWrt — LAN address becomes **192.168.1.1** by default.
5. Connect PC to LAN, get DHCP (or set static 192.168.1.10/24).
6. Open http://192.168.1.1 → LuCI. Set a strong **root password** immediately (System → Administration).
7. Enable SSH if needed (dropbear is on by default). Verify from your PC: `ssh root@192.168.1.1`.
8. If the commander gave you a **fleet OpenWrt image** (custom, e.g. `fleet-a7`), it has LuCI,
   WireGuard, ucert and fleet defaults preinstalled; if you got a stock OpenWrt image, install packages
   (OpenWrt 25.12 uses `apk`): `apk update && apk add luci luci-ssl luci-proto-wireguard wireguard-tools kmod-wireguard curl ca-bundle ucert`
   (on older 24.10 use `opkg` instead of `apk`).

## Recovery if something goes wrong
- **U-Boot TFTP recovery (most TP-Link Archer models):** put the factory image renamed per OpenWrt wiki
  (often `<Model>_tp_recovery.bin`, e.g. `ArcherC7v5_tp_recovery.bin`) on a TFTP server at
  **192.168.0.66/24**, connect via LAN port, power on while holding reset until recovery downloads.
  Exact filename/address is model-specific — check OpenWrt wiki page for your exact model/version.
- **Serial/UART console** (if available on the board): 115200 8N1, can interrupt U-Boot to TFTP.
- Ask the commander before trying a different model's recovery file.

## After OpenWrt boots — basic checks
```sh
ubus call system board            # confirm model/version matches what we expected
cat /etc/openwrt_release
ip -4 addr show
```
Record the device's MAC addresses and WAN/LAN layout; send them to the commander for the fleet
onboarding (hostname `jeffy-box`, DHCP reservation, WireGuard peer).
