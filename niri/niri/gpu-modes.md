# Niri + dGPU Modes

## Current setup (iGPU-only Niri)

Five layers lock Niri to AMD iGPU:

1. **`/etc/udev/rules.d/00-remove-nvidia.rules`** — removes any NVIDIA PCI device (vendor `0x10de`) from the bus the instant it appears:
   ```
   ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{remove}="1"
   ```
   This is why the dGPU doesn't show in `lspci` at all — it's not idle/suspended, it's *gone from the bus* (maximum battery savings).
2. **`/etc/modprobe.d/blacklist.conf`** — blacklists `nvidia`, `nvidia_drm`, `nvidia_modeset`, `nvidia_uvm`, `nouveau` kernel modules.
3. **`~/.local/bin/start-niri`** — runtime env lockdown
4. **`~/.config/niri/cfg/display.kdl`** — HDMI-A-1 output commented out
5. **`~/.config/environment.d/nvidia-prime.conf`** — `NVIDIA_PRIME=0` session-wide

Fish alias: `n` in `~/.config/fish/functions/n.fish` → wraps `start-niri`.

### What `start-niri` does

Bash script, exports before `exec niri`:

- `WLR_DRM_DEVICES=/dev/dri/card1` — bind wlroots to AMD
- `DRI_PRIME=0` — disable PRIME offload
- `__GLX_VENDOR_LIBRARY_NAME=mesa` — Mesa GLX
- `__EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/50_mesa.json` — Mesa EGL
- `VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/radeon_icd.json` — hide NVIDIA from Vulkan
- `LIBVA_DRIVER_NAME=radeonsi`, `AMD_VULKAN_ICD=RADV` — VAAPI/Vulkan → AMD
- Unsets `__NV_PRIME_RENDER_OFFLOAD`, `__VK_LAYER_NV_optimus`

GPU mode hardware: `supergfxctl -g` → **Hybrid**, but the dGPU is still fully off the bus thanks to the udev rule (layer 1) — Hybrid only means supergfxctl would *allow* the dGPU once the rule is gone.

Verified 2026-07-29 (iGPU-only, dGPU fully off):

- No `0x10de` device anywhere under `/sys/bus/pci/devices/` (dGPU not enumerated at all)
- No `nvidia`/`nouveau` kernel modules loaded — only `amdgpu`
- `/dev/dri` has only AMD `card1` + `renderD128`; running Niri process holds fds on `/dev/dri/card1` only
- ~11 W battery discharge, consistent with dGPU fully off

---

## Re-enabling dGPU (second TTY approach)

Yes — second TTY can run Niri with dGPU. dGPU drives external outputs (HDMI-A-1 wired to NVIDIA).

### Prereq

1. Disable the udev kill-rule, otherwise the dGPU is kicked off the bus the instant it enumerates:
   ```bash
   sudo mv /etc/udev/rules.d/00-remove-nvidia.rules /etc/udev/rules.d/00-remove-nvidia.rules.disabled
   sudo udevadm control --reload
   ```
2. Remove the `nvidia*` module blacklists from `/etc/modprobe.d/blacklist.conf` (keep `nouveau` blacklisted).
3. `supergfxctl -g` must be `Hybrid` or `Dedicated`, not `Integrated`. Switch with:
   ```bash
   supergfxctl -m Hybrid   # needs reboot
   ```
4. Reboot (or trigger a PCI rescan: `echo 1 | sudo tee /sys/bus/pci/rescan`). The dGPU should now show in `lspci`.

Reverse these steps to go back to iGPU-only.

### Steps

1. `Ctrl+Alt+F3`, login on TTY3.
2. Attach own seat to avoid input/display fight with TTY2 Niri:
   ```bash
   loginctl attach seat1
   ```
3. Create `~/.local/bin/start-niri-dgpu`:
   ```bash
   #!/bin/bash
   export WLR_DRM_DEVICES=/dev/dri/card0
   export DRI_PRIME=1
   export __GLX_VENDOR_LIBRARY_NAME=nvidia
   export __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/10_nvidia.json
   unset VK_ICD_FILENAMES
   export LIBVA_DRIVER_NAME=nvidia
   export XDG_CURRENT_DESKTOP=niri
   export XDG_SESSION_TYPE=wayland
   exec niri-session
   ```
4. `chmod +x ~/.local/bin/start-niri-dgpu`
5. Run `start-niri-dgpu` from TTY3.

### Config note

Default `display.kdl` has `HDMI-A-1` commented (iGPU Niri). For dGPU Niri, either:
- Use separate config: `NIRI_CONFIG=~/.config/niri/config-dgpu.kdl niri-session` with uncommented HDMI block, or
- Symlink/override per-seat.

### Caveats

- Two Niri instances = two compositors. Each owns its seat's apps/keybinds.
- dbus / `XDG_RUNTIME_DIR` per seat — `loginctl attach` handles it.
- Quick test: `WLR_DRM_DEVICES=/dev/dri/card0 niri` from TTY3 before full path.

---

## Per-app dGPU offload (no second Niri)

From iGPU Niri session, run single app on dGPU:
```bash
__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia \
  __VK_LAYER_NV_optimus=NVIDIA_only appname
```

Works for X11 apps via `prime-run` (if installed) or env vars for native Wayland (limited — most Wayland apps can't easily render to offload GPU without explicit support).
