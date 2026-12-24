# Jeffy Router Package — upgrade + join the fleet trusted network

**For:** Jeffy's remote node (router handed down from the commander — TP-Link, vintage, slightly
newer than an Archer A7; exact model TBD).
**Goal:** replace the stock firmware with **OpenWrt**, then join the fleet's trusted network as a
remote site node (WireGuard to the fleet hub, fleet DNS, SSH key, then later cert-based 802.1X/mTLS).

> ⚠️ **Do not flash anything until we confirm the exact model and hardware revision** printed on the
> label (e.g. "Archer A9 v2", "Archer C7 v5"). TP-Link revisions use different firmware images and a
> wrong image can brick the unit. Step 1 is just reading the label.

## Read in this order
1. [`docs/IDENTIFY-ROUTER.md`](docs/IDENTIFY-ROUTER.md) — find model + hardware version, check OpenWrt
   support, send the info back.
2. [`docs/FLASH-OPENWRT.md`](docs/FLASH-OPENWRT.md) — download the right factory image, flash from the
   stock web UI, configure it, plus recovery (TFTP/serial) if something goes wrong.
3. [`docs/JOIN-TRUSTED-NETWORK.md`](docs/JOIN-TRUSTED-NETWORK.md) — hostname `jeffy-box`, WireGuard
   client to the fleet hub, fleet DNS, SSH key, firewall zones. (The commander will send your
   WireGuard config / keys separately in the password manager — never in chat or this repo.)
4. [`config/`](config/) — example UCI/WireGuard config snippets with placeholders.

## Safety / rules
- No passwords, private keys, or WireGuard configs go in this repo or in chat.
- Keep the stock firmware backup somewhere safe before flashing.
- The router is the **edge**; it is not a fleet server. Trust is per-device (cert/key), not per-IP.
- If unsure at any step: stop and ask the commander before clicking upgrade.

## What the fleet side will send you (separately, private)
- exact OpenWrt firmware image for your model + sha256
- your WireGuard client config (private key on your side only)
- fleet SSH public key to install
- the internal domain name + DNS address of the fleet hub
