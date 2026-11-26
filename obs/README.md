# Ania Avatar for OBS Studio

Your talking Ania avatar in an OBS scene, lip-synced to your mic or to your AI assistant's voice.

How it works: **Ania Player** (free, Windows and Linux) animates the avatar and outputs it as the virtual camera
**"Ania Virtual Camera"**. `ania-avatar.lua` adds that camera to the current scene and removes the green
background, in one click. Ania Studio (narrated videos) and the marketplace open in a Custom Browser Dock.

1. Install Ania Player: https://avatar.diatech.solutions/downloads — pick an avatar.
2. In the Player: **Virtual Studio** → background layer colour **#00FF00** → turn on the **virtual camera**.
   Linux needs `v4l2loopback` once (the Player's guide shows the command); Windows registers the camera in one click.
3. In OBS: **Tools → Scripts → +** → `ania-avatar.lua` → **Add Ania avatar to this scene**.
4. Optional: **Docks → Custom Browser Docks** → name `Ania Studio`, URL `https://avatar.diatech.solutions/ania-studio`.

macOS is not supported (no virtual camera in Ania Player for macOS).

The script sends nothing anywhere and reads no files. It was written with the help of an AI assistant and
reviewed by the Ania team. MIT licence.
