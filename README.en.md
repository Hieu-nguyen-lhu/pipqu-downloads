<p align="center"><img src="assets/pipqu.png" width="84" height="84" alt="Pipqu" /></p>
<h1 align="center">Pipqu (Pipqu Studio)</h1>
<p align="center"><b>A 2D avatar that reacts to your voice</b><br/>Windows x64 · Việt / English · Beta</p>
<p align="center"><a href="https://pipqu-studio.pages.dev/">Website</a> &nbsp;|&nbsp; <a href="README.md">Tiếng Việt</a> · English &nbsp;|&nbsp; <a href="https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases">Releases</a> &nbsp;|&nbsp; <a href="https://github.com/Hieu-nguyen-lhu/pipqu-downloads/issues">Feedback</a></p>

**Pipqu Studio is a free PNGTuber application for Windows and OBS.** [Vietnamese setup guide](https://pipqu-studio.pages.dev/huong-dan-pngtuber-mien-phi/) · [Watch the demo](https://pipqu-studio.pages.dev/video/).

Pick a character, turn on your microphone and speak. Pipqu measures volume locally to animate your avatar. A separate output window gives OBS just the character, without the controls. No webcam or Pipqu account required.

![Pipqu Studio with an avatar preview, microphone controls, characters and expressions](assets/en-dark-page0.png)

## Download for Windows x64

| Edition | Download 0.9.5 Beta |
| :--- | :--- |
| **Installer** · installs for the current Windows user and adds a shortcut | [Download setup (.exe)](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases/download/v0.9.5/Pipqu-0.9.5-Setup.exe) |
| **Portable** · extract into its own folder and launch `Pipqu.exe` | [Download portable (.zip)](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases/download/v0.9.5/Pipqu-0.9.5-Portable.zip) |

[Release notes](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases/tag/v0.9.5) · [SHA-256 checksums](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases/download/v0.9.5/Pipqu-0.9.5-SHA256SUMS.txt) · [All releases](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases)

> This beta is not Authenticode-signed. Windows may warn that it cannot verify the publisher. Use this official release channel and compare your download against the published checksums with `Get-FileHash .\Pipqu-0.9.5-Setup.exe -Algorithm SHA256`. This is not a Microsoft Store package.

## From first launch to an OBS scene

1. Choose one of the 12 included characters. The five-step guide runs at first launch; press **?** or **F1** to replay it.
2. Select a microphone and turn it on. Speak at your usual volume, then adjust the mouth threshold so silence doesn't open the mouth. A five-second calibration is available under **Settings → Audio**. The mic is off on a fresh launch.
3. Open the output window. Add a **Window Capture** in OBS and select **Pipqu • Output**, not the Studio control panel. If transparent capture appears black, use a green or blue background with an OBS **Chroma Key** filter instead.
4. Add voice separately using OBS **Mic/Aux** or **Audio Input Capture**. Pipqu uses the mic for animation only; it does not send voice to OBS. Avoid adding the same mic twice. Record a short local test before streaming.

| First-run guide | Audio settings |
| :---: | :---: |
| ![Guided setup in the light theme](assets/en-light-guide1.png) | ![Microphone selection and calibration in the dark theme](assets/en-dark-page1.png) |

Use **Ctrl + Alt + F1…F12** for expressions, **Ctrl + Alt + M** for the Pipqu mic, and **Ctrl + Alt + O** for the output. **Ctrl + Alt + H** hides the output and mutes the *Pipqu* mic, not the OBS mic. Lock the output for click-through; open the tray icon to bring Studio back. The toolbar includes English/Vietnamese and light/dark switches.

## Getting updates

With automatic checks enabled and internet access, the app checks [official releases](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases) at startup. The prompt waits while the mic or output is active. **Download update** opens the release page in your browser; **Later** dismisses the prompt. Pipqu never silently downloads, installs or restarts itself. Check on demand or disable startup checks in **Settings → About**. Older versions that lack an updater need one manual download.

Before upgrading, right-click the tray icon and **quit Pipqu completely**. Run the new installer, or extract the new portable ZIP into its own folder. Both editions share your local preferences.

[Report an issue or suggest a feature](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/issues/new/choose) · [Privacy](docs/PRIVACY.md) · [Third-party notices](docs/THIRD-PARTY-NOTICES.txt) · [Release guide](docs/RELEASING.md)

This distribution repository hosts official downloads and feedback, not the application's private source.
