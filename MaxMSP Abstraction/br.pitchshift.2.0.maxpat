{
 "patcher": {
  "description": "br.pitchshift.2.0 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/ -- Built around gizmo~ (Cycling '74).",
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 1,
   "revision": 4,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "openrectmode": 0,
  "openinpresentation": 0,
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "id": "obj-signature",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      860.0,
      520.0,
      60.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "br.pitchshift.2.0 -- Created by Brian Riordan, guaguanco127@gmail.com\nhttps://github.com/guaguanco127/\nCredits: built around gizmo~ (Cycling '74).",
     "linecount": 4
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "id": "why-core",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      10.0,
      760.0,
      33.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "2.0 CORE: every control inlet takes a plain number OR a signal (LFO, envelope, follower...). No UI here: br.pitchshift.ui.2.0 wraps this core and adds the panel and the State outlet. Same inlets, same outlets, same sound as 1.4.",
     "linecount": 2
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "id": "in-L",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      40.0,
      60.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "comment": "Left Signal In"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "id": "in-R",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      110.0,
      60.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "comment": "Right Signal In"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "id": "in-on",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      300.0,
      60.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "comment": "On/Off (int or signal) 0 = Bypass, 1 = On; a signal turns it on at 0.5 and above. Default 0"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "id": "in-pitch",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      560.0,
      60.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "comment": "Pitch Shift (float or signal) -24 - 24 semitones. Read every 20 ms (the pfft~ takes numbers only). Default 0"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "id": "in-dw",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      820.0,
      60.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "comment": "Dry/Wet (float or signal) 0 - 100 %. Default 100"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "id": "in-lp",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      940.0,
      60.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "comment": "Lowpass (float or signal) 500 - 20000 Hz, before the pitch shift. Default 20000"
    }
   },
   {
    "box": {
     "maxclass": "inlet",
     "id": "in-hp",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      1060.0,
      60.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "comment": "Highpass (float or signal) 20 - 1000 Hz, before the pitch shift. Default 20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "lm-on",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      336.0,
      100.0,
      100.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "loadmess 0"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "hold-on",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      300.0,
      140.0,
      40.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "signal"
     ],
     "text": "+~"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "lm-pitch",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      596.0,
      100.0,
      100.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "loadmess 0."
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "hold-pitch",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      560.0,
      140.0,
      40.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "signal"
     ],
     "text": "+~"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "lm-dw",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      856.0,
      100.0,
      100.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "loadmess 100."
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "hold-dw",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      820.0,
      140.0,
      40.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "signal"
     ],
     "text": "+~"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "lm-lp",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      976.0,
      100.0,
      100.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "loadmess 20000."
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "hold-lp",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      940.0,
      140.0,
      40.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "signal"
     ],
     "text": "+~"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "lm-hp",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1096.0,
      100.0,
      100.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "loadmess 20."
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "hold-hp",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1060.0,
      140.0,
      40.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "signal"
     ],
     "text": "+~"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "id": "why-hold",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1200.0,
      60.0,
      380.0,
      74.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "Each control inlet goes through a +~ that holds the last number sent (or passes a signal straight through), so a value that arrives at load is never dropped. loadmess = the 1.4 default; a host patch's own values arrive after it and replace it.",
     "linecount": 5
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "on-thr",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      300.0,
      180.0,
      60.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "signal"
     ],
     "text": ">=~ 0.5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "on-edge",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      300.0,
      215.0,
      45.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "bang",
      "bang"
     ],
     "text": "edge~"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "id": "on-1",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      300.0,
      250.0,
      29.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "id": "on-0",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      345.0,
      250.0,
      29.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "0"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "on-lm",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      390.0,
      250.0,
      75.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "loadmess 0"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "on-t",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      300.0,
      285.0,
      40.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "int",
      "int"
     ],
     "text": "t i i"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "id": "why-on",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1200.0,
      180.0,
      380.0,
      74.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "On/Off is an event: edge~ bangs when the signal crosses 0.5 (left = on, right = off), so a plain 0/1 or any gate signal works. loadmess 0 runs the Off chain once at load: starts bypassed, FFTs muted after 250 ms.",
     "linecount": 5
    }
   },
   {
    "box": {
     "id": "obj-501",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ],
     "patching_rect": [
      300.0,
      320.0,
      44.0,
      22.0
     ],
     "text": "sel 0 1"
    }
   },
   {
    "box": {
     "id": "obj-502",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      "bang"
     ],
     "patching_rect": [
      300.0,
      355.0,
      40.0,
      22.0
     ],
     "text": "t b b b"
    }
   },
   {
    "box": {
     "id": "ps14-off",
     "maxclass": "newobj",
     "text": "t b b b",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      "bang"
     ],
     "patching_rect": [
      420.0,
      355.0,
      50,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-504",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      300.0,
      390.0,
      33.0,
      22.0
     ],
     "text": "stop"
    }
   },
   {
    "box": {
     "id": "obj-506",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      345.0,
      390.0,
      48.0,
      22.0
     ],
     "text": "mute 0"
    }
   },
   {
    "box": {
     "id": "ps14-stop",
     "maxclass": "message",
     "text": "stop",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420.0,
      390.0,
      35,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "ps14-zero",
     "maxclass": "message",
     "text": "0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      470.0,
      390.0,
      29,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "ps14-ondel",
     "maxclass": "newobj",
     "text": "delay 46",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      300.0,
      425.0,
      58,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-503",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      420.0,
      425.0,
      64.0,
      22.0
     ],
     "text": "delay 250"
    }
   },
   {
    "box": {
     "id": "ps14-one",
     "maxclass": "message",
     "text": "1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      300.0,
      460.0,
      29,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-505",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420.0,
      460.0,
      48.0,
      22.0
     ],
     "text": "mute 1"
    }
   },
   {
    "box": {
     "id": "ps14-ramp",
     "maxclass": "message",
     "text": "$1 25",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      300.0,
      495.0,
      39,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "ps14-line",
     "maxclass": "newobj",
     "text": "line~",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "bang"
     ],
     "patching_rect": [
      300.0,
      530.0,
      34,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      240.0,
      320.0,
      39.0,
      22.0
     ],
     "text": "$1 25"
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "bang"
     ],
     "patching_rect": [
      240.0,
      355.0,
      34.0,
      22.0
     ],
     "text": "line~"
    }
   },
   {
    "box": {
     "id": "ps14-lb",
     "maxclass": "newobj",
     "text": "loadbang",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      520.0,
      320.0,
      58,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "ps14-dsp",
     "maxclass": "newobj",
     "text": "dspstate~",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "int",
      "float",
      "int",
      "int"
     ],
     "patching_rect": [
      520.0,
      350.0,
      67,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "ps14-lat",
     "maxclass": "newobj",
     "text": "expr 1536000. / max($f1\\, 1.)",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      520.0,
      385.0,
      160,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "ps14-why",
     "maxclass": "comment",
     "text": "LATENCY-TIMED (from 1.4) ON/OFF: the shifted sound leaves the pfft~ window-hop (1536 samples)\nafter it goes in. On: feed + unmute at once, but wait that long before crossfading\nbypass -> shifter output (no dip). Off: crossfade back at once (no doubled tail),\nmute after 250 ms. Wait = 1536 samples in ms from the real samplerate (dspstate~).",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1200.0,
      380.0,
      430.0,
      89.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "p-snap",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      560.0,
      180.0,
      85.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "float"
     ],
     "text": "snapshot~ 20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "p-clip",
     "numinlets": 3,
     "numoutlets": 1,
     "patching_rect": [
      560.0,
      215.0,
      80.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      ""
     ],
     "text": "clip -24. 24."
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "p-chg",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      560.0,
      250.0,
      80.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "",
      "int",
      "int"
     ],
     "text": "change -100."
    }
   },
   {
    "box": {
     "fontname": "Lato",
     "fontsize": 13.0,
     "id": "obj-45",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      560.0,
      285.0,
      129.0,
      22.0
     ],
     "text": "expr pow(2.\\, $f1/12.)"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "id": "why-pitch",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1200.0,
      280.0,
      380.0,
      74.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "Pitch is the one setting that stays a number: the ratio goes into the pfft~, and pfft~ takes messages only. snapshot~ reads the held value every 20 ms (faster starves Mira); change sends only new values. expr: semitones -> ratio, 2^(st/12) (12 = 2, -12 = 0.5; 0.5 st = a quarter tone).",
     "linecount": 5
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      40.0,
      400.0,
      30.0,
      22.0
     ],
     "text": "*~"
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      110.0,
      400.0,
      30.0,
      22.0
     ],
     "text": "*~"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "pre",
     "numinlets": 4,
     "numoutlets": 2,
     "patching_rect": [
      40.0,
      580.0,
      1050.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title Prefilter",
     "varname": "Prefilter",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100.0,
       100.0,
       1046.0,
       597.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "assistshowspatchername": 0,
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "id": "in1",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          20.0,
          131.0,
          22.0
         ],
         "text": "in 1 @comment left in",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in2",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          213.66666666666666,
          20.0,
          138.0,
          22.0
         ],
         "text": "in 2 @comment right in",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in3",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          386.0,
          20.0,
          200.0,
          35.0
         ],
         "text": "in 3 @comment lowpass Hz @default 20000",
         "fontname": "Arial",
         "fontsize": 12.0,
         "linecount": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in4",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          601.0,
          20.0,
          236.0,
          22.0
         ],
         "text": "in 4 @comment highpass Hz @default 20",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "id": "code",
         "numinlets": 4,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          95.0,
          600.0,
          400.0
         ],
         "code": "// br.pitchshift 2.0 Prefilter -- lowpass then highpass, 12 dB/oct each, Q 0.7071, BEFORE the pitch shift\n// Lifted from br.filter.lowpass 1.1 + br.filter.highpass 1.1, RBJ cookbook biquads, trimmed to what is used here:\n//   fixed Q, no autogain, 20 ms glides as the 1.4 line objects had, coefficients only on change, fast path when the\n//   cutoffs are still, each channel skipped on its own when its input and filter memory are below -140 dBFS.\n//   Bypassed = the input is faded to 0 before this, so a bypassed pitchshift filters nothing.\n// The cutoffs may be signals, an LFO for example: that is the worst case, coefficients every sample while they move.\n// The highpass input IS the lowpass output, so its x1/x2 are the lowpass y1/y2, no extra memory.\n// Every stored value is read first and written last, never read after a write.\n// in1 left, in2 right, in3 lowpass Hz, in4 highpass Hz\n// out1 left, out2 right\n\n// filter state, left: x = input, y = lowpass out, z = highpass out\nHistory xl1(0);\nHistory xl2(0);\nHistory yl1(0);\nHistory yl2(0);\nHistory zl1(0);\nHistory zl2(0);\n// filter state, right\nHistory xr1(0);\nHistory xr2(0);\nHistory yr1(0);\nHistory yr2(0);\nHistory zr1(0);\nHistory zr2(0);\n// 20 ms smoothed cutoffs\nHistory lp_s(20000);\nHistory hp_s(20);\n// cached math and the values it was computed for\nHistory sr_last(0);\nHistory c20_c(0);\nHistory lp_last(-1);\nHistory hp_last(-1);\nHistory a0_c(1);\nHistory a1_c(0);\nHistory a2_c(0);\nHistory b1_c(0);\nHistory b2_c(0);\nHistory c0_c(1);\nHistory c1_c(0);\nHistory c2_c(0);\nHistory d1_c(0);\nHistory d2_c(0);\n// fast path: raw cutoff inputs last seen, and whether both smoothers had reached their targets\nHistory settled_s(0);\nHistory r3(-1);\nHistory r4(-1);\n\n// --- constants: once, and again if the samplerate changes ---\nsr = samplerate;\nsr_new = sr != sr_last;\nc20 = c20_c;\nif (sr_new) {\n    c20 = exp(-1 / mstosamps(20));\n}\n\n// --- fast path test: identical cutoff inputs and nothing still gliding ---\nsame = in3 == r3 && in4 == r4;\nstill = same && settled_s > 0.5 && !sr_new;\n\n// defaults = stored state, which is exactly what the fast path keeps\nt_lp = 0;\nt_hp = 0;\nlp = lp_s;\nhp = hp_s;\nsettled = settled_s;\na0 = a0_c;\na1 = a1_c;\na2 = a2_c;\nb1 = b1_c;\nb2 = b2_c;\nc0 = c0_c;\nc1 = c1_c;\nc2 = c2_c;\nd1 = d1_c;\nd2 = d2_c;\nomega = 0;\nsn = 0;\ncs = 0;\nalpha = 0;\nn1 = 0;\n\nif (!still) {\n    // the 1.4 dial ranges; also below Nyquist at any samplerate (cf above Nyquist can divide by zero)\n    t_lp = min(clamp(in3, 500, 20000), sr * 0.49);\n    t_hp = min(clamp(in4, 20, 1000), sr * 0.49);\n\n    // 20 ms smoothing that snaps exactly onto the target once within a hair\n    lp = mix(t_lp, lp_s, c20);\n    lp = abs(lp - t_lp) < 0.001 ? t_lp : lp;\n    hp = mix(t_hp, hp_s, c20);\n    hp = abs(hp - t_hp) < 0.001 ? t_hp : hp;\n\n    // lowpass coefficients: only when its cutoff changed\n    if (lp != lp_last || sr_new) {\n        omega = lp * twopi / sr;\n        sn = sin(omega);\n        cs = cos(omega);\n        alpha = sn * 0.5 / 0.7071;\n        n1 = 1 / (1 + alpha);\n        a2 = ((1 - cs) * 0.5) * n1;\n        a0 = a2;\n        a1 = (1 - cs) * n1;\n        b1 = (-2 * cs) * n1;\n        b2 = (1 - alpha) * n1;\n    }\n    // highpass coefficients: only when its cutoff changed\n    if (hp != hp_last || sr_new) {\n        omega = hp * twopi / sr;\n        sn = sin(omega);\n        cs = cos(omega);\n        alpha = sn * 0.5 / 0.7071;\n        n1 = 1 / (1 + alpha);\n        c2 = ((1 + cs) * 0.5) * n1;\n        c0 = c2;\n        c1 = -(1 + cs) * n1;\n        d1 = (-2 * cs) * n1;\n        d2 = (1 - alpha) * n1;\n    }\n\n    // both smoothers on target: the fast path may be used next sample\n    settled = lp == t_lp && hp == t_hp;\n}\n\n// --- silence skip, per channel: input and all filter memory below -140 dBFS ---\nidle_l = still && abs(in1) < 0.0000001 && max(max(max(abs(xl1), abs(xl2)), max(abs(yl1), abs(yl2))), max(abs(zl1), abs(zl2))) < 0.0000001;\nidle_r = still && abs(in2) < 0.0000001 && max(max(max(abs(xr1), abs(xr2)), max(abs(yr1), abs(yr2))), max(abs(zr1), abs(zr2))) < 0.0000001;\n\n// --- lowpass -> highpass: same coefficients for L and R, own memory, each skipped only when idle\nxl0 = 0;\nyl0 = 0;\nzl0 = 0;\nif (!idle_l) {\n    xl0 = in1;\n    yl0 = a0 * xl0 + a1 * xl1 + a2 * xl2 - b1 * yl1 - b2 * yl2;\n    zl0 = c0 * yl0 + c1 * yl1 + c2 * yl2 - d1 * zl1 - d2 * zl2;\n}\nxr0 = 0;\nyr0 = 0;\nzr0 = 0;\nif (!idle_r) {\n    xr0 = in2;\n    yr0 = a0 * xr0 + a1 * xr1 + a2 * xr2 - b1 * yr1 - b2 * yr2;\n    zr0 = c0 * yr0 + c1 * yr1 + c2 * yr2 - d1 * zr1 - d2 * zr2;\n}\nout1 = zl0;\nout2 = zr0;\n\n// --- write all state last ---\n// idle: x0/y0/z0 are 0 and the rest is below -140 dB -- clear it so the filters restart from rest\nnxl2 = idle_l ? 0 : xl1;\nnyl2 = idle_l ? 0 : yl1;\nnzl2 = idle_l ? 0 : zl1;\nnxr2 = idle_r ? 0 : xr1;\nnyr2 = idle_r ? 0 : yr1;\nnzr2 = idle_r ? 0 : zr1;\nxl2 = nxl2;\nxl1 = xl0;\nyl2 = nyl2;\nyl1 = yl0;\nzl2 = nzl2;\nzl1 = zl0;\nxr2 = nxr2;\nxr1 = xr0;\nyr2 = nyr2;\nyr1 = yr0;\nzr2 = nzr2;\nzr1 = zr0;\nlp_s = lp;\nhp_s = hp;\nsr_last = sr;\nc20_c = c20;\nlp_last = lp;\nhp_last = hp;\na0_c = a0;\na1_c = a1;\na2_c = a2;\nb1_c = b1;\nb2_c = b2;\nc0_c = c0;\nc1_c = c1;\nc2_c = c2;\nd1_c = d1;\nd2_c = d2;\nsettled_s = settled;\nr3 = in3;\nr4 = in4;\n",
         "parameter_enable": 0,
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "out1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          525.0,
          165.0,
          22.0
         ],
         "text": "out 1 @comment left filtered",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "out2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          601.0,
          525.0,
          172.0,
          22.0
         ],
         "text": "out 2 @comment right filtered",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "in1",
          0
         ],
         "destination": [
          "code",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in2",
          0
         ],
         "destination": [
          "code",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in3",
          0
         ],
         "destination": [
          "code",
          2
         ],
         "midpoints": [
          395.5,
          70.0,
          416.8333333333333,
          70.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in4",
          0
         ],
         "destination": [
          "code",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "code",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "code",
          1
         ],
         "destination": [
          "out2",
          0
         ]
        }
       }
      ],
      "dependency_cache": [],
      "autosave": 0
     }
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "numinlets": 4,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 1,
       "revision": 4,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       84.0,
       129.0,
       640.0,
       480.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "",
         "id": "obj-7",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          188.0,
          200.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "",
         "id": "obj-6",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          50.0,
          200.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "Transposition Ratio (Float), 0.25 - 2.0.",
         "id": "obj-5",
         "index": 3,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          288.0,
          20.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "Right Signal In",
         "id": "obj-4",
         "index": 2,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          188.0,
          16.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "Left Signal In",
         "id": "obj-3",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          50.0,
          16.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-2",
         "linecount": 3,
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          188.0,
          100.0,
          112.0,
          22.0
         ],
         "text": "pfft~ br.pitchshift.pfft.2.0 2048 4"
        }
       },
       {
        "box": {
         "id": "obj-1",
         "linecount": 3,
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          50.0,
          100.0,
          112.0,
          22.0
         ],
         "text": "pfft~ br.pitchshift.pfft.2.0 2048 4"
        }
       },
       {
        "box": {
         "comment": "mute 0/1 for both FFTs",
         "id": "obj-500",
         "index": 4,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          368.0,
          16.0,
          30.0,
          30.0
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-6",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          0
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          1
         ],
         "order": 1,
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          1
         ],
         "order": 0,
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-1",
          0
         ],
         "order": 1,
         "source": [
          "obj-500",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "order": 0,
         "source": [
          "obj-500",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      40.0,
      630.0,
      330.0,
      22.0
     ],
     "text": "p Pitchshifter"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "mix",
     "numinlets": 8,
     "numoutlets": 2,
     "patching_rect": [
      40.0,
      690.0,
      1050.0,
      22.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ @title Mix",
     "varname": "Mix",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100.0,
       100.0,
       1169.0,
       691.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "assistshowspatchername": 0,
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "id": "in1",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          20.0,
          131.0,
          22.0
         ],
         "text": "in 1 @comment left in",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in2",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          166.0,
          20.0,
          138.0,
          22.0
         ],
         "text": "in 2 @comment right in",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in3",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          319.0,
          20.0,
          138.0,
          22.0
         ],
         "text": "in 3 @comment left fed",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in4",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          472.0,
          20.0,
          145.0,
          22.0
         ],
         "text": "in 4 @comment right fed",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in5",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          632.0,
          20.0,
          157.0,
          22.0
         ],
         "text": "in 5 @comment left shifted",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in6",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          804.0,
          20.0,
          164.0,
          22.0
         ],
         "text": "in 6 @comment right shifted",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in7",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          983.0,
          20.0,
          136.0,
          22.0
         ],
         "text": "in 7 @comment on 0-1",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "in8",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          601.0,
          142.0,
          226.0,
          22.0
         ],
         "text": "in 8 @comment drywet % @default 100",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "id": "code",
         "numinlets": 8,
         "numoutlets": 2,
         "outlettype": [
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          189.0,
          600.0,
          400.0
         ],
         "code": "// br.pitchshift 2.0 Mix -- Dry/Wet and the On/Off crossfade in one place\n// Replaces the 1.4 p Dry_Wet, the == 0 bypass line~ and the two output *~ (same sound):\n//   out = input * [1 - on] + on * [fed * [1 - drywet] + shifted * drywet]\n// on = the 25 ms ramp that the On/Off chain starts only once the shifted sound has left the pfft~, 1536 samples later,\n// so bypass = 1 - on exactly, as in 1.4 where both line~ ramps were the same 25 ms.\n// Dry/Wet may be a signal; it glides 25 ms inside. Fast path: when Dry/Wet is still and settled the glide math is skipped.\n// in1 left in, in2 right in: raw, for bypass\n// in3 left fed, in4 right fed: input after the On fade = the dry part of Dry/Wet\n// in5 left shifted, in6 right shifted: from the pfft~s\n// in7 on 0..1, in8 Dry/Wet 0 - 100 %\n// out1 left, out2 right\n\nHistory dw_s(1);\nHistory sr_last(0);\nHistory c25_c(0);\nHistory settled_s(0);\nHistory r8(-1);\n\nsr = samplerate;\nsr_new = sr != sr_last;\nc25 = c25_c;\nif (sr_new) {\n    c25 = exp(-1 / mstosamps(25));\n}\n\nstill = in8 == r8 && settled_s > 0.5 && !sr_new;\ndw = dw_s;\nsettled = settled_s;\nt_dw = 0;\nif (!still) {\n    t_dw = clamp(in8, 0, 100) * 0.01;\n    dw = mix(t_dw, dw_s, c25);\n    dw = abs(dw - t_dw) < 0.000001 ? t_dw : dw;\n    settled = dw == t_dw;\n}\n\non = clamp(in7, 0, 1);\nout1 = in1 * (1 - on) + on * (in3 * (1 - dw) + in5 * dw);\nout2 = in2 * (1 - on) + on * (in4 * (1 - dw) + in6 * dw);\n\ndw_s = dw;\nsr_last = sr;\nc25_c = c25;\nsettled_s = settled;\nr8 = in8;\n",
         "parameter_enable": 0,
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "out1",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          20.0,
          619.0,
          145.0,
          22.0
         ],
         "text": "out 1 @comment left out",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "out2",
         "numinlets": 1,
         "numoutlets": 0,
         "outlettype": [],
         "patching_rect": [
          601.0,
          619.0,
          153.0,
          22.0
         ],
         "text": "out 2 @comment right out",
         "fontname": "Arial",
         "fontsize": 12.0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "in1",
          0
         ],
         "destination": [
          "code",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in2",
          0
         ],
         "destination": [
          "code",
          1
         ],
         "midpoints": [
          175.5,
          57.0,
          112.5,
          57.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in3",
          0
         ],
         "destination": [
          "code",
          2
         ],
         "midpoints": [
          328.5,
          69.0,
          195.5,
          69.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in4",
          0
         ],
         "destination": [
          "code",
          3
         ],
         "midpoints": [
          481.5,
          81.0,
          278.5,
          81.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in5",
          0
         ],
         "destination": [
          "code",
          4
         ],
         "midpoints": [
          641.5,
          93.0,
          361.5,
          93.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in6",
          0
         ],
         "destination": [
          "code",
          5
         ],
         "midpoints": [
          813.5,
          105.0,
          444.5,
          105.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in7",
          0
         ],
         "destination": [
          "code",
          6
         ],
         "midpoints": [
          992.5,
          117.0,
          527.5,
          117.0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "in8",
          0
         ],
         "destination": [
          "code",
          7
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "code",
          0
         ],
         "destination": [
          "out1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "code",
          1
         ],
         "destination": [
          "out2",
          0
         ]
        }
       }
      ],
      "dependency_cache": [],
      "autosave": 0
     }
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "id": "out-L",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      40.0,
      780.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "comment": "Left Signal Out"
    }
   },
   {
    "box": {
     "maxclass": "outlet",
     "id": "out-R",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1060.0,
      780.0,
      30.0,
      30.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "comment": "Right Signal Out"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "id": "why-audio",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1200.0,
      500.0,
      430.0,
      87.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "Feed fade (*~): the input into the shifter fades 25 ms the moment On/Off changes. Prefilter: the 1.4 Lowpass and Highpass, now in gen~ so they take signals; coefficients only while a cutoff moves, and no work at all while bypassed (silent input). Mix: Dry/Wet + the On/Off crossfade. The shifted sound is 1536 samples late (window 2048 - hop 512).",
     "linecount": 6
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "in-on",
      0
     ],
     "destination": [
      "hold-on",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lm-on",
      0
     ],
     "destination": [
      "hold-on",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "in-pitch",
      0
     ],
     "destination": [
      "hold-pitch",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lm-pitch",
      0
     ],
     "destination": [
      "hold-pitch",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "in-dw",
      0
     ],
     "destination": [
      "hold-dw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lm-dw",
      0
     ],
     "destination": [
      "hold-dw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "in-lp",
      0
     ],
     "destination": [
      "hold-lp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lm-lp",
      0
     ],
     "destination": [
      "hold-lp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "in-hp",
      0
     ],
     "destination": [
      "hold-hp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lm-hp",
      0
     ],
     "destination": [
      "hold-hp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hold-on",
      0
     ],
     "destination": [
      "on-thr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "on-thr",
      0
     ],
     "destination": [
      "on-edge",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "on-edge",
      0
     ],
     "destination": [
      "on-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "on-edge",
      1
     ],
     "destination": [
      "on-0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "on-1",
      0
     ],
     "destination": [
      "on-t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "on-0",
      0
     ],
     "destination": [
      "on-t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "on-lm",
      0
     ],
     "destination": [
      "on-t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "on-t",
      1
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "on-t",
      0
     ],
     "destination": [
      "obj-501",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-501",
      1
     ],
     "destination": [
      "obj-502",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-502",
      2
     ],
     "destination": [
      "obj-504",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-502",
      1
     ],
     "destination": [
      "obj-506",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-502",
      0
     ],
     "destination": [
      "ps14-ondel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-504",
      0
     ],
     "destination": [
      "obj-503",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-503",
      0
     ],
     "destination": [
      "obj-505",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-501",
      0
     ],
     "destination": [
      "ps14-off",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-off",
      2
     ],
     "destination": [
      "ps14-stop",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-stop",
      0
     ],
     "destination": [
      "ps14-ondel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-off",
      1
     ],
     "destination": [
      "ps14-zero",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-off",
      0
     ],
     "destination": [
      "obj-503",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-lb",
      0
     ],
     "destination": [
      "ps14-dsp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-dsp",
      1
     ],
     "destination": [
      "ps14-lat",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-lat",
      0
     ],
     "destination": [
      "ps14-ondel",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-ondel",
      0
     ],
     "destination": [
      "ps14-one",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-one",
      0
     ],
     "destination": [
      "ps14-ramp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-zero",
      0
     ],
     "destination": [
      "ps14-ramp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-ramp",
      0
     ],
     "destination": [
      "ps14-line",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hold-pitch",
      0
     ],
     "destination": [
      "p-snap",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-snap",
      0
     ],
     "destination": [
      "p-clip",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-clip",
      0
     ],
     "destination": [
      "p-chg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-chg",
      0
     ],
     "destination": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-3",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "in-L",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "in-R",
      0
     ],
     "destination": [
      "obj-4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      0
     ],
     "destination": [
      "obj-2",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      0
     ],
     "destination": [
      "obj-4",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "pre",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      0
     ],
     "destination": [
      "pre",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hold-lp",
      0
     ],
     "destination": [
      "pre",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hold-hp",
      0
     ],
     "destination": [
      "pre",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pre",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pre",
      1
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-505",
      0
     ],
     "destination": [
      "obj-3",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-506",
      0
     ],
     "destination": [
      "obj-3",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "in-L",
      0
     ],
     "destination": [
      "mix",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "in-R",
      0
     ],
     "destination": [
      "mix",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "mix",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      0
     ],
     "destination": [
      "mix",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "mix",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      1
     ],
     "destination": [
      "mix",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps14-line",
      0
     ],
     "destination": [
      "mix",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hold-dw",
      0
     ],
     "destination": [
      "mix",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mix",
      0
     ],
     "destination": [
      "out-L",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mix",
      1
     ],
     "destination": [
      "out-R",
      0
     ]
    }
   }
  ],
  "rect": [
   80.0,
   80.0,
   1650.0,
   900.0
  ]
 }
}
