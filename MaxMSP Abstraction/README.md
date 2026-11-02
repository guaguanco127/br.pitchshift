# Max/MSP Abstraction: br.pitchshift.2.0 and br.pitchshift.ui.2.0  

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
[What's New in 1.2](#whats-new-in-12)  
[What's New in 1.1](#whats-new-in-11)  
[About](#About)   
[What is an abstraction?](#Abstraction)  
[How To Install](#Install)  
[How To Use](#Use)  
[State outlet](#State)  
[Example Patch](#Example)  

## What's New in 2.0

- **Two files, same sound.** br.pitchshift is now split in two, like br.munge and br.scrub:
  - **br.pitchshift.2.0** is the plain object: the whole pitch shifter with no panel. Every control inlet takes a number **or a signal**, so an LFO, an envelope or a follower can drive On/Off, Pitch, Dry/Wet, Lowpass or Highpass.
  - **br.pitchshift.ui.2.0** is the familiar panel and State outlet around it. It replaces br.pitchshift.abs.1.4: same 7 inlets and 3 outlets in the same order, so it swaps in without rewiring (retype the bpatcher file as br.pitchshift.ui.2.0).
- **Safe to modulate.** Values are kept inside each control's range whatever arrives. Dry/Wet, Lowpass and Highpass glide inside the object, so even a square wave cannot click. On/Off turns on while its signal is 0.5 or more and keeps the 1.4 timing (no dip, no doubled tail). Pitch is read every 20 ms, because the FFT shifter takes numbers only.
- **No extra CPU while bypassed or still.** The Lowpass and Highpass now run inside one gen~: their filter math is only redone while a cutoff moves, and nothing is filtered while the effect is bypassed.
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

Only works as an abstraction or a device. External objects and RNBO not available (the FFT shifter is a pfft~, which RNBO cannot export). Both abstractions need "br.pitchshift.pfft.2.0.maxpat" in the same folder, and br.pitchshift.ui.2.0 also needs br.pitchshift.2.0.maxpat; the Max for Live device is frozen and already contains what it needs.

**On/Off:** Turn the effect on or bypass it. The default is bypass.
  
**Pitchshift:** Pitch-shift factor in semitones, -24 to 24. The default is 0. Microtonal pitch-shifting is possible by using numbers in between integers. For example, -0.50 is pitch-shifted down by a quarter tone.   

**Dry/Wet:** The amount of dry and wet signal between 0 and 100. The default is 100. The wet signal is latent by 1536 samples. 

**Lowpass:** Filters the high frequencies out of the sound before it is pitch-shifted, between 500 Hz and 20,000 Hz. The default is 20,000 Hz (fully open). Lower it to keep noisy highs from turning into artifacts, especially when shifting up.

**Highpass:** Filters the low frequencies out of the sound before it is pitch-shifted, between 20 Hz and 1,000 Hz. The default is 20 Hz (fully open). Around 40 Hz removes rumble that would otherwise be shifted up into audible range.

## <a name="Abstraction"></a>What is an Abstraction?

An abstraction is a subpatcher that is saved as an external file, and can be used just like a standard Max object. As long as your abstraction can be found in the Max file path, you can type its name into a new object box and it will be loaded directly into your patch.  

By saving your logic in an abstraction, you can create modules that can be used in future work with little or no additional programming. This allows you to parlay your Max knowledge into more efficient work in the future, and will help you create programming systems that are modular and easier to maintain.

## <a name="Install"></a>How To Install

1. Make sure you have Max 9 installed in your computer. And, make sure you are using a Max patch that is inside of a folder.  

2. Copy br.pitchshift.2.0.maxpat, br.pitchshift.ui.2.0.maxpat and br.pitchshift.pfft.2.0.maxpat into the same folder as the Max patch you are using. **br.pitchshift will not work without br.pitchshift.pfft.2.0.maxpat** (the FFT shifter), and the .ui file uses br.pitchshift.2.0. To try it first, copy _br.pitchshift.example.2.0.maxpat too.  

3. For the version with the panel, create a bpatcher object. Then, go inside of its inspector, select "choose" next to "Patcher File" and select br.pitchshift.ui.2.0.maxpat. Size the bpatcher to 112 x 146 to show all of the controls.  

4. For the plain object, create an object called br.pitchshift.2.0 (for example: [br.pitchshift.2.0], do not include brackets) and control it through its inlets (see below).  

## <a name="Use"></a>How To Use

Both files have the same 7 inlets in the same order. The first two inlets are for the left and the right stereo signals. The first two outlets are the left and right outputs; br.pitchshift.ui.2.0 adds a third (last) outlet, the [State outlet](#State).

**br.pitchshift.ui.2.0:** every control has its own inlet. Sending a value to an inlet moves its on-screen control too, so the display always matches the sound. Hover over an inlet in Max to see the same information.

**br.pitchshift.2.0:** every control inlet (3 to 7) takes a number or a signal. A number is held until you send another one; a signal is followed as it moves. Inlets you never use start at the defaults below. Values outside a range are kept inside it.

| Inlet | Control | Type | Range | Default |
|---|---|---|---|---|
| 1 | Left audio in | Signal | | |
| 2 | Right audio in | Signal | | |
| 3 | On/Off | Int or signal | 0 = Bypass, 1 = On (a signal: on at 0.5 and above) | 0 |
| 4 | Pitch Shift | Float or signal | -24 - 24 semitones (a signal is read every 20 ms) | 0 |
| 5 | Dry/Wet | Float or signal | 0 - 100 % | 100 |
| 6 | Lowpass | Float or signal | 500 - 20000 Hz, before the pitch shift | 20000 |
| 7 | Highpass | Float or signal | 20 - 1000 Hz, before the pitch shift | 20 |

| Outlet | Output | Type |
|---|---|---|
| 1 | Left Out | Signal |
| 2 | Right Out | Signal |
| 3 | State (br.pitchshift.ui.2.0 only) | Messages: `<name> <value>` (see [State outlet](#State)) |

**Updating from 1.2, 1.3 or 1.4:** nothing to rewire. Replace br.pitchshift.abs and br.pitchshift.pfft with the three 2.0 files, and retype the bpatcher file (or object name) as br.pitchshift.ui.2.0. Use br.pitchshift.2.0 instead where you want no panel or want to drive the inlets with signals.

**Updating from 1.1:** 1.2 added the State outlet; every inlet and the L/R outlets are unchanged.

**Upgrading from 1.0:** inlets 1-5 are unchanged, but On/Off now defaults to 0 (bypass). Inlets 6 (Lowpass) and 7 (Highpass) are new.

Double click on the object and you can see inside of the object. This way you can study how it was built. 

## <a name="State"></a>State outlet

br.pitchshift.ui.2.0 only. The last outlet sends the current settings as named messages the moment they change, for example `pitch 7.`, `on 1`, `drywet 50.`. Clicking a control, numbers into the inlets and preset recalls all show up; repeats are filtered out. Use it to keep a display, Mira or another patch in sync. Pick them out by name with [route on pitch drywet lowpass highpass], not by position, so your patch keeps working if a later version adds controls.

| Name | Control | Values |
|---|---|---|
| on | On/Off | 0 = Bypass, 1 = On |
| pitch | Pitchshift | -24 - 24 semitones |
| drywet | Dry/Wet | 0 - 100 % |
| lowpass | Lowpass | 500 - 20000 Hz |
| highpass | Highpass | 20 - 1000 Hz |

## <a name="Example"></a>Example Patch

Open _br.pitchshift.example.2.0.maxpat (keep it in the same folder as the three br.pitchshift 2.0 files). Turn on the audio with the toggle, then raise the gain slider, which starts muted.

- **Source:** pick one from the menu (drum loop, Anton, drone, mic). It starts Off.
- **Pitch:** it opens bypassed, so click Pitch on the panel (or the On/Off toggle), then try the pitch messages (-12, -5, 0, 7, 12).
- **Messages:** every inlet has message boxes: Dry/Wet, Lowpass and Highpass.
- **plain object tab:** the same page with br.pitchshift.2.0 (no panel).
- **signal control tab:** an LFO (base + depth x cycle~) into every control inlet. It opens on, shifted up a fifth, with only Dry/Wet moving (0 - 100 % every 4 seconds); raise another column's depth to move it, or turn on the auto On/Off gate (on for 2 seconds, off for 2 seconds).
- **State outlet tab:** the numbers follow every setting as you change it on the panel or with the messages.

## <a name="Credits"></a>Credits

Built around gizmo~ (Cycling '74).
