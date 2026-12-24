# Step 3 — Join the fleet trusted network (remote site node)

You will receive the secret bits (WireGuard keys/config, SSH key, internal domain/DNS address)
privately — never commit them.

## 1. Hostname + SSH
- Set hostname `jeffy-box` (System → System → Hostname, or `uci set system.@system[0].hostname='jeffy-box'`).
- Install the fleet SSH public key (the commander sends it):
  `cat >> /etc/dropbear/authorized_keys` (or `/etc/ssh/authorized_keys` depending on dropbear/openssh).
- Change root password; disable password login once key works.

## 2. LAN plan
- Keep a simple LAN subnet on your side (example: `192.168.88.1/24`), DHCP + DNS enabled.
- Your router's WAN gets internet from your ISP/modem (DHCP or PPPoE); the fleet WireGuard tunnel
  runs over WAN.

## 3. WireGuard tunnel to the fleet hub
Example `config/wireguard-jeffy.conf.example` (placeholders; the commander will send the real values;
private key generated **on the router** and never leaves it):

```sh
umask 077
wg genkey | tee /etc/wireguard/jeffy.key | wg pubkey > /etc/wireguard/jeffy.pub
# send only the PUBLIC key to the commander; they add the peer on the fleet hub
```
Then install the peer config (interface `wg0`, `AllowedIPs` for the fleet subnets only — NOT
`0.0.0.0/0` unless the commander says so), enable on boot.

## 4. DNS + routes
- Point router DNS at the fleet DNS name/IP (or keep local DNS and add a forward zone for the internal
  fleet domain).
- Add static routes for the fleet subnets through `wg0` (the commander will send the current list and
  exact prefixes — subnet audit pending).
- Firewall zones (Network → Firewall): `wan` (internet), `fleet` (wg0), `lan`. Allow `lan → fleet`,
  deny `wan → lan` (except established), allow `fleet → lan` only from fleet management addresses.

## 5. Trust phase 2 (later — when the fleet CA/RADIUS is ready)
- You'll get a device certificate from the fleet CA; WiFi SSID for the fleet becomes **WPA3-Enterprise
  EAP-TLS**; services use mTLS identity instead of IP allowlists.
- Keep the router firmware updated; signed config verification comes from the fleet image updates.

## 6. Verify + report
```sh
wg show                                   # handshake should be recent
ping <fleet-hub-internal-name>
opkg/apk list-installed | grep -E 'wireguard|luci|curl'
```
Send the commander: `wg show` public key + endpoint used + local LAN subnet + router model.
