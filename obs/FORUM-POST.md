# obsproject.com → Resources → Post resource → Scripts

**Title:** Ania Avatar
**Tag line:** Add a lip-synced Ania avatar (from the free Ania Player virtual camera) to your scene in one click.
**Version:** 2.1.1
**Download:** external URL — https://github.com/rob-d3v/ania-plugins/releases/download/v2.1.1/ania-avatar-obs-2.1.1.zip
**Source:** https://github.com/rob-d3v/ania-plugins/tree/main/obs (MIT)
**Supported:** Windows, Linux · OBS 28+ · not macOS

**Description:**
Ania Avatar puts a talking, lip-synced avatar into your current scene.

The avatar is animated by Ania Player, a free desktop app for Windows and Linux. It lip-syncs to your microphone or to an AI assistant's voice and outputs the result as a virtual camera called "Ania Virtual Camera". This script adds that camera to the current scene as a Video Capture Device and adds a chroma key filter that removes the green background, so you don't have to set either up by hand.

Setup:
1. Install Ania Player (https://avatar.diatech.solutions/downloads) and pick an avatar. Many avatars are free.
2. In Ania Player, open Virtual Studio, set the background layer colour to #00FF00, then turn on the virtual camera. On Linux this needs v4l2loopback once; the Player's guide shows the command.
3. In OBS, go to Tools → Scripts → +, choose ania-avatar.lua, then click "Add Ania avatar to this scene".

Optional: add https://avatar.diatech.solutions/ania-studio as a Custom Browser Dock to make narrated videos with the same avatar.

The script makes no network requests, reads no files and collects no data.

AI disclosure: this script was written with the help of an AI assistant and reviewed by the Ania team.

**Screenshots:** before posting, take 1 or 2 screenshots of the script panel and of the avatar keyed in a scene. Don't use the OBS logo, and don't put "OBS" in the resource name.
