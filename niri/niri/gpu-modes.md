# Niri + dGPU Modes

## Current setup (iGPU-only Niri)

Three layers lock Niri to AMD iGPU:

1. **`~/.local/bin/start-niri`** — runtime env lockdown
2. **`~/.config/niri/cfg/display.kdl`** — HDMI-A-1 output commented out
3. **`~/.config/environment.d/nvidia-prime.conf`** — `NVIDIA_PRIME=0` session-wide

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

GPU mode hardware: `supergfxctl -g` → currently **Hybrid** (dGPU still powered, just unused by Niri apps).

---

## Re-enabling dGPU (second TTY approach)

Yes — second TTY can run Niri with dGPU. dGPU drives external outputs (HDMI-A-1 wired to NVIDIA).

### Prereq

`supergfxctl -g` must be `Hybrid` or `Dedicated`, not `Integrated`. Switch with:
```bash
supergfxctl -m Hybrid   # needs reboot
```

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
