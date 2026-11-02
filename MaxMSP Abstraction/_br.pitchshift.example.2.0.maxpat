{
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
   85.0,
   104.0,
   1149.0,
   756.0
  ],
  "description": "_br.pitchshift.example.2.0 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/",
  "showontab": 1,
  "boxes": [
   {
    "box": {
     "id": "obj-signature",
     "linecount": 3,
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      831.0,
      5.0,
      448.0,
      47.0
     ],
     "text": "_br.pitchshift.example.2.0 -- Created by Brian Riordan, guaguanco127@gmail.com\nhttps://github.com/guaguanco127/"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-1",
     "linecount": 2,
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      15.0,
      5.0,
      790.0,
      33.0
     ],
     "text": "br.pitchshift 2.0: FFT pitch shifter (gizmo~), -24 to +24 semitones, with a lowpass and highpass before the shift. Starts bypassed. Tabs: plain object (the core alone) and signal control (LFOs into the inlets)."
    }
   },
   {
    "box": {
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "id": "obj-57",
     "lockeddragscroll": 0,
     "lockedsize": 0,
     "maxclass": "bpatcher",
     "name": "br.pitchshift.ui.2.0.maxpat",
     "numinlets": 7,
     "numoutlets": 3,
     "offset": [
      0.0,
      0.0
     ],
     "outlettype": [
      "signal",
      "signal",
      ""
     ],
     "patching_rect": [
      52.0,
      344.0,
      112.0,
      146.0
     ],
     "viewvisibility": 1
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-58",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      52.0,
      539.0,
      160.0,
      20.0
     ],
     "text": "2. Output (starts muted)"
    }
   },
   {
    "box": {
     "id": "obj-59",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      52.0,
      564.0,
      48.0,
      136.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_initial": [
        -70
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "example-gain",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_modmode": 3,
       "parameter_shortname": "gain",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "example-gain"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-60",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      112.0,
      564.0,
      92.0,
      22.0
     ],
     "text": "loadmess -70"
    }
   },
   {
    "box": {
     "id": "obj-61",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      15.0,
      610.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-62",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      79.0,
      710.0,
      90.0,
      20.0
     ],
     "text": "audio on/off"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-63",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      52.0,
      739.0,
      40.0,
      22.0
     ],
     "text": "dac~"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-69",
     "linecount": 2,
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      201.0,
      364.0,
      706.0,
      33.0
     ],
     "text": "Keep these files together, next to your patch: br.pitchshift.ui.2.0.maxpat (the panel), br.pitchshift.2.0.maxpat (the core) and br.pitchshift.pfft.2.0.maxpat (the FFT shifter)."
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-state",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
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
       0.0,
       26.0,
       1149.0,
       730.0
      ],
      "showontab": 1,
      "boxes": [
       {
        "box": {
         "comment": "State outlet of br.pitchshift",
         "id": "obj-1",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          30.0,
          95.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-2",
         "linecount": 4,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          30.0,
          15.0,
          434.0,
          60.0
         ],
         "text": "br.pitchshift sends its state out of its LAST outlet as named messages (<name> <value>) the moment a setting changes, from the panel or from an inlet. Route them by name to mirror the panel elsewhere (another UI, Mira, a preset system)."
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-3",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          70.0,
          100.0,
          200.0,
          20.0
         ],
         "text": "from the main tab"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 6,
         "numoutlets": 6,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          30.0,
          135.0,
          400.0,
          22.0
         ],
         "text": "route on pitch drywet lowpass highpass"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "n-on",
         "maxclass": "number",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          30.0,
          200.0,
          60.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "l-on",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          30.0,
          225.0,
          125.0,
          20.0
         ],
         "text": "on (0 bypass, 1 on)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "format": 6,
         "id": "n-pitch",
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          160.0,
          200.0,
          60.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "l-pitch",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          160.0,
          225.0,
          125.0,
          20.0
         ],
         "text": "pitch (st)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "format": 6,
         "id": "n-drywet",
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          290.0,
          200.0,
          60.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "l-drywet",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          290.0,
          225.0,
          125.0,
          20.0
         ],
         "text": "drywet (%)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "format": 6,
         "id": "n-lowpass",
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          420.0,
          200.0,
          60.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "l-lowpass",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          420.0,
          225.0,
          125.0,
          20.0
         ],
         "text": "lowpass (Hz)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "format": 6,
         "id": "n-highpass",
         "maxclass": "flonum",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          550.0,
          200.0,
          60.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "l-highpass",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          550.0,
          225.0,
          125.0,
          20.0
         ],
         "text": "highpass (Hz)"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-4",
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
          "n-drywet",
          0
         ],
         "source": [
          "obj-4",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "n-highpass",
          0
         ],
         "source": [
          "obj-4",
          4
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "n-lowpass",
          0
         ],
         "source": [
          "obj-4",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "n-on",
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
          "n-pitch",
          0
         ],
         "source": [
          "obj-4",
          1
         ]
        }
       }
      ]
     },
     "patching_rect": [
      295.0,
      547.0,
      128.0,
      22.0
     ],
     "text": "p \"State outlet\""
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-statec",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      430.0,
      547.0,
      330.0,
      20.0
     ],
     "text": "State outlet (3rd outlet) -> see the State outlet tab"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-head",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      450.0,
      60.0,
      300.0,
      20.0
     ],
     "text": "3. Messages into the inlets"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-l0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      450.0,
      85.0,
      170.0,
      20.0
     ],
     "text": "On/Off (inlet 3)"
    }
   },
   {
    "box": {
     "id": "m-t0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      625.0,
      85.0,
      22.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-l1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      450.0,
      115.0,
      170.0,
      20.0
     ],
     "text": "Pitch, semitones (inlet 4)"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m1-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      625.0,
      115.0,
      48.0,
      22.0
     ],
     "text": "-12"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m1-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680.0,
      115.0,
      48.0,
      22.0
     ],
     "text": "-5"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m1-2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      735.0,
      115.0,
      48.0,
      22.0
     ],
     "text": "0"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m1-3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      790.0,
      115.0,
      48.0,
      22.0
     ],
     "text": "7"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m1-4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      845.0,
      115.0,
      48.0,
      22.0
     ],
     "text": "12"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-l2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      450.0,
      145.0,
      170.0,
      20.0
     ],
     "text": "Dry/Wet % (inlet 5)"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m2-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      625.0,
      145.0,
      48.0,
      22.0
     ],
     "text": "50"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m2-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680.0,
      145.0,
      48.0,
      22.0
     ],
     "text": "100"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-l3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      450.0,
      175.0,
      170.0,
      20.0
     ],
     "text": "Lowpass Hz (inlet 6)"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m3-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      625.0,
      175.0,
      48.0,
      22.0
     ],
     "text": "2000"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m3-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680.0,
      175.0,
      48.0,
      22.0
     ],
     "text": "8000"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m3-2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      735.0,
      175.0,
      48.0,
      22.0
     ],
     "text": "20000"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-l4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      450.0,
      205.0,
      170.0,
      20.0
     ],
     "text": "Highpass Hz (inlet 7)"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m4-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      625.0,
      205.0,
      48.0,
      22.0
     ],
     "text": "40"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m4-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680.0,
      205.0,
      48.0,
      22.0
     ],
     "text": "200"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "m-m4-2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      735.0,
      205.0,
      48.0,
      22.0
     ],
     "text": "20"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "src-h",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      15.0,
      60.0,
      145.0,
      20.0
     ],
     "text": "1. Source (starts Off)"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-menu",
     "items": [
      "Off",
      ",",
      "drum loop",
      ",",
      "Anton",
      ",",
      "drone (synth)",
      ",",
      "mic (adc~ 1)"
     ],
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      15.0,
      85.0,
      150.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-menuc",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      170.0,
      86.0,
      200.0,
      20.0
     ],
     "text": "source: Off until you pick one"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "obj-source",
     "maxclass": "newobj",
     "numinlets": 1,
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
       100.0,
       100.0,
       900.0,
       480.0
      ],
      "boxes": [
       {
        "box": {
         "comment": "Source (Int) 0 Off, 1 drum loop, 2 Anton, 3 drone (synth), 4 mic (adc~ 1)",
         "id": "s-in",
         "index": 1,
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          15.0,
          15.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-t",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 4,
         "outlettype": [
          "int",
          "int",
          "int",
          "int"
         ],
         "patching_rect": [
          15.0,
          50.0,
          85.0,
          22.0
         ],
         "text": "t i i i i"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-lb",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "patching_rect": [
          400.0,
          15.0,
          60.0,
          22.0
         ],
         "text": "loadbang"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-lbt",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 2,
         "outlettype": [
          "bang",
          "bang"
         ],
         "patching_rect": [
          400.0,
          45.0,
          40.0,
          22.0
         ],
         "text": "t b b"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-note1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          15.0,
          80.0,
          260.0,
          20.0
         ],
         "text": "drumLoop.aif and anton.aif ship with Max"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-m1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          15.0,
          110.0,
          180.0,
          22.0
         ],
         "text": "open drumLoop.aif, loop 1, 1"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-p1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          15.0,
          140.0,
          79.0,
          22.0
         ],
         "text": "sfplay~ 1"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-m2",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          210.0,
          110.0,
          160.0,
          22.0
         ],
         "text": "open anton.aif, loop 1, 1"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-p2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          210.0,
          140.0,
          79.0,
          22.0
         ],
         "text": "sfplay~ 1"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-note2",
         "linecount": 2,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          400.0,
          80.0,
          440.0,
          20.0
         ],
         "text": "drone: a held chord, so the shifted partials are easy to hear"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-saw1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          400.0,
          140.0,
          60.0,
          22.0
         ],
         "text": "saw~ 110"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-saw2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          470.0,
          140.0,
          72.0,
          22.0
         ],
         "text": "saw~ 110.7"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-saw3",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          555.0,
          140.0,
          72.0,
          22.0
         ],
         "text": "saw~ 164.8"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-sum",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          400.0,
          175.0,
          52.0,
          22.0
         ],
         "text": "*~ 0.25"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-sumc",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          460.0,
          175.0,
          400.0,
          20.0
         ],
         "text": "three saws sum into one inlet; 0.25 keeps the chord near 0.75 peak"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-adc",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700.0,
          140.0,
          50.0,
          22.0
         ],
         "text": "adc~ 1"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-eq1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          15.0,
          230.0,
          40.0,
          22.0
         ],
         "text": "== 1"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-f1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          15.0,
          260.0,
          45.0,
          22.0
         ],
         "text": "$1 20"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-l1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          15.0,
          290.0,
          40.0,
          22.0
         ],
         "text": "line~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-g1",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          15.0,
          330.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-eq2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          210.0,
          230.0,
          40.0,
          22.0
         ],
         "text": "== 2"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-f2",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          210.0,
          260.0,
          45.0,
          22.0
         ],
         "text": "$1 20"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-l2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          210.0,
          290.0,
          40.0,
          22.0
         ],
         "text": "line~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-g2",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          210.0,
          330.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-eq3",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          400.0,
          230.0,
          40.0,
          22.0
         ],
         "text": "== 3"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-f3",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          400.0,
          260.0,
          45.0,
          22.0
         ],
         "text": "$1 20"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-l3",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          400.0,
          290.0,
          40.0,
          22.0
         ],
         "text": "line~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-g3",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          400.0,
          330.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-eq4",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "patching_rect": [
          700.0,
          230.0,
          40.0,
          22.0
         ],
         "text": "== 4"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-f4",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          700.0,
          260.0,
          45.0,
          22.0
         ],
         "text": "$1 20"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-l4",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 2,
         "outlettype": [
          "signal",
          "bang"
         ],
         "patching_rect": [
          700.0,
          290.0,
          40.0,
          22.0
         ],
         "text": "line~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-g4",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          700.0,
          330.0,
          40.0,
          22.0
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-outL",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          15.0,
          380.0,
          50.0,
          22.0
         ],
         "text": "*~ 0.7"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-outR",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          210.0,
          380.0,
          50.0,
          22.0
         ],
         "text": "*~ 0.7"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "s-note3",
         "linecount": 2,
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          300.0,
          380.0,
          560.0,
          33.0
         ],
         "text": "each source has its own 20 ms fade: switching never clicks (selector~ would). 0 = Off: every fade closes. All four are mono, sent to both sides"
        }
       },
       {
        "box": {
         "comment": "Left Source (Signal)",
         "id": "s-o1",
         "index": 1,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          15.0,
          430.0,
          30.0,
          30.0
         ]
        }
       },
       {
        "box": {
         "comment": "Right Source (Signal)",
         "id": "s-o2",
         "index": 2,
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          210.0,
          430.0,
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
          "s-g4",
          0
         ],
         "source": [
          "s-adc",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-f1",
          0
         ],
         "source": [
          "s-eq1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-f2",
          0
         ],
         "source": [
          "s-eq2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-f3",
          0
         ],
         "source": [
          "s-eq3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-f4",
          0
         ],
         "source": [
          "s-eq4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-l1",
          0
         ],
         "source": [
          "s-f1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-l2",
          0
         ],
         "source": [
          "s-f2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-l3",
          0
         ],
         "source": [
          "s-f3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-l4",
          0
         ],
         "source": [
          "s-f4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-outL",
          0
         ],
         "order": 1,
         "source": [
          "s-g1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-outR",
          0
         ],
         "order": 0,
         "source": [
          "s-g1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-outL",
          0
         ],
         "order": 1,
         "source": [
          "s-g2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-outR",
          0
         ],
         "order": 0,
         "source": [
          "s-g2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-outL",
          0
         ],
         "order": 1,
         "source": [
          "s-g3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-outR",
          0
         ],
         "order": 0,
         "source": [
          "s-g3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-outL",
          0
         ],
         "order": 1,
         "source": [
          "s-g4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-outR",
          0
         ],
         "order": 0,
         "source": [
          "s-g4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-t",
          0
         ],
         "source": [
          "s-in",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-g1",
          1
         ],
         "source": [
          "s-l1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-g2",
          1
         ],
         "source": [
          "s-l2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-g3",
          1
         ],
         "source": [
          "s-l3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-g4",
          1
         ],
         "source": [
          "s-l4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-lbt",
          0
         ],
         "source": [
          "s-lb",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-m1",
          0
         ],
         "source": [
          "s-lbt",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-m2",
          0
         ],
         "source": [
          "s-lbt",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-p1",
          0
         ],
         "source": [
          "s-m1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-p2",
          0
         ],
         "source": [
          "s-m2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-o1",
          0
         ],
         "source": [
          "s-outL",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-o2",
          0
         ],
         "source": [
          "s-outR",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-g1",
          0
         ],
         "source": [
          "s-p1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-g2",
          0
         ],
         "source": [
          "s-p2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-sum",
          0
         ],
         "source": [
          "s-saw1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-sum",
          0
         ],
         "source": [
          "s-saw2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-sum",
          0
         ],
         "source": [
          "s-saw3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-g3",
          0
         ],
         "source": [
          "s-sum",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-eq1",
          0
         ],
         "source": [
          "s-t",
          3
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-eq2",
          0
         ],
         "source": [
          "s-t",
          2
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-eq3",
          0
         ],
         "source": [
          "s-t",
          1
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "s-eq4",
          0
         ],
         "source": [
          "s-t",
          0
         ]
        }
       }
      ]
     },
     "patching_rect": [
      15.0,
      115.0,
      120.0,
      22.0
     ],
     "text": "p source"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "plain",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 0,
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
       100.0,
       100.0,
       1149.0,
       800.0
      ],
      "showontab": 1,
      "boxes": [
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "src-h",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          15.0,
          60.0,
          145.0,
          20.0
         ],
         "text": "1. Source (starts Off)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-menu",
         "items": [
          "Off",
          ",",
          "drum loop",
          ",",
          "Anton",
          ",",
          "drone (synth)",
          ",",
          "mic (adc~ 1)"
         ],
         "maxclass": "umenu",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "int",
          "",
          ""
         ],
         "parameter_enable": 0,
         "patching_rect": [
          15.0,
          85.0,
          150.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-menuc",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          170.0,
          86.0,
          200.0,
          20.0
         ],
         "text": "source: Off until you pick one"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-source",
         "maxclass": "newobj",
         "numinlets": 1,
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
           100.0,
           100.0,
           900.0,
           480.0
          ],
          "boxes": [
           {
            "box": {
             "comment": "Source (Int) 0 Off, 1 drum loop, 2 Anton, 3 drone (synth), 4 mic (adc~ 1)",
             "id": "s-in",
             "index": 1,
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              15.0,
              15.0,
              30.0,
              30.0
             ]
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-t",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 4,
             "outlettype": [
              "int",
              "int",
              "int",
              "int"
             ],
             "patching_rect": [
              15.0,
              50.0,
              85.0,
              22.0
             ],
             "text": "t i i i i"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-lb",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "bang"
             ],
             "patching_rect": [
              400.0,
              15.0,
              60.0,
              22.0
             ],
             "text": "loadbang"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-lbt",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "bang",
              "bang"
             ],
             "patching_rect": [
              400.0,
              45.0,
              40.0,
              22.0
             ],
             "text": "t b b"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-note1",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              15.0,
              80.0,
              260.0,
              20.0
             ],
             "text": "drumLoop.aif and anton.aif ship with Max"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-m1",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              15.0,
              110.0,
              180.0,
              22.0
             ],
             "text": "open drumLoop.aif, loop 1, 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-p1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              15.0,
              140.0,
              79.0,
              22.0
             ],
             "text": "sfplay~ 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-m2",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              210.0,
              110.0,
              160.0,
              22.0
             ],
             "text": "open anton.aif, loop 1, 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-p2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              210.0,
              140.0,
              79.0,
              22.0
             ],
             "text": "sfplay~ 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-note2",
             "linecount": 2,
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              400.0,
              80.0,
              440.0,
              20.0
             ],
             "text": "drone: a held chord, so the shifted partials are easy to hear"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-saw1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              400.0,
              140.0,
              60.0,
              22.0
             ],
             "text": "saw~ 110"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-saw2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              470.0,
              140.0,
              72.0,
              22.0
             ],
             "text": "saw~ 110.7"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-saw3",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              555.0,
              140.0,
              72.0,
              22.0
             ],
             "text": "saw~ 164.8"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-sum",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              400.0,
              175.0,
              52.0,
              22.0
             ],
             "text": "*~ 0.25"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-sumc",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              460.0,
              175.0,
              400.0,
              20.0
             ],
             "text": "three saws sum into one inlet; 0.25 keeps the chord near 0.75 peak"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-adc",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              700.0,
              140.0,
              50.0,
              22.0
             ],
             "text": "adc~ 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-eq1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              15.0,
              230.0,
              40.0,
              22.0
             ],
             "text": "== 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-f1",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              15.0,
              260.0,
              45.0,
              22.0
             ],
             "text": "$1 20"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-l1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              15.0,
              290.0,
              40.0,
              22.0
             ],
             "text": "line~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-g1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              15.0,
              330.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-eq2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              210.0,
              230.0,
              40.0,
              22.0
             ],
             "text": "== 2"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-f2",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              210.0,
              260.0,
              45.0,
              22.0
             ],
             "text": "$1 20"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-l2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              210.0,
              290.0,
              40.0,
              22.0
             ],
             "text": "line~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-g2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              210.0,
              330.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-eq3",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              400.0,
              230.0,
              40.0,
              22.0
             ],
             "text": "== 3"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-f3",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              400.0,
              260.0,
              45.0,
              22.0
             ],
             "text": "$1 20"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-l3",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              400.0,
              290.0,
              40.0,
              22.0
             ],
             "text": "line~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-g3",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              400.0,
              330.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-eq4",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              700.0,
              230.0,
              40.0,
              22.0
             ],
             "text": "== 4"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-f4",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              700.0,
              260.0,
              45.0,
              22.0
             ],
             "text": "$1 20"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-l4",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              700.0,
              290.0,
              40.0,
              22.0
             ],
             "text": "line~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-g4",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              700.0,
              330.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-outL",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              15.0,
              380.0,
              50.0,
              22.0
             ],
             "text": "*~ 0.7"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-outR",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              210.0,
              380.0,
              50.0,
              22.0
             ],
             "text": "*~ 0.7"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-note3",
             "linecount": 2,
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              300.0,
              380.0,
              560.0,
              33.0
             ],
             "text": "each source has its own 20 ms fade: switching never clicks (selector~ would). 0 = Off: every fade closes. All four are mono, sent to both sides"
            }
           },
           {
            "box": {
             "comment": "Left Source (Signal)",
             "id": "s-o1",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              15.0,
              430.0,
              30.0,
              30.0
             ]
            }
           },
           {
            "box": {
             "comment": "Right Source (Signal)",
             "id": "s-o2",
             "index": 2,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              210.0,
              430.0,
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
              "s-g4",
              0
             ],
             "source": [
              "s-adc",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-f1",
              0
             ],
             "source": [
              "s-eq1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-f2",
              0
             ],
             "source": [
              "s-eq2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-f3",
              0
             ],
             "source": [
              "s-eq3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-f4",
              0
             ],
             "source": [
              "s-eq4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-l1",
              0
             ],
             "source": [
              "s-f1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-l2",
              0
             ],
             "source": [
              "s-f2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-l3",
              0
             ],
             "source": [
              "s-f3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-l4",
              0
             ],
             "source": [
              "s-f4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outL",
              0
             ],
             "order": 1,
             "source": [
              "s-g1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outR",
              0
             ],
             "order": 0,
             "source": [
              "s-g1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outL",
              0
             ],
             "order": 1,
             "source": [
              "s-g2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outR",
              0
             ],
             "order": 0,
             "source": [
              "s-g2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outL",
              0
             ],
             "order": 1,
             "source": [
              "s-g3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outR",
              0
             ],
             "order": 0,
             "source": [
              "s-g3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outL",
              0
             ],
             "order": 1,
             "source": [
              "s-g4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outR",
              0
             ],
             "order": 0,
             "source": [
              "s-g4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-t",
              0
             ],
             "source": [
              "s-in",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g1",
              1
             ],
             "source": [
              "s-l1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g2",
              1
             ],
             "source": [
              "s-l2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g3",
              1
             ],
             "source": [
              "s-l3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g4",
              1
             ],
             "source": [
              "s-l4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-lbt",
              0
             ],
             "source": [
              "s-lb",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-m1",
              0
             ],
             "source": [
              "s-lbt",
              1
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-m2",
              0
             ],
             "source": [
              "s-lbt",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-p1",
              0
             ],
             "source": [
              "s-m1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-p2",
              0
             ],
             "source": [
              "s-m2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-o1",
              0
             ],
             "source": [
              "s-outL",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-o2",
              0
             ],
             "source": [
              "s-outR",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g1",
              0
             ],
             "source": [
              "s-p1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g2",
              0
             ],
             "source": [
              "s-p2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-sum",
              0
             ],
             "source": [
              "s-saw1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-sum",
              0
             ],
             "source": [
              "s-saw2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-sum",
              0
             ],
             "source": [
              "s-saw3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g3",
              0
             ],
             "source": [
              "s-sum",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-eq1",
              0
             ],
             "source": [
              "s-t",
              3
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-eq2",
              0
             ],
             "source": [
              "s-t",
              2
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-eq3",
              0
             ],
             "source": [
              "s-t",
              1
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-eq4",
              0
             ],
             "source": [
              "s-t",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          15.0,
          115.0,
          120.0,
          22.0
         ],
         "text": "p source"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "intro",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          15.0,
          5.0,
          790.0,
          47.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "PLAIN OBJECT: [br.pitchshift.2.0] is the core alone -- the same sound, with no panel and no State outlet. Every control inlet takes a number OR a signal (see the signal control tab).",
         "linecount": 3
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "core",
         "numinlets": 7,
         "numoutlets": 2,
         "patching_rect": [
          52.0,
          344.0,
          250.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal",
          "signal"
         ],
         "text": "br.pitchshift.2.0"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "core-c",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          52.0,
          372.0,
          600.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "br.pitchshift.2.0 (the core object). Starts bypassed: click the On/Off toggle."
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-58",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          52.0,
          539.0,
          160.0,
          20.0
         ],
         "text": "2. Output (starts muted)"
        }
       },
       {
        "box": {
         "id": "obj-59",
         "lastchannelcount": 0,
         "maxclass": "live.gain~",
         "numinlets": 2,
         "numoutlets": 5,
         "outlettype": [
          "signal",
          "signal",
          "",
          "float",
          "list"
         ],
         "parameter_enable": 1,
         "patching_rect": [
          52.0,
          564.0,
          48.0,
          136.0
         ],
         "saved_attribute_attributes": {
          "valueof": {
           "parameter_initial": [
            -70
           ],
           "parameter_initial_enable": 1,
           "parameter_longname": "example-gain",
           "parameter_mmax": 6.0,
           "parameter_mmin": -70.0,
           "parameter_modmode": 3,
           "parameter_shortname": "gain",
           "parameter_type": 0,
           "parameter_unitstyle": 4
          }
         },
         "varname": "example-gain"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-60",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          112.0,
          564.0,
          92.0,
          22.0
         ],
         "text": "loadmess -70"
        }
       },
       {
        "box": {
         "id": "obj-61",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          15.0,
          610.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-62",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          79.0,
          710.0,
          90.0,
          20.0
         ],
         "text": "audio on/off"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-63",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 0,
         "patching_rect": [
          52.0,
          739.0,
          40.0,
          22.0
         ],
         "text": "dac~"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-head",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          450.0,
          60.0,
          300.0,
          20.0
         ],
         "text": "3. Messages into the inlets"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-l0",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          450.0,
          85.0,
          170.0,
          20.0
         ],
         "text": "On/Off (inlet 3)"
        }
       },
       {
        "box": {
         "id": "m-t0",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          625.0,
          85.0,
          22.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-l1",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          450.0,
          115.0,
          170.0,
          20.0
         ],
         "text": "Pitch, semitones (inlet 4)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m1-0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          625.0,
          115.0,
          48.0,
          22.0
         ],
         "text": "-12"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m1-1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          680.0,
          115.0,
          48.0,
          22.0
         ],
         "text": "-5"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m1-2",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          735.0,
          115.0,
          48.0,
          22.0
         ],
         "text": "0"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m1-3",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          790.0,
          115.0,
          48.0,
          22.0
         ],
         "text": "7"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m1-4",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          845.0,
          115.0,
          48.0,
          22.0
         ],
         "text": "12"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-l2",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          450.0,
          145.0,
          170.0,
          20.0
         ],
         "text": "Dry/Wet % (inlet 5)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m2-0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          625.0,
          145.0,
          48.0,
          22.0
         ],
         "text": "50"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m2-1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          680.0,
          145.0,
          48.0,
          22.0
         ],
         "text": "100"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-l3",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          450.0,
          175.0,
          170.0,
          20.0
         ],
         "text": "Lowpass Hz (inlet 6)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m3-0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          625.0,
          175.0,
          48.0,
          22.0
         ],
         "text": "2000"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m3-1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          680.0,
          175.0,
          48.0,
          22.0
         ],
         "text": "8000"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m3-2",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          735.0,
          175.0,
          48.0,
          22.0
         ],
         "text": "20000"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-l4",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          450.0,
          205.0,
          170.0,
          20.0
         ],
         "text": "Highpass Hz (inlet 7)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m4-0",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          625.0,
          205.0,
          48.0,
          22.0
         ],
         "text": "40"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m4-1",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          680.0,
          205.0,
          48.0,
          22.0
         ],
         "text": "200"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "m-m4-2",
         "maxclass": "message",
         "numinlets": 2,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          735.0,
          205.0,
          48.0,
          22.0
         ],
         "text": "20"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-menu",
          0
         ],
         "destination": [
          "obj-source",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-source",
          0
         ],
         "destination": [
          "core",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-source",
          1
         ],
         "destination": [
          "core",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "core",
          0
         ],
         "destination": [
          "obj-59",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "core",
          1
         ],
         "destination": [
          "obj-59",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-59",
          0
         ],
         "destination": [
          "obj-63",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-59",
          1
         ],
         "destination": [
          "obj-63",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-60",
          0
         ],
         "destination": [
          "obj-59",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-61",
          0
         ],
         "destination": [
          "obj-63",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m1-0",
          0
         ],
         "destination": [
          "core",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m1-1",
          0
         ],
         "destination": [
          "core",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m1-2",
          0
         ],
         "destination": [
          "core",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m1-3",
          0
         ],
         "destination": [
          "core",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m1-4",
          0
         ],
         "destination": [
          "core",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m2-0",
          0
         ],
         "destination": [
          "core",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m2-1",
          0
         ],
         "destination": [
          "core",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m3-0",
          0
         ],
         "destination": [
          "core",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m3-1",
          0
         ],
         "destination": [
          "core",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m3-2",
          0
         ],
         "destination": [
          "core",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m4-0",
          0
         ],
         "destination": [
          "core",
          6
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m4-1",
          0
         ],
         "destination": [
          "core",
          6
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-m4-2",
          0
         ],
         "destination": [
          "core",
          6
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "m-t0",
          0
         ],
         "destination": [
          "core",
          2
         ]
        }
       }
      ]
     },
     "patching_rect": [
      295.0,
      600.0,
      120.0,
      22.0
     ],
     "text": "p \"plain object\"",
     "outlettype": []
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "id": "plain-c",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      430.0,
      600.0,
      330.0,
      20.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "the core alone (no panel) -> see the plain object tab"
    }
   },
   {
    "box": {
     "fontname": "Arial",
     "fontsize": 12.0,
     "id": "sigtab",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 0,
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
       100.0,
       100.0,
       1149.0,
       800.0
      ],
      "showontab": 1,
      "boxes": [
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "src-h",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          15.0,
          60.0,
          145.0,
          20.0
         ],
         "text": "1. Source (starts Off)"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-menu",
         "items": [
          "Off",
          ",",
          "drum loop",
          ",",
          "Anton",
          ",",
          "drone (synth)",
          ",",
          "mic (adc~ 1)"
         ],
         "maxclass": "umenu",
         "numinlets": 1,
         "numoutlets": 3,
         "outlettype": [
          "int",
          "",
          ""
         ],
         "parameter_enable": 0,
         "patching_rect": [
          15.0,
          85.0,
          150.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-menuc",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          170.0,
          86.0,
          200.0,
          20.0
         ],
         "text": "source: Off until you pick one"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-source",
         "maxclass": "newobj",
         "numinlets": 1,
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
           100.0,
           100.0,
           900.0,
           480.0
          ],
          "boxes": [
           {
            "box": {
             "comment": "Source (Int) 0 Off, 1 drum loop, 2 Anton, 3 drone (synth), 4 mic (adc~ 1)",
             "id": "s-in",
             "index": 1,
             "maxclass": "inlet",
             "numinlets": 0,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              15.0,
              15.0,
              30.0,
              30.0
             ]
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-t",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 4,
             "outlettype": [
              "int",
              "int",
              "int",
              "int"
             ],
             "patching_rect": [
              15.0,
              50.0,
              85.0,
              22.0
             ],
             "text": "t i i i i"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-lb",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "bang"
             ],
             "patching_rect": [
              400.0,
              15.0,
              60.0,
              22.0
             ],
             "text": "loadbang"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-lbt",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 2,
             "outlettype": [
              "bang",
              "bang"
             ],
             "patching_rect": [
              400.0,
              45.0,
              40.0,
              22.0
             ],
             "text": "t b b"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-note1",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              15.0,
              80.0,
              260.0,
              20.0
             ],
             "text": "drumLoop.aif and anton.aif ship with Max"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-m1",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              15.0,
              110.0,
              180.0,
              22.0
             ],
             "text": "open drumLoop.aif, loop 1, 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-p1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              15.0,
              140.0,
              79.0,
              22.0
             ],
             "text": "sfplay~ 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-m2",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              210.0,
              110.0,
              160.0,
              22.0
             ],
             "text": "open anton.aif, loop 1, 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-p2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              210.0,
              140.0,
              79.0,
              22.0
             ],
             "text": "sfplay~ 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-note2",
             "linecount": 2,
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              400.0,
              80.0,
              440.0,
              20.0
             ],
             "text": "drone: a held chord, so the shifted partials are easy to hear"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-saw1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              400.0,
              140.0,
              60.0,
              22.0
             ],
             "text": "saw~ 110"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-saw2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              470.0,
              140.0,
              72.0,
              22.0
             ],
             "text": "saw~ 110.7"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-saw3",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              555.0,
              140.0,
              72.0,
              22.0
             ],
             "text": "saw~ 164.8"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-sum",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              400.0,
              175.0,
              52.0,
              22.0
             ],
             "text": "*~ 0.25"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-sumc",
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              460.0,
              175.0,
              400.0,
              20.0
             ],
             "text": "three saws sum into one inlet; 0.25 keeps the chord near 0.75 peak"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-adc",
             "maxclass": "newobj",
             "numinlets": 1,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              700.0,
              140.0,
              50.0,
              22.0
             ],
             "text": "adc~ 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-eq1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              15.0,
              230.0,
              40.0,
              22.0
             ],
             "text": "== 1"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-f1",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              15.0,
              260.0,
              45.0,
              22.0
             ],
             "text": "$1 20"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-l1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              15.0,
              290.0,
              40.0,
              22.0
             ],
             "text": "line~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-g1",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              15.0,
              330.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-eq2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              210.0,
              230.0,
              40.0,
              22.0
             ],
             "text": "== 2"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-f2",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              210.0,
              260.0,
              45.0,
              22.0
             ],
             "text": "$1 20"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-l2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              210.0,
              290.0,
              40.0,
              22.0
             ],
             "text": "line~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-g2",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              210.0,
              330.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-eq3",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              400.0,
              230.0,
              40.0,
              22.0
             ],
             "text": "== 3"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-f3",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              400.0,
              260.0,
              45.0,
              22.0
             ],
             "text": "$1 20"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-l3",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              400.0,
              290.0,
              40.0,
              22.0
             ],
             "text": "line~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-g3",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              400.0,
              330.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-eq4",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "int"
             ],
             "patching_rect": [
              700.0,
              230.0,
              40.0,
              22.0
             ],
             "text": "== 4"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-f4",
             "maxclass": "message",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              ""
             ],
             "patching_rect": [
              700.0,
              260.0,
              45.0,
              22.0
             ],
             "text": "$1 20"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-l4",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 2,
             "outlettype": [
              "signal",
              "bang"
             ],
             "patching_rect": [
              700.0,
              290.0,
              40.0,
              22.0
             ],
             "text": "line~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-g4",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              700.0,
              330.0,
              40.0,
              22.0
             ],
             "text": "*~"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-outL",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              15.0,
              380.0,
              50.0,
              22.0
             ],
             "text": "*~ 0.7"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-outR",
             "maxclass": "newobj",
             "numinlets": 2,
             "numoutlets": 1,
             "outlettype": [
              "signal"
             ],
             "patching_rect": [
              210.0,
              380.0,
              50.0,
              22.0
             ],
             "text": "*~ 0.7"
            }
           },
           {
            "box": {
             "fontname": "Arial",
             "fontsize": 12.0,
             "id": "s-note3",
             "linecount": 2,
             "maxclass": "comment",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              300.0,
              380.0,
              560.0,
              33.0
             ],
             "text": "each source has its own 20 ms fade: switching never clicks (selector~ would). 0 = Off: every fade closes. All four are mono, sent to both sides"
            }
           },
           {
            "box": {
             "comment": "Left Source (Signal)",
             "id": "s-o1",
             "index": 1,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              15.0,
              430.0,
              30.0,
              30.0
             ]
            }
           },
           {
            "box": {
             "comment": "Right Source (Signal)",
             "id": "s-o2",
             "index": 2,
             "maxclass": "outlet",
             "numinlets": 1,
             "numoutlets": 0,
             "patching_rect": [
              210.0,
              430.0,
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
              "s-g4",
              0
             ],
             "source": [
              "s-adc",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-f1",
              0
             ],
             "source": [
              "s-eq1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-f2",
              0
             ],
             "source": [
              "s-eq2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-f3",
              0
             ],
             "source": [
              "s-eq3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-f4",
              0
             ],
             "source": [
              "s-eq4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-l1",
              0
             ],
             "source": [
              "s-f1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-l2",
              0
             ],
             "source": [
              "s-f2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-l3",
              0
             ],
             "source": [
              "s-f3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-l4",
              0
             ],
             "source": [
              "s-f4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outL",
              0
             ],
             "order": 1,
             "source": [
              "s-g1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outR",
              0
             ],
             "order": 0,
             "source": [
              "s-g1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outL",
              0
             ],
             "order": 1,
             "source": [
              "s-g2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outR",
              0
             ],
             "order": 0,
             "source": [
              "s-g2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outL",
              0
             ],
             "order": 1,
             "source": [
              "s-g3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outR",
              0
             ],
             "order": 0,
             "source": [
              "s-g3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outL",
              0
             ],
             "order": 1,
             "source": [
              "s-g4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-outR",
              0
             ],
             "order": 0,
             "source": [
              "s-g4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-t",
              0
             ],
             "source": [
              "s-in",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g1",
              1
             ],
             "source": [
              "s-l1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g2",
              1
             ],
             "source": [
              "s-l2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g3",
              1
             ],
             "source": [
              "s-l3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g4",
              1
             ],
             "source": [
              "s-l4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-lbt",
              0
             ],
             "source": [
              "s-lb",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-m1",
              0
             ],
             "source": [
              "s-lbt",
              1
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-m2",
              0
             ],
             "source": [
              "s-lbt",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-p1",
              0
             ],
             "source": [
              "s-m1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-p2",
              0
             ],
             "source": [
              "s-m2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-o1",
              0
             ],
             "source": [
              "s-outL",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-o2",
              0
             ],
             "source": [
              "s-outR",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g1",
              0
             ],
             "source": [
              "s-p1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g2",
              0
             ],
             "source": [
              "s-p2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-sum",
              0
             ],
             "source": [
              "s-saw1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-sum",
              0
             ],
             "source": [
              "s-saw2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-sum",
              0
             ],
             "source": [
              "s-saw3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-g3",
              0
             ],
             "source": [
              "s-sum",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-eq1",
              0
             ],
             "source": [
              "s-t",
              3
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-eq2",
              0
             ],
             "source": [
              "s-t",
              2
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-eq3",
              0
             ],
             "source": [
              "s-t",
              1
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "s-eq4",
              0
             ],
             "source": [
              "s-t",
              0
             ]
            }
           }
          ]
         },
         "patching_rect": [
          15.0,
          115.0,
          120.0,
          22.0
         ],
         "text": "p source"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "intro",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          15.0,
          5.0,
          790.0,
          47.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "SIGNAL CONTROL: 2.0 core inlets take signals. Each column = base + depth x LFO into one inlet. On/Off turns on while its signal is 0.5 or more. Pitch is read every 20 ms, so a pitch LFO moves in small steps.",
         "linecount": 3
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "core",
         "numinlets": 7,
         "numoutlets": 2,
         "patching_rect": [
          52.0,
          344.0,
          250.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal",
          "signal"
         ],
         "text": "br.pitchshift.2.0"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "core-c",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          52.0,
          372.0,
          600.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "br.pitchshift.2.0 (the core object), every control inlet fed by a signal."
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-58",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          52.0,
          539.0,
          160.0,
          20.0
         ],
         "text": "2. Output (starts muted)"
        }
       },
       {
        "box": {
         "id": "obj-59",
         "lastchannelcount": 0,
         "maxclass": "live.gain~",
         "numinlets": 2,
         "numoutlets": 5,
         "outlettype": [
          "signal",
          "signal",
          "",
          "float",
          "list"
         ],
         "parameter_enable": 1,
         "patching_rect": [
          52.0,
          564.0,
          48.0,
          136.0
         ],
         "saved_attribute_attributes": {
          "valueof": {
           "parameter_initial": [
            -70
           ],
           "parameter_initial_enable": 1,
           "parameter_longname": "example-gain",
           "parameter_mmax": 6.0,
           "parameter_mmin": -70.0,
           "parameter_modmode": 3,
           "parameter_shortname": "gain",
           "parameter_type": 0,
           "parameter_unitstyle": 4
          }
         },
         "varname": "example-gain"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-60",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          112.0,
          564.0,
          92.0,
          22.0
         ],
         "text": "loadmess -70"
        }
       },
       {
        "box": {
         "id": "obj-61",
         "maxclass": "toggle",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0,
         "patching_rect": [
          15.0,
          610.0,
          24.0,
          24.0
         ]
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-62",
         "maxclass": "comment",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          79.0,
          710.0,
          90.0,
          20.0
         ],
         "text": "audio on/off"
        }
       },
       {
        "box": {
         "fontname": "Arial",
         "fontsize": 12.0,
         "id": "obj-63",
         "maxclass": "newobj",
         "numinlets": 2,
         "numoutlets": 0,
         "patching_rect": [
          52.0,
          739.0,
          40.0,
          22.0
         ],
         "text": "dac~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "sig-h",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          400.0,
          60.0,
          400.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "3. Signals into the inlets (base + depth x cycle~)"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c3-n",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          560.0,
          85.0,
          140.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "Pitch (st)"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c3-lr",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          625.0,
          110.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "rate Hz"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c3-r",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          560.0,
          110.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c3-rl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          560.0,
          135.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 0.2"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c3-osc",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          560.0,
          160.0,
          45.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "cycle~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c3-ld",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          625.0,
          185.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "depth"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c3-d",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          560.0,
          185.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c3-dl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          560.0,
          210.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 0.0"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c3-mul",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          560.0,
          235.0,
          40.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c3-lb",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          625.0,
          260.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "base"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c3-b",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          560.0,
          260.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c3-bl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          560.0,
          285.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 7.0"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c3-add",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          560.0,
          310.0,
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
         "id": "c4-n",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          710.0,
          85.0,
          140.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "Dry/Wet (%)"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c4-lr",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          775.0,
          110.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "rate Hz"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c4-r",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          710.0,
          110.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c4-rl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          710.0,
          135.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 0.25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c4-osc",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          710.0,
          160.0,
          45.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "cycle~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c4-ld",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          775.0,
          185.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "depth"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c4-d",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          710.0,
          185.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c4-dl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          710.0,
          210.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 50.0"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c4-mul",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          710.0,
          235.0,
          40.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c4-lb",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          775.0,
          260.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "base"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c4-b",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          710.0,
          260.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c4-bl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          710.0,
          285.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 50.0"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c4-add",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          710.0,
          310.0,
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
         "id": "c5-n",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          860.0,
          85.0,
          140.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "Lowpass (Hz)"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c5-lr",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          925.0,
          110.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "rate Hz"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c5-r",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          860.0,
          110.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c5-rl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          860.0,
          135.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 0.1"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c5-osc",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          860.0,
          160.0,
          45.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "cycle~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c5-ld",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          925.0,
          185.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "depth"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c5-d",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          860.0,
          185.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c5-dl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          860.0,
          210.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 0.0"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c5-mul",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          860.0,
          235.0,
          40.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c5-lb",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          925.0,
          260.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "base"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c5-b",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          860.0,
          260.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c5-bl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          860.0,
          285.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 20000.0"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c5-add",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          860.0,
          310.0,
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
         "id": "c6-n",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1010.0,
          85.0,
          140.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "Highpass (Hz)"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c6-lr",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1075.0,
          110.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "rate Hz"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c6-r",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          1010.0,
          110.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c6-rl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1010.0,
          135.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 0.1"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c6-osc",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          1010.0,
          160.0,
          45.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "cycle~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c6-ld",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1075.0,
          185.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "depth"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c6-d",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          1010.0,
          185.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c6-dl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1010.0,
          210.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 0.0"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c6-mul",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          1010.0,
          235.0,
          40.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "c6-lb",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1075.0,
          260.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "base"
        }
       },
       {
        "box": {
         "maxclass": "flonum",
         "id": "c6-b",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          1010.0,
          260.0,
          60.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "",
          "bang"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c6-bl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          1010.0,
          285.0,
          90.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 20.0"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "c6-add",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          1010.0,
          310.0,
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
         "id": "on-n",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          400.0,
          85.0,
          140.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "On/Off"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "id": "on-man",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          110.0,
          22.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "on-manc",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          425.0,
          110.0,
          60.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "manual"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "id": "on-auto",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          160.0,
          22.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "int"
         ],
         "parameter_enable": 0
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "on-autoc",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          425.0,
          160.0,
          125.0,
          20.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "auto: on 2 s, off 2 s"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "on-ph",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          185.0,
          80.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "phasor~ 0.25"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "on-lt",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          210.0,
          50.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "<~ 0.5"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "on-mul",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          235.0,
          40.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          "signal"
         ],
         "text": "*~"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "id": "on-add",
         "numinlets": 2,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          310.0,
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
         "id": "on-manl",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          400.0,
          135.0,
          75.0,
          22.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [
          ""
         ],
         "text": "loadmess 1"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "id": "sig-try",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          560.0,
          405.0,
          560.0,
          47.0
         ],
         "fontname": "Arial",
         "fontsize": 12.0,
         "outlettype": [],
         "text": "Starts with manual On, Pitch at +7 st (a fifth, so wet and dry differ) and only Dry/Wet moving (0 - 100 %, every 4 s). Then try one at a time: Pitch depth 2; Lowpass base 5000 depth 4500; Highpass base 200 depth 180; auto On/Off. Depth 0 = that LFO off.",
         "linecount": 3
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-menu",
          0
         ],
         "destination": [
          "obj-source",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-source",
          0
         ],
         "destination": [
          "core",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-source",
          1
         ],
         "destination": [
          "core",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "core",
          0
         ],
         "destination": [
          "obj-59",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "core",
          1
         ],
         "destination": [
          "obj-59",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-59",
          0
         ],
         "destination": [
          "obj-63",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-59",
          1
         ],
         "destination": [
          "obj-63",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-60",
          0
         ],
         "destination": [
          "obj-59",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-61",
          0
         ],
         "destination": [
          "obj-63",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-rl",
          0
         ],
         "destination": [
          "c3-r",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-r",
          0
         ],
         "destination": [
          "c3-osc",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-osc",
          0
         ],
         "destination": [
          "c3-mul",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-dl",
          0
         ],
         "destination": [
          "c3-d",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-d",
          0
         ],
         "destination": [
          "c3-mul",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-mul",
          0
         ],
         "destination": [
          "c3-add",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-bl",
          0
         ],
         "destination": [
          "c3-b",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-b",
          0
         ],
         "destination": [
          "c3-add",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c3-add",
          0
         ],
         "destination": [
          "core",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-rl",
          0
         ],
         "destination": [
          "c4-r",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-r",
          0
         ],
         "destination": [
          "c4-osc",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-osc",
          0
         ],
         "destination": [
          "c4-mul",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-dl",
          0
         ],
         "destination": [
          "c4-d",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-d",
          0
         ],
         "destination": [
          "c4-mul",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-mul",
          0
         ],
         "destination": [
          "c4-add",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-bl",
          0
         ],
         "destination": [
          "c4-b",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-b",
          0
         ],
         "destination": [
          "c4-add",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c4-add",
          0
         ],
         "destination": [
          "core",
          4
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-rl",
          0
         ],
         "destination": [
          "c5-r",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-r",
          0
         ],
         "destination": [
          "c5-osc",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-osc",
          0
         ],
         "destination": [
          "c5-mul",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-dl",
          0
         ],
         "destination": [
          "c5-d",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-d",
          0
         ],
         "destination": [
          "c5-mul",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-mul",
          0
         ],
         "destination": [
          "c5-add",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-bl",
          0
         ],
         "destination": [
          "c5-b",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-b",
          0
         ],
         "destination": [
          "c5-add",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c5-add",
          0
         ],
         "destination": [
          "core",
          5
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-rl",
          0
         ],
         "destination": [
          "c6-r",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-r",
          0
         ],
         "destination": [
          "c6-osc",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-osc",
          0
         ],
         "destination": [
          "c6-mul",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-dl",
          0
         ],
         "destination": [
          "c6-d",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-d",
          0
         ],
         "destination": [
          "c6-mul",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-mul",
          0
         ],
         "destination": [
          "c6-add",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-bl",
          0
         ],
         "destination": [
          "c6-b",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-b",
          0
         ],
         "destination": [
          "c6-add",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "c6-add",
          0
         ],
         "destination": [
          "core",
          6
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "on-manl",
          0
         ],
         "destination": [
          "on-man",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "on-auto",
          0
         ],
         "destination": [
          "on-mul",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "on-ph",
          0
         ],
         "destination": [
          "on-lt",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "on-lt",
          0
         ],
         "destination": [
          "on-mul",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "on-mul",
          0
         ],
         "destination": [
          "on-add",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "on-man",
          0
         ],
         "destination": [
          "on-add",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "on-add",
          0
         ],
         "destination": [
          "core",
          2
         ]
        }
       }
      ]
     },
     "patching_rect": [
      295.0,
      640.0,
      120.0,
      22.0
     ],
     "text": "p \"signal control\"",
     "outlettype": []
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "id": "sig-c",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      430.0,
      640.0,
      330.0,
      20.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "LFOs into the core's inlets -> see the signal control tab"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-57",
      3
     ],
     "midpoints": [
      634.5,
      335.2098388671875,
      108.0,
      335.2098388671875
     ],
     "source": [
      "m-m1-0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      3
     ],
     "midpoints": [
      689.5,
      337.23297119140625,
      108.0,
      337.23297119140625
     ],
     "source": [
      "m-m1-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      3
     ],
     "midpoints": [
      744.5,
      331.689697265625,
      108.0,
      331.689697265625
     ],
     "source": [
      "m-m1-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      3
     ],
     "midpoints": [
      799.5,
      334.015869140625,
      108.0,
      334.015869140625
     ],
     "source": [
      "m-m1-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      3
     ],
     "midpoints": [
      854.5,
      338.77239990234375,
      108.0,
      338.77239990234375
     ],
     "source": [
      "m-m1-4",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      4
     ],
     "midpoints": [
      634.5,
      332.042236328125,
      123.5,
      332.042236328125
     ],
     "source": [
      "m-m2-0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      4
     ],
     "midpoints": [
      689.5,
      334.7583312988281,
      123.5,
      334.7583312988281
     ],
     "source": [
      "m-m2-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      5
     ],
     "midpoints": [
      634.5,
      337.0743103027344,
      139.0,
      337.0743103027344
     ],
     "source": [
      "m-m3-0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      5
     ],
     "midpoints": [
      689.5,
      335.501953125,
      139.0,
      335.501953125
     ],
     "source": [
      "m-m3-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      5
     ],
     "midpoints": [
      744.5,
      335.8508605957031,
      139.0,
      335.8508605957031
     ],
     "source": [
      "m-m3-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      6
     ],
     "midpoints": [
      634.5,
      337.8618469238281,
      154.5,
      337.8618469238281
     ],
     "source": [
      "m-m4-0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      6
     ],
     "midpoints": [
      689.5,
      335.9884338378906,
      154.5,
      335.9884338378906
     ],
     "source": [
      "m-m4-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      6
     ],
     "midpoints": [
      744.5,
      334.9941101074219,
      154.5,
      334.9941101074219
     ],
     "source": [
      "m-m4-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      2
     ],
     "source": [
      "m-t0",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-59",
      1
     ],
     "source": [
      "obj-57",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-59",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-state",
      0
     ],
     "source": [
      "obj-57",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-63",
      1
     ],
     "source": [
      "obj-59",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-63",
      0
     ],
     "source": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-59",
      0
     ],
     "source": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-63",
      0
     ],
     "source": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-menu",
      0
     ],
     "destination": [
      "obj-source",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-source",
      0
     ],
     "destination": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-source",
      1
     ],
     "destination": [
      "obj-57",
      1
     ]
    }
   }
  ],
  "parameters": {
   "obj-57::obj-20": [
    "Pitchshift",
    "Pitchshift",
    0
   ],
   "obj-57::obj-21": [
    "Dry/Wet",
    "Dry/Wet",
    0
   ],
   "obj-57::obj-601": [
    "Lowpass",
    "Lowpass",
    0
   ],
   "obj-57::obj-611": [
    "Highpass",
    "Highpass",
    0
   ],
   "obj-57::obj-9": [
    "On/Off",
    "On/Off",
    0
   ],
   "obj-59": [
    "example-gain",
    "gain",
    0
   ],
   "parameterbanks": {
    "0": {
     "index": 0,
     "name": "",
     "parameters": [
      "-",
      "-",
      "-",
      "-",
      "-",
      "-",
      "-",
      "-"
     ],
     "buttons": [
      "-",
      "-",
      "-",
      "-",
      "-",
      "-",
      "-",
      "-"
     ]
    }
   },
   "inherited_shortname": 1
  },
  "autosave": 0
 }
}
