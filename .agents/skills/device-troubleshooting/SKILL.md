---
name: device-troubleshooting
description: Diagnose Windows USB, WSL2 NAT portproxy, usbmuxd, pairing, and xtool timeout issues.
---

# Skill: Device Troubleshooting

## Scope
Use when `xtool devices`, `idevicepair`, or `xtool dev run --usb` fails.

## Procedure
1. Read `docs/TROUBLESHOOTING.md` and `docs/DEVICE_SETUP.md`.
2. On **Windows (PowerShell)**: inspect `usbipd list`, `netstat -ano | findstr :27015`, `netsh interface portproxy show all`, and relevant firewall rules.
3. On **Ubuntu (WSL2)**: check `ip route show | grep default`, `echo "$USBMUXD_SOCKET_ADDRESS"`, `idevice_id -l`, `idevicepair validate`, and `pgrep -a usbmuxd`.
4. If using WSL2 NAT forwarding, test raw TCP reachability with `nc -vz -w 3 <WSL_GATEWAY_IP> 27015` (remember: TCP success ≠ full USBMUX success).
5. On **iPhone**: confirm device is unlocked, computer is trusted, **Developer Mode** is enabled, and the developer certificate is trusted.
6. Log exact error messages, commands attempted, and verified outcomes in `docs/TROUBLESHOOTING.md`.

## Safety Constraints
- Never expose port `27015` on public network interfaces.
- Never claim a speculative root cause is confirmed.
- Do not run destructive network/device resets without explicit user approval.
