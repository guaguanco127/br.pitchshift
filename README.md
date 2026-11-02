# Max/MSP Patches, Abstractions, Externals, RNBO, VSTs, and Ableton Max for Live 

## br.pitchshift.2.0


By Brian Riordan  
guaguanco127 [at] gmail [dot] com  
brianriordanmusic [at] gmail [dot] com  
[https://www.brianriordanmusic.com/](https://www.brianriordanmusic.com/) 

Repository for br.pitchshift.2.0, with all related files, can be found here: [https://github.com/guaguanco127/br.pitchshift](https://github.com/guaguanco127/br.pitchshift)  
Additional programs can be found here: [https://github.com/guaguanco127/br.max](https://github.com/guaguanco127/br.max)  

Versions 1.1 through 2.0 were updated with Max 9. Version 1.0 was created with Max/MSP 8.5.6. 

## Links

[What's New in 2.0](#whats-new-in-20)  
[What's New in 1.4](#whats-new-in-14)  
[What's New in 1.3](#whats-new-in-13)  
[What's New in 1.2](#whats-new-in-12)  
[What's New in 1.1](#whats-new-in-11)  
[About](#About)   
[Ableton Max for Live Device](https://github.com/guaguanco127/br.pitchshift/tree/main/Ableton%20Max%20For%20Live) To use inside of Ableton Suite   
[Max/MSP Abstraction](https://github.com/guaguanco127/br.pitchshift/tree/main/MaxMSP%20Abstraction) To use as an abstraction within Max/MSP   

**Max for Live note:** if Live's audio engine is off (no audio output device chosen, an orange bar at the bottom of Live), the device opens with its controls at 0 or their lowest value. Turn audio on and they jump to their default values by themselves.

## What's New in 2.0

- **Two files, same sound.** br.pitchshift is now split in two, like br.munge and br.scrub:
  - **br.pitchshift.2.0** is the plain object: the whole pitch shifter with no panel. Every control inlet takes a number **or a signal**, so an LFO, an envelope or a follower can drive On/Off, Pitch, Dry/Wet, Lowpass or Highpass.
  - **br.pitchshift.ui.2.0** is the familiar panel and State outlet around it. It replaces br.pitchshift.abs.1.4: same 7 inlets and 3 outlets in the same order, so it swaps in without rewiring (retype the bpatcher file as br.pitchshift.ui.2.0).
- **Safe to modulate.** Values are kept inside each control's range whatever arrives. Dry/Wet, Lowpass and Highpass glide inside the object, so even a square wave cannot click. On/Off turns on while its signal is 0.5 or more and keeps the 1.4 timing (no dip, no doubled tail). Pitch is read every 20 ms, because the FFT shifter takes numbers only.
- **No extra CPU while bypassed or still.** The Lowpass and Highpass now run inside one gen~: their filter math is only redone while a cutoff moves, and nothing is filtered while the effect is bypassed.
- **Max for Live:** the device now runs the same 2.0 sound engine. Its controls, their names and the On/Off timing are unchanged, so automation and presets from 1.4 carry over.
- **Settings sent at load are never lost.** Every inlet holds its value until the sound engine reads it, and unconnected inlets start at their defaults.
- **New example patch** with the source menu (drum loop, voice, drone, mic), a **plain object** tab (the same messages into br.pitchshift.2.0), a **signal control** tab (LFOs into every inlet) and the State outlet tab.
- **One version number.** Every file in this repository is now 2.0.

## What's New in 1.4

- **No dip or doubling when switching On/Off.** The pitch-shifted sound leaves the FFT 1536 samples after the sound goes in. Turning On now keeps the dry sound playing until the shifted sound arrives, then crossfades to it. Turning Off crossfades straight back to the dry sound, so the shifted tail no longer plays on top of it.
- The wait follows the current sample rate, so it lines up at any sample rate.
- Every inlet, outlet, control and State message is unchanged, so 1.4 swaps in for 1.2 and 1.3 without rewiring.

## What's New in 1.3

- **Frozen Max for Live device.** The device now carries its helper files inside it, so copying the .amxd alone is enough.
- **One version number.** Every file in this repository is now 1.3, including the helper files. Nothing changed in the sound.

## What's New in 1.2

- **State outlet** (abstraction only): a new last outlet sends every setting as a named message the moment it changes (`on`, `pitch`, `drywet`, `lowpass`, `highpass`). See [State outlet](https://github.com/guaguanco127/br.pitchshift/tree/main/MaxMSP%20Abstraction#State).
- Every inlet and the L/R outlets are unchanged, so 1.2 swaps in for 1.1 without rewiring.
- **New example patch:** _br.pitchshift.example.1.2 with a demo source, messages into every inlet and a State outlet tab.
- The controls have readable names (On/Off, Pitchshift, Dry/Wet, Lowpass, Highpass), so presets and pattr show them clearly.
- The pfft file and the Max for Live device are unchanged (1.1).

## What's New in 1.1

- **Much lower CPU.** The spectral processing switches itself off completely while the effect is bypassed. Resting CPU dropped to about 1%, and about 3% while shifting.
- **Cleaner highs.** Partials shifted above the top of the audio range are now dropped instead of folding back down as metallic, out-of-tune tones.
- **New Lowpass and Highpass controls** filter the sound going into the pitch shifter (the dry sound is untouched). Trimming noisy highs and rumbling lows before shifting keeps them from turning into artifacts.
- **Self-contained.** Everything it needs is included (the pitch-shifting FFT patch "br.pitchshift.pfft" ships in each folder); it no longer relies on Max's example files.
- **Starts bypassed** when loaded.

## <a name="About"></a>About

This is a spectral Max/MSP abstraction, and Ableton Max for Live device that allows the user to transpose the pitch of a stereo signal up to two octaves and down to two octaves. Good for harmonization and microtonal pitch-shifting. Currently works in any sample rate or bit depth.

This effect introduces a latency of 1536 samples (the FFT window of 2048 minus its hop of 512). For a latency-free version of a pitch-shifter (that introduces some artifacts) use [br.whammy](https://github.com/guaguanco127/br.whammy) instead.  

Only works as an abstraction or a device. External objects and RNBO not available (the FFT shifter is a pfft~, which RNBO cannot export). The abstraction needs the file "br.pitchshift.pfft.2.0.maxpat" in the same folder (it is in the MaxMSP Abstraction folder); the Max for Live device is frozen and already contains it.

**On/Off:** Turn the effect on or bypass it. The default is bypass.
  
**Pitchshift:** Pitch-shift factor in semitones, -24 to 24. The default is 0. Microtonal pitch-shifting is possible by using numbers in between integers. For example, -0.50 is pitch-shifted down by a quarter tone.   

**Dry/Wet:** The amount of dry and wet signal between 0 and 100. The default is 100. The wet signal is latent by 1536 samples. 

**Lowpass:** Filters the high frequencies out of the sound before it is pitch-shifted, between 500 Hz and 20,000 Hz. The default is 20,000 Hz (fully open). Lower it to keep noisy highs from turning into artifacts, especially when shifting up.

**Highpass:** Filters the low frequencies out of the sound before it is pitch-shifted, between 20 Hz and 1,000 Hz. The default is 20 Hz (fully open). Around 40 Hz removes rumble that would otherwise be shifted up into audible range.

## <a name="Credits"></a>Credits

Built around gizmo~ (Cycling '74).
