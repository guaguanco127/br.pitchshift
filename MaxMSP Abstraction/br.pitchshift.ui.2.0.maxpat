{
 "patcher": {
  "description": "br.pitchshift.ui.2.0 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/ -- Built around gizmo~ (Cycling '74).",
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 1,
   "revision": 4,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "openrect": [
   34.0,
   87.0,
   112.0,
   146.0
  ],
  "openrectmode": 0,
  "openinpresentation": 1,
  "devicewidth": 112.0,
  "boxes": [
   {
    "box": {
     "id": "obj-signature",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1018.0,
      38.0,
      520.0,
      60.0
     ],
     "text": "br.pitchshift.ui.2.0 -- Created by Brian Riordan, guaguanco127@gmail.com\nhttps://github.com/guaguanco127/\nCredits: built around gizmo~ (Cycling '74).",
     "linecount": 3
    }
   },
   {
    "box": {
     "activeneedlecolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "id": "obj-611",
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      941.0,
      117.0,
      47.0,
      48.0
     ],
     "presentation": 1,
     "presentation_rect": [
      60.0,
      36.0,
      50.0,
      48.0
     ],
     "saved_attribute_attributes": {
      "activeneedlecolor": {
       "expression": ""
      },
      "textcolor": {
       "expression": ""
      },
      "valueof": {
       "parameter_exponent": 3.0,
       "parameter_initial": [
        20.0
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "Highpass",
       "parameter_mmax": 1000.0,
       "parameter_mmin": 20.0,
       "parameter_modmode": 0,
       "parameter_shortname": "Highpass",
       "parameter_type": 0,
       "parameter_unitstyle": 3
      }
     },
     "textcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "varname": "Highpass"
    }
   },
   {
    "box": {
     "activeneedlecolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "id": "obj-601",
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      781.0,
      117.0,
      47.0,
      48.0
     ],
     "presentation": 1,
     "presentation_rect": [
      60.0,
      90.0,
      50.0,
      48.0
     ],
     "saved_attribute_attributes": {
      "activeneedlecolor": {
       "expression": ""
      },
      "textcolor": {
       "expression": ""
      },
      "valueof": {
       "parameter_exponent": 3.0,
       "parameter_initial": [
        20000.0
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "Lowpass",
       "parameter_mmax": 20000.0,
       "parameter_mmin": 500.0,
       "parameter_modmode": 0,
       "parameter_shortname": "Lowpass",
       "parameter_type": 0,
       "parameter_unitstyle": 3
      }
     },
     "textcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "varname": "Lowpass"
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      440.0,
      78.0,
      70.0,
      22.0
     ],
     "text": "loadmess 0"
    }
   },
   {
    "box": {
     "comment": "On/Off (Int) 0 = Bypass, 1 = On. Default 0",
     "id": "obj-1",
     "index": 3,
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      396.0,
      48.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "activeneedlecolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "id": "obj-21",
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      725.0,
      613.0,
      47.0,
      48.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1.0,
      92.0,
      50.0,
      48.0
     ],
     "saved_attribute_attributes": {
      "activeneedlecolor": {
       "expression": ""
      },
      "textcolor": {
       "expression": ""
      },
      "valueof": {
       "parameter_initial": [
        100.0
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "Dry/Wet",
       "parameter_mmax": 100.0,
       "parameter_modmode": 0,
       "parameter_shortname": "Dry/Wet",
       "parameter_type": 0,
       "parameter_unitstyle": 1
      }
     },
     "textcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "varname": "Dry/Wet"
    }
   },
   {
    "box": {
     "activeneedlecolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "id": "obj-20",
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      561.0,
      117.0,
      47.0,
      48.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1.0,
      40.0,
      50.0,
      48.0
     ],
     "saved_attribute_attributes": {
      "activeneedlecolor": {
       "expression": ""
      },
      "textcolor": {
       "expression": ""
      },
      "valueof": {
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_longname": "Pitchshift",
       "parameter_mmax": 24.0,
       "parameter_mmin": -24.0,
       "parameter_modmode": 0,
       "parameter_shortname": "Pitchshift",
       "parameter_type": 0,
       "parameter_unitstyle": 1
      }
     },
     "textcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "varname": "Pitchshift"
    }
   },
   {
    "box": {
     "activebgoncolor": [
      0.618934978328545,
      0.744701397656435,
      0.953750108255376,
      1.0
     ],
     "id": "obj-9",
     "maxclass": "live.text",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      396.0,
      124.5,
      44.0,
      33.0
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      5.0,
      44.0,
      33.0
     ],
     "saved_attribute_attributes": {
      "activebgoncolor": {
       "expression": "themecolor.live_numbox_triangle"
      },
      "valueof": {
       "parameter_enum": [
        "val1",
        "val2"
       ],
       "parameter_longname": "On/Off",
       "parameter_mmax": 1,
       "parameter_modmode": 0,
       "parameter_shortname": "On/Off",
       "parameter_type": 2
      }
     },
     "text": "Pitch",
     "texton": "Pitch",
     "varname": "On/Off"
    }
   },
   {
    "box": {
     "comment": "Right Signal Out ",
     "id": "obj-53",
     "index": 2,
     "maxclass": "outlet",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      188.25,
      860.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "comment": "Left Signal Out ",
     "id": "obj-52",
     "index": 1,
     "maxclass": "outlet",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      142.25,
      860.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "comment": "Dry/Wet (Float) 0 - 100 %. Default 100",
     "id": "obj-48",
     "ignoreclick": 1,
     "index": 5,
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      725.0,
      560.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "comment": "Pitch Shift (Float) -24 - 24 semitones. Default 0",
     "id": "obj-51",
     "index": 4,
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      563.0,
      38.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "comment": "Right Signal In",
     "id": "obj-50",
     "index": 2,
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      326.25,
      48.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "comment": "Left Signal In",
     "id": "obj-49",
     "index": 1,
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      257.25,
      48.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "angle": 270.0,
     "bgcolor": [
      0.0,
      0.0,
      0.0,
      1.0
     ],
     "bordercolor": [
      0.0,
      0.0,
      0.0,
      1.0
     ],
     "id": "obj-11",
     "hint": "br.pitchshift.abs.1.4 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/ -- Credits: built around gizmo~ (Cycling '74).",
     "annotation": "br.pitchshift.abs.1.4 -- Created by Brian Riordan, guaguanco127@gmail.com -- https://github.com/guaguanco127/ -- Credits: built around gizmo~ (Cycling '74).",
     "maxclass": "panel",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      944.3333333730698,
      442.0,
      128.0,
      128.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1.0,
      -2.0,
      114.0,
      187.0
     ],
     "proportion": 0.39,
     "rounded": 0
    }
   },
   {
    "box": {
     "comment": "Lowpass (Float) 500 - 20000 Hz, before the pitch shift. Default 20000",
     "id": "obj-600",
     "index": 6,
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      805.0,
      48.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "comment": "Highpass (Float) 20 - 1000 Hz, before the pitch shift. Default 20",
     "id": "obj-610",
     "index": 7,
     "maxclass": "inlet",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      885.0,
      48.0,
      30.0,
      30.0
     ]
    }
   },
   {
    "box": {
     "id": "st-out",
     "maxclass": "outlet",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1100.0,
      820.0,
      30.0,
      30.0
     ],
     "comment": "State: each setting as <name> <value> the moment it changes (on, pitch, drywet, lowpass, highpass)"
    }
   },
   {
    "box": {
     "id": "st-label",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1100.0,
      650.0,
      480.0,
      20.0
     ],
     "text": "State outlet: control -> t -> (old path) + change -> prepend <name> -> last outlet"
    }
   },
   {
    "box": {
     "id": "st-t-on",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      396.0,
      165.0,
      40.0,
      22.0
     ],
     "text": "t i i",
     "outlettype": [
      "int",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "st-c-on",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      1100.0,
      690.0,
      62.0,
      22.0
     ],
     "text": "change 0",
     "outlettype": [
      "",
      "int",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "st-p-on",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1100.0,
      720.0,
      74.0,
      22.0
     ],
     "text": "prepend on",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "st-t-pitch",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      563.0,
      246.0,
      40.0,
      22.0
     ],
     "text": "t f f",
     "outlettype": [
      "float",
      "float"
     ]
    }
   },
   {
    "box": {
     "id": "st-c-pitch",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      1210.0,
      690.0,
      62.0,
      22.0
     ],
     "text": "change 0.",
     "outlettype": [
      "",
      "int",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "st-p-pitch",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1210.0,
      720.0,
      95.0,
      22.0
     ],
     "text": "prepend pitch",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "st-t-drywet",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      725.0,
      670.0,
      40.0,
      22.0
     ],
     "text": "t f f",
     "outlettype": [
      "float",
      "float"
     ]
    }
   },
   {
    "box": {
     "id": "st-c-drywet",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      1320.0,
      690.0,
      62.0,
      22.0
     ],
     "text": "change 0.",
     "outlettype": [
      "",
      "int",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "st-p-drywet",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1320.0,
      720.0,
      102.0,
      22.0
     ],
     "text": "prepend drywet",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "st-t-lowpass",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      840.0,
      175.0,
      40.0,
      22.0
     ],
     "text": "t f f",
     "outlettype": [
      "float",
      "float"
     ]
    }
   },
   {
    "box": {
     "id": "st-c-lowpass",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      1430.0,
      690.0,
      62.0,
      22.0
     ],
     "text": "change 0.",
     "outlettype": [
      "",
      "int",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "st-p-lowpass",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1430.0,
      720.0,
      109.0,
      22.0
     ],
     "text": "prepend lowpass",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "st-t-highpass",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      941.0,
      175.0,
      40.0,
      22.0
     ],
     "text": "t f f",
     "outlettype": [
      "float",
      "float"
     ]
    }
   },
   {
    "box": {
     "id": "st-c-highpass",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 3,
     "patching_rect": [
      1540.0,
      690.0,
      62.0,
      22.0
     ],
     "text": "change 0.",
     "outlettype": [
      "",
      "int",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "st-p-highpass",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1540.0,
      720.0,
      116.0,
      22.0
     ],
     "text": "prepend highpass",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "id": "obj-core",
     "numinlets": 7,
     "numoutlets": 2,
     "patching_rect": [
      142.0,
      790.0,
      1000.0,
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
     "id": "obj-why",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      142.0,
      900.0,
      620.0,
      47.0
     ],
     "fontname": "Arial",
     "fontsize": 12.0,
     "outlettype": [],
     "text": "[br.pitchshift.2.0] is the real object: the filters, the pitch shifter and the On/Off timing all live inside it. This file only adds the panel and the State outlet. Each control goes dial -> t -> core inlet, and a copy -> change -> prepend -> State outlet.",
     "linecount": 3
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-9",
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
      "obj-9",
      0
     ],
     "source": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-21",
      0
     ],
     "midpoints": [
      734.5,
      588.5,
      734.5,
      588.5
     ],
     "source": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      0
     ],
     "source": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-601",
      0
     ],
     "source": [
      "obj-600",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-611",
      0
     ],
     "source": [
      "obj-610",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "st-t-on",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-on",
      0
     ],
     "destination": [
      "st-c-on",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-c-on",
      0
     ],
     "destination": [
      "st-p-on",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-p-on",
      0
     ],
     "destination": [
      "st-out",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "st-t-pitch",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-pitch",
      0
     ],
     "destination": [
      "st-c-pitch",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-c-pitch",
      0
     ],
     "destination": [
      "st-p-pitch",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-p-pitch",
      0
     ],
     "destination": [
      "st-out",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      0
     ],
     "destination": [
      "st-t-drywet",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-drywet",
      0
     ],
     "destination": [
      "st-c-drywet",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-c-drywet",
      0
     ],
     "destination": [
      "st-p-drywet",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-p-drywet",
      0
     ],
     "destination": [
      "st-out",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-601",
      0
     ],
     "destination": [
      "st-t-lowpass",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-lowpass",
      0
     ],
     "destination": [
      "st-c-lowpass",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-c-lowpass",
      0
     ],
     "destination": [
      "st-p-lowpass",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-p-lowpass",
      0
     ],
     "destination": [
      "st-out",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-611",
      0
     ],
     "destination": [
      "st-t-highpass",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-highpass",
      0
     ],
     "destination": [
      "st-c-highpass",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-c-highpass",
      0
     ],
     "destination": [
      "st-p-highpass",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-p-highpass",
      0
     ],
     "destination": [
      "st-out",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-core",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      0
     ],
     "destination": [
      "obj-core",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-on",
      1
     ],
     "destination": [
      "obj-core",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-pitch",
      1
     ],
     "destination": [
      "obj-core",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-drywet",
      1
     ],
     "destination": [
      "obj-core",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-lowpass",
      1
     ],
     "destination": [
      "obj-core",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st-t-highpass",
      1
     ],
     "destination": [
      "obj-core",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-core",
      0
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-core",
      1
     ],
     "destination": [
      "obj-53",
      0
     ]
    }
   }
  ],
  "rect": [
   34.0,
   87.0,
   1250.0,
   900.0
  ]
 }
}
