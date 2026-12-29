# Device Setup — DeskPilot

This document covers the Windows 11 host, WSL2 Ubuntu environment, networking, and physical iPhone deployment workflow.

> **Important:**
> - Never assume previously observed IP addresses, gateway values, or USB `BUSID`s are still current — always rediscover them.
> - **Do not** assume direct `usbipd-win` USB passthrough and Windows `usbmux` TCP port forwarding can be used simultaneously. Confirm which transport is active before deploying.
> - Keep port forwarding restricted to the intended WSL interface — never expose Windows Apple device services to public networks.

---

## 1. Windows Side (PowerShell — Run as Administrator when required)

### Environment (previously reported)
- Windows 11
- AMD Ryzen AI 7 350, 24 GB RAM, 1 TB SSD, integrated AMD Radeon graphics
- `usbipd-win`
- Apple Devices application / `AppleMobileDeviceProcess`
- Windows TCP port `27015` (Apple `usbmux` service on `127.0.0.1:27015`)

### Inspect USB devices and active `BUSID`
```powershell
usbipd list
```

### Inspect process listening on TCP port 27015
```powershell
netstat -ano | findstr :27015
Get-Process -Id <PID>
```

### Inspect Windows `portproxy` rules
```powershell
netsh interface portproxy show all
```

### Inspect firewall rules for port 27015
```powershell
Get-NetFirewallRule | Where-Object { $_.DisplayName -match "27015|usbmux|WSL" }
```

### Configure `portproxy` (only if using Windows USBMUX forwarding)
Replace `<WSL_GATEWAY_IP>` with the current WSL2 host gateway IP discovered from Ubuntu:
```powershell
netsh interface portproxy add v4tov4 listenaddress=<WSL_GATEWAY_IP> listenport=27015 connectaddress=127.0.0.1 connectport=27015
```

---

## 2. Ubuntu Side (WSL2)

### Environment
- **Verified:** Ubuntu 24.04.5 LTS (Noble Numbat)
- **Verified binaries:** `/usr/local/bin/xtool`, `/usr/bin/idevice_id`, `/usr/bin/idevicepair`, `/usr/bin/ideviceinfo`, `/usr/sbin/usbmuxd`
- **Previously reported:** Swift 6.4.4, Darwin SDK from Xcode 27.3 (`swift` was not on non-login sandbox PATH during doc setup; verify in an interactive shell with `swift --version`).

### Verify tools & device utilities
```bash
swift --version
xtool --version
idevice_id -l
idevicepair validate
ideviceinfo -k ProductType
ideviceinfo -k ProductVersion
```

*(Never commit or store the device UDID returned by `idevice_id -l`.)*

---

## 3. WSL2 NAT Networking

WSL2 currently uses **NAT networking**.

### Previously observed values (historical — rediscover dynamically)
- WSL gateway (Windows host IP as seen from WSL): `172.23.176.1`
- Windows Apple device service: `127.0.0.1:27015`
- Forwarded Windows service: `172.23.176.1:27015`

### Rediscover the current WSL gateway IP
```bash
ip route show | grep default
```

### Test TCP reachability to forwarded Windows `usbmux` port
```bash
nc -vz -w 3 <WSL_GATEWAY_IP> 27015
```
> Note: A successful `nc` check confirms **TCP connectivity only**, not end-to-end USBMUX protocol communication.

### Purpose of `USBMUXD_SOCKET_ADDRESS`
When forwarding Apple's Windows `usbmux` service into WSL over TCP, `USBMUXD_SOCKET_ADDRESS` tells `libimobiledevice` / `usbmuxd` clients to connect to the TCP endpoint instead of the local Unix socket `/var/run/usbmuxd`:

```bash
export USBMUXD_SOCKET_ADDRESS=<WSL_GATEWAY_IP>:27015
```

Only set this when using the **Windows USBMUX forwarding** transport. When using **direct `usbipd-win` passthrough** into WSL with local `usbmuxd`, unset `USBMUXD_SOCKET_ADDRESS` so tools talk to the local `usbmuxd` daemon.

---

## 4. Transport Check Before Deploying

Always verify which transport is active:
1. If `USBMUXD_SOCKET_ADDRESS` is set (`echo "$USBMUXD_SOCKET_ADDRESS"`), you are targeting the **Windows TCP forwarding** path.
2. If unset, you are targeting local **WSL `usbmuxd` + `usbipd-win`**.
3. Run `idevice_id -l` and `xtool devices` to confirm the device is visible over the chosen path before building/deploying.

---

## 5. Build & Deployment Commands

Run from `/home/rohan_r/Projects/ios/DeskPilot`:

```bash
# Detect physical device
xtool devices

# Compile / build the app
xtool dev build

# Full pipeline: build, provision, sign, package, install, and run via USB
xtool dev run --usb
```

### Pipeline Stages Explained

| Stage | What happens |
| --- | --- |
| **Compilation** | SwiftPM compiles `Sources/DeskPilot` against the iOS Darwin SDK. |
| **Provisioning** | `xtool` prepares/fetches the provisioning profile for the bundle ID and Apple Account. |
| **Signing** | The compiled app bundle is code-signed for the target iPhone. |
| **Packaging** | App bundle and assets are packaged into an installable payload (`.ipa`/app directory). |
| **Installation** | The payload is transferred and installed on the iPhone via USBMUX / lockdown. |
| **Launching** | iOS starts the app process (requires **Developer Mode** enabled and developer certificate trusted). |
| **Runtime verification** | Visual/functional confirmation that DeskPilot actually opened and runs without crashing. |
