# TheBulbs

A tube saturator VST3 and standalone app. Six tube voicings, triode or pentode wiring, bias, drive, dry/wet mix, and high-pass and
low-pass filters around the tube stage. Runs 4x oversampled; mono in is copied to both sides. The window is resizable.

The tube models are independent approximations written from general knowledge of how these tube families behave. They are not
measurements of, and are not affiliated with or endorsed by, any tube maker or amplifier maker.

## Controls
* **Tube**: 12AU7 / ECC82 (clean, low-gain), KT66 (round, bold low end), ECC83 / 12AX7 (high gain, bright), 6V6 (soft, compressed, mid-forward),
  KT88 (big, clean headroom), EL34 (upper-mid bite).
* **Wiring**: Triode (rounder, more 2nd harmonic) or Pentode (harder, more 3rd harmonic).
* **Drive** 0 to 10 (up to +30 dB into the tube), **Bias** -5 to +5 (hotter bias gives more even-harmonic asymmetry), **Mix**, **Output**.
* **High-pass** (20 Hz = off) before the tube so low end does not flood it; **Low-pass** (20 kHz = off) after it to tame fizz.
* Power-supply sag: pentodes and the 6V6 / KT66 / EL34 relax a little under sustained loud playing.
* 11 presets. The bulbs glow with the output level.

## Presets
The bar at the top of the window lists the factory presets and **Your presets**. **<** and **>** step through them. **Save** asks for
a name and stores all the current settings in `Documents / Umberfield Presets / TheBulbs` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
the TheBulbs built into The Workshop.

## Build
Push to GitHub; the Actions workflow builds the VST3 and standalone app (Windows, macOS, Linux) with JUCE 8, runs the DSP test and builds a
Windows installer. Manufacturer: Umberfield Audio (`uFx1`), plugin code `Bulb`.

## Installing (Windows, Mac and Linux)

Every push builds all three on GitHub. Open the run under **Actions** and download from its artifacts:

- **TheBulbs-Windows** (from *Build*): run `TheBulbs-Setup.exe`. The VST3 goes to `C:\Program Files\Common Files\VST3\Umberfield Audio`, the app to
  `C:\Program Files\Umberfield Audio`, with a Desktop shortcut if you want one.
  A copy from before the Umberfield Audio folder is removed. The bare VST3 is in the download too.
- **TheBulbs-Mac** (from *Build Mac*): open `TheBulbs-Mac.pkg`, for Intel and Apple Silicon, macOS 11 or later. It installs the VST3, the Audio
  Unit (Logic, GarageBand), and the app in *Applications / Umberfield Audio* with a Desktop shortcut if you want one. It is not signed with an Apple developer account, so the first time macOS
  blocks it: open *System Settings > Privacy & Security* and click *Open Anyway*.
- **TheBulbs-Linux** (from *Build*): unpack `TheBulbs-Linux.tar.gz` and run `./install.sh`. The VST3 goes to `~/.vst3/Umberfield Audio`, the app to
  the applications menu, with a Desktop shortcut if you want one.
  `./install.sh --uninstall` removes it. Built on Ubuntu 24.04 (needs glibc 2.39 or later).

## Bookends

The strip along the bottom puts the two amplifiers of Umberto's hand-built pedal around the whole plugin: a MOSFET booster with a
fixed 5k resistor in front and a Fetzer Valve JFET stage behind, with a volume knob ahead of the JFET. It is off by default and then a plain wire, so songs
saved before it sound the same. **Volume** at 0 dB is as loud as without Bookends; higher is louder and warmer. Switched on, the
two stages add about one sample of delay (0.02 ms), which is not reported to the host. Factory presets leave the strip as it is.
