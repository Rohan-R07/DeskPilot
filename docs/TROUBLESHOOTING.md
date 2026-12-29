# Troubleshooting — DeskPilot

Historical issues encountered during setup and deployment, with verified observations and safe recovery steps.
**Rule:** Never present a speculative cause as a confirmed fix.

---

## Problem 1: `LockdownClient.Error.muxError`
- **Symptoms:** Error returned while running `xtool devices`.
- **Error message:** `LockdownClient.Error.muxError`
- **Environment:** Ubuntu 24.04.5 LTS (WSL2) with `xtool` and physical iPhone 12 mini.
- **Diagnostic commands:**
  - `echo "$USBMUXD_SOCKET_ADDRESS"`
  - `idevice_id -l`
  - `pgrep -a usbmuxd`
- **Actions attempted:** Restarting `usbmuxd` and checking active transport (direct USB vs. Windows TCP forwarding).
- **Verified results:** Pairing validation was restored at least once after restarting `usbmuxd`.
- **Remaining uncertainties:** Whether the error was triggered by a stale `usbmuxd` session, transport mismatch, or USB disconnect.
- **Safe recovery procedure:** Confirm which transport is active (`usbipd` vs. `portproxy`), restart `usbmuxd` if using local USB, reconnect cable, re-run `idevice_id -l`, then `xtool devices`.

---

## Problem 2: `idevicepair` error code `-8`
- **Symptoms:** Pairing check fails to communicate with `lockdownd`.
- **Error message:** `Could not connect to lockdownd` (error code `-8`).
- **Environment:** Ubuntu WSL2, `libimobiledevice` / `usbmuxd`.
- **Diagnostic commands:**
  - `idevicepair validate`
  - `idevice_id -l`
  - `sudo service usbmuxd status` (or `pgrep -a usbmuxd`)
- **Actions attempted:** Restarting `usbmuxd`.
- **Verified results:** Pairing validation succeeded at least once after restart.
- **Remaining uncertainties:** Exact trigger not confirmed.
- **Safe recovery procedure:** Unlock iPhone, trust the computer if prompted, restart `usbmuxd`, and re-run `idevicepair validate`.

---

## Problem 3: `usbmuxd` Restart Workaround
- **Symptoms:** Intermittent loss of device pairing / lockdown communication.
- **Actions attempted:** Restarting `usbmuxd` on Ubuntu WSL2.
- **Verified results:** Restored pairing validation at least once.
- **Remaining uncertainties:** Not yet verified as a permanent fix across reboots or cable reconnects.
- **Safe recovery procedure:** Restart `usbmuxd` only when using local USB passthrough (not needed when forwarding directly to Windows `AppleMobileDeviceProcess`).

---

## Problem 4: `xtool opTimeout`
- **Symptoms:** Deployment times out after packaging and connecting.
- **Observed progress before timeout:**
  ```text
  [Unpacking app] 100%
  [Preparing device] 100%
  [Provisioning] 100%
  [Signing] 100%
  [Packaging] 100%
  [Connecting] 100%
  ```
- **Error message:** `opTimeout`
- **Environment:** Ubuntu WSL2 deploying via `xtool dev run --usb` to iPhone 12 mini.
- **Diagnostic commands:**
  - `idevicepair validate`
  - `nc -vz -w 3 <WSL_GATEWAY_IP> 27015` (if using TCP forwarding)
  - Check if iPhone screen is unlocked and awake.
- **Verified results:** Earlier stages completed to 100%; timeout occurred after `[Connecting] 100%`.
- **Remaining uncertainties:** **Exact root cause is NOT confirmed** (could relate to transport stability, WSL2/USB latency, iOS lockdown state, or Developer Mode/trust prompt blocking launch).
- **Safe recovery procedure:** Keep iPhone unlocked, verify active transport, confirm Developer Mode is enabled, check Windows `portproxy` / `usbipd` state, and retry `xtool dev run --usb`.

---

## Problem 5: WSL2 NAT Connectivity to Port `27015`
- **Symptoms:** Ubuntu inside WSL2 could not reach Windows Apple device service at `127.0.0.1:27015`.
- **Environment:** Windows 11 + WSL2 NAT networking.
- **Previously observed values:**
  - Windows host gateway from WSL2: `172.23.176.1`
  - Forwarded target: `172.23.176.1:27015` → `127.0.0.1:27015`
- **Diagnostic commands:**
  - Ubuntu: `ip route show | grep default`
  - Ubuntu: `nc -vz -w 3 172.23.176.1 27015`
  - Windows: `netsh interface portproxy show all`
- **Actions attempted:** Configured Windows `portproxy` and a firewall rule for port `27015`.
- **Verified results:** `nc -vz -w 3 172.23.176.1 27015` succeeded.
- **Remaining uncertainties:** TCP connectivity was verified, **but end-to-end USBMUX protocol communication over this path was NOT automatically confirmed.** Also, WSL2 gateway IP can change after Windows reboot.
- **Safe recovery procedure:** Rediscover gateway IP with `ip route show | grep default`, update `portproxy` if needed, keep firewall restricted to the WSL interface, and re-test `idevice_id -l`.

---

## Problem 6: iOS Untrusted Developer Warning
- **Symptoms:** App installs, but iOS refuses to launch it with an **Untrusted Developer** warning.
- **Environment:** iPhone 12 mini (previously reported iOS 27.3.1).
- **Safe recovery procedure (on iPhone):**
  1. Open **Settings → General → VPN & Device Management**.
  2. Under **Developer App**, select the developer Apple Account entry.
  3. Tap **Trust** and confirm.
  4. Retry launching DeskPilot.
- **Remaining uncertainties:** Confirm trust remains active after Developer Mode restart.

---

## Problem 7: Developer Mode Required
- **Symptoms:** iOS prompts that **Developer Mode** must be enabled before running development apps.
- **Environment:** iPhone 12 mini (previously reported iOS 27.3.1).
- **Actions attempted:** Device restart was initiated to enable Developer Mode.
- **Safe recovery procedure (on iPhone):**
  1. Open **Settings → Privacy & Security → Developer Mode**.
  2. Toggle **Developer Mode** ON.
  3. Restart the iPhone when prompted.
  4. After reboot, unlock the phone and tap **Turn On** on the confirmation dialog.
- **Verified results:** Restart was initiated; completion and first app launch are **still pending verification**.
