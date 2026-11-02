# Ableton Max for Live device: br.pitchshift.2.0  

By Brian Riordan  
guaguanco127 [at] gmail [dot] com  
brianriordanmusic [at] gmail [dot] com  
[https://www.brianriordanmusic.com/](https://www.brianriordanmusic.com/) 

Repository for br.pitchshift.2.0, with all related files, can be found here: [https://github.com/guaguanco127/br.pitchshift](https://github.com/guaguanco127/br.pitchshift)  
Additional programs can be found here: [https://github.com/guaguanco127/br.max](https://github.com/guaguanco127/br.max)  

Versions 1.1 through 2.0 were updated with Max 9. Version 1.0 was created with Max/MSP 8.5.6. 

## Table of Contents 

[What's New in 2.0](#whats-new-in-20)  
[What's New in 1.4](#whats-new-in-14)  
[What's New in 1.3](#whats-new-in-13)  
[What's New in 1.1](#whats-new-in-11)  
[About](#About)  
[What is a Max for Live Device?](#M4L)  
[How To Install](#Install)  

## What's New in 2.0

- **Same device, 2.0 sound engine.** The device now runs the same engine as the new br.pitchshift.2.0 abstraction: the Lowpass and Highpass only do their filter math while a dial moves and do no work at all while the effect is bypassed, and Dry/Wet glides inside the engine.
- The controls, their names and the 1.4 On/Off timing are unchanged, so automation and presets from 1.4 carry over.
- **One version number.** Every file in this repository is now 2.0.

## What's New in 1.4

- **No dip or doubling when switching On/Off.** The pitch-shifted sound leaves the FFT 1536 samples after the sound goes in. Turning On now keeps the dry sound playing until the shifted sound arrives, then crossfades to it. Turning Off crossfades straight back to the dry sound, so the shifted tail no longer plays on top of it.
- The wait follows the current sample rate, so it lines up at any sample rate.
- The controls and their names are unchanged, so automation and presets from 1.3 carry over.

## What's New in 1.3

- **Frozen Max for Live device.** The device now carries its helper files inside it, so copying the .amxd alone is enough.
- **One version number.** Every file in this repository is now 1.3, including the helper files. Nothing changed in the sound.

## What's New in 1.1

- **Much lower CPU.** The spectral processing switches itself off completely while the effect is bypassed. Resting CPU dropped to about 1%, and about 3% while shifting.
- **Cleaner highs.** Partials shifted above the top of the audio range are now dropped instead of folding back down as metallic, out-of-tune tones.
- **New Lowpass and Highpass controls** filter the sound going into the pitch shifter (the dry sound is untouched). Trimming noisy highs and rumbling lows before shifting keeps them from turning into artifacts.
- **Self-contained.** Everything it needs is included (the pitch-shifting FFT patch "br.pitchshift.pfft" ships in each folder); it no longer relies on Max's example files.
- **Starts bypassed** when loaded.

## <a name="About"></a>About

This is a spectral Max/MSP abstraction, and Ableton Max for Live device that allows the user to transpose the pitch of a stereo signal up to two octaves and down to two octaves. Good for harmonization and microtonal pitch-shifting. Currently works in any sample rate or bit depth.

This effect introduces a latency of 1536 samples (the FFT window of 2048 minus its hop of 512). For a latency-free version of a pitch-shifter (that introduces some artifacts) use [br.whammy](https://github.com/guaguanco127/br.whammy) instead.  

Only works as an abstraction or a device. External objects and RNBO not available (the FFT shifter is a pfft~, which RNBO cannot export). The abstractions need the file "br.pitchshift.pfft.2.0.maxpat" in the same folder (it is in the MaxMSP Abstraction folder); the Max for Live device is frozen and already contains it.

**On/Off:** Turn the effect on or bypass it. The default is bypass.
  
**Pitchshift:** Pitch-shift factor in semitones, -24 to 24. The default is 0. Microtonal pitch-shifting is possible by using numbers in between integers. For example, -0.50 is pitch-shifted down by a quarter tone.   

**Dry/Wet:** The amount of dry and wet signal between 0 and 100. The default is 100. The wet signal is latent by 1536 samples. 

**Lowpass:** Filters the high frequencies out of the sound before it is pitch-shifted, between 500 Hz and 20,000 Hz. The default is 20,000 Hz (fully open). Lower it to keep noisy highs from turning into artifacts, especially when shifting up.

**Highpass:** Filters the low frequencies out of the sound before it is pitch-shifted, between 20 Hz and 1,000 Hz. The default is 20 Hz (fully open). Around 40 Hz removes rumble that would otherwise be shifted up into audible range.

## <a name="M4L"></a>What Is a Max For Live Device?

Max For Live brings the power and flexibility of Max to Ableton Live. Max For Live gives you access to hundreds of exclusive custom plug-ins (Live Devices) as well as the tools to build your own. These can be MIDI and audio effects, audio and video synthesizers, 3D Jitter visuals, as well as tools that interact with the Live application itself, via the Live API.

## <a name="Install"></a>How To Install

1. Make sure you have the Ableton Live Suite installed in your computer. Make sure Ableton is turned off while installing. 

2. For Macintosh:  
Go to your user folder  
Then Music > Ableton > User Library > Presets > Audio Effects > Max Audio Effect  
Copy and paste br.pitchshift.2.0.amxd into that folder

3. For Windows: \Users\[username]\Documents\Ableton\User Library\Presets\Audio Effects\Max Audio Effect  

4. Open Ableton Live. On the left-hand side, look for Max for Live > Max Audio Effect and then the name of this device.

5. Either double click on the device, or drag/drop it onto the track where you wish to use it.

**The device is frozen:** its helper files are inside the .amxd, so no other files are needed.

## <a name="Credits"></a>Credits

Built around gizmo~ (Cycling '74).
