{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 8,
			"minor": 6,
			"revision": 5,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			80.0,
			50.0,
			1286.0,
			484.0
		],
		"bglocked": 0,
		"openinpresentation": 1,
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
		"description": "SPX90 II emulation",
		"digest": "",
		"tags": "",
		"style": "",
		"subpatcher_template": "",
		"assistshowspatchername": 0,
		"boxes": [
			{
				"box": {
					"id": "obj-421",
					"maxclass": "newobj",
					"text": "prepend mem",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						980.0,
						500.0,
						80.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-420",
					"maxclass": "newobj",
					"text": "pack 0 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						870.0,
						391.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-414",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1050.0,
						470.0,
						150.0,
						26.0
					],
					"text": "HOW TO USE…  (step by step)",
					"texton": "HOW TO USE…  (step by step)",
					"mode": 0,
					"rounded": 6.0,
					"fontsize": 12.0,
					"fontface": 1,
					"bgcolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"bgoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						10.0,
						354.0,
						240.0,
						28.0
					]
				}
			},
			{
				"box": {
					"id": "obj-413",
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						1050.0,
						500.0,
						24.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-412",
					"maxclass": "message",
					"text": "open",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						980.0,
						500.0,
						40.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-411",
					"maxclass": "newobj",
					"text": "pcontrol",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						980.0,
						530.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-410",
					"maxclass": "newobj",
					"text": "p how-to-use",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						980.0,
						560.0,
						90.0,
						22.0
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 5,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							140.0,
							1220.0,
							345.0
						],
						"openinpresentation": 1,
						"bgcolor": [
							0.085,
							0.085,
							0.095,
							1.0
						],
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridsize": [
							15.0,
							15.0
						],
						"toolbarvisible": 0,
						"statusbarvisible": 2,
						"boxes": [
							{
								"box": {
									"id": "obj-11",
									"maxclass": "comment",
									"text": "HOW TO USE  —  STEP BY STEP",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										22.0,
										18.0,
										600.0,
										22.0
									],
									"fontsize": 13.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										22.0,
										18.0,
										600.0,
										22.0
									]
								}
							},
							{
								"box": {
									"id": "obj-12",
									"maxclass": "comment",
									"text": "1",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										22.0,
										50.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										22.0,
										50.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-13",
									"maxclass": "comment",
									"text": "AUDIO SETUP",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										50.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										50.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-14",
									"maxclass": "comment",
									"text": "Options ▸ Audio Status: choose your interface and set 44.1 or 48 kHz\n(the engine needs at least 31.25 kHz).",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										67.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										67.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-15",
									"maxclass": "comment",
									"text": "2",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										22.0,
										100.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										22.0,
										100.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-16",
									"maxclass": "comment",
									"text": "INPUT",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										100.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										100.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-17",
									"maxclass": "comment",
									"text": "In card 1 choose MIC (audio input 1) or FILE: OPEN FILE…, then PLAY (LOOP to repeat).",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										117.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										117.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-18",
									"maxclass": "comment",
									"text": "3",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										22.0,
										150.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										22.0,
										150.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-19",
									"maxclass": "comment",
									"text": "POWER",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										150.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										150.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-20",
									"maxclass": "comment",
									"text": "Press POWER on the rack. The display lights up and the output opens\nafter 1.8 s, like the mute relay of the original.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										167.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										167.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-21",
									"maxclass": "comment",
									"text": "4",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										22.0,
										200.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										22.0,
										200.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-22",
									"maxclass": "comment",
									"text": "INPUT LEVEL",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										200.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										200.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-23",
									"maxclass": "comment",
									"text": "Drag the INPUT knob up/down: 8 = unity gain, 10 = +12 dB. Double-click resets it to 8.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										217.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										217.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-24",
									"maxclass": "comment",
									"text": "5",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										22.0,
										250.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										22.0,
										250.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-25",
									"maxclass": "comment",
									"text": "CHOOSE A PROGRAM",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										250.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										250.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-26",
									"maxclass": "comment",
									"text": "MEMORY ▲▼ selects (the number blinks), RECALL loads it.\n1–30 = factory programs (PROGRAM LIST in card 4), 31–90 = user memories, 91–99 = EXTRA effects.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										52.0,
										267.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										52.0,
										267.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-27",
									"maxclass": "comment",
									"text": "6",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										618.0,
										50.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										618.0,
										50.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-28",
									"maxclass": "comment",
									"text": "EDIT",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										50.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										50.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-29",
									"maxclass": "comment",
									"text": "PARAMETER steps through the parameters, DATA ▲▼ changes the value (hold to repeat).\nBALANCE = dry/effect mix; press it again for OUT LVL.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										67.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										67.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-30",
									"maxclass": "comment",
									"text": "7",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										618.0,
										100.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										618.0,
										100.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-31",
									"maxclass": "comment",
									"text": "STORE",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										100.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										100.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-32",
									"maxclass": "comment",
									"text": "Select a memory 31–90 with MEMORY ▲▼ and press STORE. UTILITY: 1st = edit title,\n2nd = MIDI CONTROL (bank, channel), 3rd = MIDI PGM CHANGE, 4th = foot-switch range, 5th = back.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										117.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										117.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-33",
									"maxclass": "comment",
									"text": "8",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										618.0,
										150.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										618.0,
										150.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-34",
									"maxclass": "comment",
									"text": "TRIGGERED PROGRAMS",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										150.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										150.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-35",
									"maxclass": "comment",
									"text": "Gates, compressor, freeze, pan and vibrato fire on input level (TRG.LEVEL),\non the pedal with FOOT TRIGGER lit, or on a MIDI note (MIDI TRG = ON).",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										167.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										167.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-36",
									"maxclass": "comment",
									"text": "9",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										618.0,
										200.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										618.0,
										200.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-37",
									"maxclass": "comment",
									"text": "FREEZE A / B",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										200.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										200.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-38",
									"maxclass": "comment",
									"text": "PARAMETER to RECORD: DATA ▼ = REC READY, DATA ▲ or pedal = record 2 s.\nThen go to PLAY: DATA ▲▼, the pedal or a MIDI note plays it back.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										217.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										217.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-39",
									"maxclass": "comment",
									"text": "10",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										618.0,
										250.0,
										26.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										618.0,
										250.0,
										26.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-40",
									"maxclass": "comment",
									"text": "BYPASS · POWER OFF",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										250.0,
										540.0,
										18.0
									],
									"fontsize": 11.5,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										250.0,
										540.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-41",
									"maxclass": "comment",
									"text": "BYPASS sends only the dry signal. Card 2 sets the final level.\nPOWER off mutes the rack and saves the user memories.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										648.0,
										267.0,
										548.0,
										30.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 2,
									"textjustification": 0,
									"presentation": 1,
									"presentation_rect": [
										648.0,
										267.0,
										548.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-42",
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										10.0,
										10.0,
										1198.0,
										318.0
									],
									"mode": 0,
									"bgcolor": [
										0.145,
										0.145,
										0.16,
										1.0
									],
									"rounded": 8,
									"border": 1,
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"presentation": 1,
									"presentation_rect": [
										10.0,
										10.0,
										1198.0,
										318.0
									],
									"background": 1
								}
							},
							{
								"box": {
									"id": "obj-2",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1240.0,
										20.0,
										30.0,
										30.0
									]
								}
							},
							{
								"box": {
									"id": "obj-1",
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										0.0,
										0.0,
										1220.0,
										340.0
									],
									"mode": 0,
									"bgcolor": [
										0.085,
										0.085,
										0.095,
										1.0
									],
									"background": 1,
									"presentation": 1,
									"presentation_rect": [
										0.0,
										0.0,
										1220.0,
										340.0
									]
								}
							}
						],
						"lines": [],
						"description": "How to use the SPX90II"
					},
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"tags": ""
					}
				}
			},
			{
				"box": {
					"id": "obj-404",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1050.0,
						350.0,
						120.0,
						24.0
					],
					"text": "PROGRAM LIST…",
					"texton": "PROGRAM LIST…",
					"mode": 0,
					"rounded": 6.0,
					"fontsize": 11.0,
					"fontface": 1,
					"bgcolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"bgoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						928.0,
						310.0,
						130.0,
						26.0
					]
				}
			},
			{
				"box": {
					"id": "obj-403",
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						1050.0,
						380.0,
						24.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-402",
					"maxclass": "message",
					"text": "open",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						980.0,
						410.0,
						40.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-401",
					"maxclass": "newobj",
					"text": "pcontrol",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						980.0,
						440.0,
						60.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-400",
					"maxclass": "newobj",
					"text": "p program-list",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						980.0,
						470.0,
						95.0,
						22.0
					],
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 5,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							120.0,
							60.0,
							1000.0,
							800
						],
						"openinpresentation": 1,
						"bgcolor": [
							0.085,
							0.085,
							0.095,
							1.0
						],
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridsize": [
							15.0,
							15.0
						],
						"toolbarvisible": 0,
						"statusbarvisible": 2,
						"boxes": [
							{
								"box": {
									"id": "obj-2",
									"maxclass": "comment",
									"text": "FACTORY PROGRAMS  1–30",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										14.0,
										600.0,
										26.0
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										20.0,
										14.0,
										600.0,
										26.0
									]
								}
							},
							{
								"box": {
									"id": "obj-3",
									"maxclass": "comment",
									"text": "Click a number to load that program on the rack (the rack must be powered on).  Memories 31–90 are your own (STORE).  91–99 are the EXTRA programs (read-only).",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										42.0,
										960.0,
										20.0
									],
									"fontsize": 11.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										20.0,
										42.0,
										960.0,
										20.0
									]
								}
							},
							{
								"box": {
									"id": "obj-4",
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20.0,
										66.0,
										960.0,
										1.0
									],
									"mode": 0,
									"bgcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"background": 1,
									"border": 0,
									"presentation": 1,
									"presentation_rect": [
										20.0,
										66.0,
										960.0,
										1.0
									]
								}
							},
							{
								"box": {
									"id": "obj-5",
									"maxclass": "newobj",
									"text": "fromsymbol",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1020.0,
										600.0,
										70.0,
										22.0
									]
								}
							},
							{
								"box": {
									"id": "obj-6",
									"maxclass": "outlet",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										1020.0,
										640.0,
										30.0,
										30.0
									],
									"comment": "program number"
								}
							},
							{
								"box": {
									"id": "obj-7",
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1020.0,
										20.0,
										30.0,
										30.0
									],
									"comment": "pcontrol"
								}
							},
							{
								"box": {
									"id": "obj-8",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										78.0,
										34.0,
										28.0
									],
									"text": "1",
									"texton": "1",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										78.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-9",
									"maxclass": "comment",
									"text": "REV 1 HALL",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										77.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										77.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-10",
									"maxclass": "comment",
									"text": "Reverb",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										77.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										77.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-11",
									"maxclass": "comment",
									"text": "Large hall reverb.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										92.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										92.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-12",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										109.5,
										34.0,
										28.0
									],
									"text": "2",
									"texton": "2",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										109.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-13",
									"maxclass": "comment",
									"text": "REV 2 ROOM",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										108.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										108.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-14",
									"maxclass": "comment",
									"text": "Reverb",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										108.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										108.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-15",
									"maxclass": "comment",
									"text": "Room reverb, shorter.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										123.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										123.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-16",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										141.0,
										34.0,
										28.0
									],
									"text": "3",
									"texton": "3",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										141.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-17",
									"maxclass": "comment",
									"text": "REV 3 VOCAL",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										140.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										140.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-18",
									"maxclass": "comment",
									"text": "Reverb",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										140.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										140.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-19",
									"maxclass": "comment",
									"text": "Reverb for voice, low end filtered (HPF 80 Hz).",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										155.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										155.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-20",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										172.5,
										34.0,
										28.0
									],
									"text": "4",
									"texton": "4",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										172.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-21",
									"maxclass": "comment",
									"text": "REV 4 PLATE",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										171.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										171.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-22",
									"maxclass": "comment",
									"text": "Reverb",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										171.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										171.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-23",
									"maxclass": "comment",
									"text": "Bright plate reverb.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										186.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										186.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-24",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										204.0,
										34.0,
										28.0
									],
									"text": "5",
									"texton": "5",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										204.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-25",
									"maxclass": "comment",
									"text": "EARLY REF. 1",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										203.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										203.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-26",
									"maxclass": "comment",
									"text": "Early reflections",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										203.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										203.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-27",
									"maxclass": "comment",
									"text": "First echoes of a hall, without the tail.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										218.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										218.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-28",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										235.5,
										34.0,
										28.0
									],
									"text": "6",
									"texton": "6",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										235.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-29",
									"maxclass": "comment",
									"text": "EARLY REF. 2",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										234.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										234.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-30",
									"maxclass": "comment",
									"text": "Early reflections",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										234.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										234.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-31",
									"maxclass": "comment",
									"text": "Denser early reflections.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										249.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										249.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-32",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										267.0,
										34.0,
										28.0
									],
									"text": "7",
									"texton": "7",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										267.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-33",
									"maxclass": "comment",
									"text": "DELAY L,R",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										266.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										266.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-34",
									"maxclass": "comment",
									"text": "Delay",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										266.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										266.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-35",
									"maxclass": "comment",
									"text": "Two independent delays, left and right, up to 2 s.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										281.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										281.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-36",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										298.5,
										34.0,
										28.0
									],
									"text": "8",
									"texton": "8",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										298.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-37",
									"maxclass": "comment",
									"text": "STEREO ECHO",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										297.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										297.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-38",
									"maxclass": "comment",
									"text": "Delay",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										297.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										297.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-39",
									"maxclass": "comment",
									"text": "Stereo echo with feedback on each channel.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										312.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										312.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-40",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										330.0,
										34.0,
										28.0
									],
									"text": "9",
									"texton": "9",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										330.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-41",
									"maxclass": "comment",
									"text": "STEREO FLANGE A",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										329.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										329.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-42",
									"maxclass": "comment",
									"text": "Modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										329.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										329.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-43",
									"maxclass": "comment",
									"text": "Fast stereo flanger.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										344.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										344.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-44",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										361.5,
										34.0,
										28.0
									],
									"text": "10",
									"texton": "10",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										361.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-45",
									"maxclass": "comment",
									"text": "STEREO FLANGE B",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										360.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										360.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-46",
									"maxclass": "comment",
									"text": "Modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										360.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										360.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-47",
									"maxclass": "comment",
									"text": "Slow, deep stereo flanger.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										375.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										375.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-48",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										393.0,
										34.0,
										28.0
									],
									"text": "11",
									"texton": "11",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										393.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-49",
									"maxclass": "comment",
									"text": "CHORUS A",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										392.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										392.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-50",
									"maxclass": "comment",
									"text": "Modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										392.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										392.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-51",
									"maxclass": "comment",
									"text": "Smooth chorus.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										407.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										407.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-52",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										424.5,
										34.0,
										28.0
									],
									"text": "12",
									"texton": "12",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										424.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-53",
									"maxclass": "comment",
									"text": "CHORUS B",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										423.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										423.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-54",
									"maxclass": "comment",
									"text": "Modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										423.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										423.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-55",
									"maxclass": "comment",
									"text": "Faster chorus, little level modulation.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										438.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										438.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-56",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										456.0,
										34.0,
										28.0
									],
									"text": "13",
									"texton": "13",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										456.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-57",
									"maxclass": "comment",
									"text": "STEREO PHASING",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										455.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										455.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-58",
									"maxclass": "comment",
									"text": "Modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										455.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										455.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-59",
									"maxclass": "comment",
									"text": "Stereo phaser.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										470.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										470.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-60",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										487.5,
										34.0,
										28.0
									],
									"text": "14",
									"texton": "14",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										487.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-61",
									"maxclass": "comment",
									"text": "TREMOLO",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										486.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										486.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-62",
									"maxclass": "comment",
									"text": "Modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										486.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										486.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-63",
									"maxclass": "comment",
									"text": "Periodic level variation.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										501.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										501.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-64",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20.0,
										519.0,
										34.0,
										28.0
									],
									"text": "15",
									"texton": "15",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										519.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-65",
									"maxclass": "comment",
									"text": "SYMPHONIC",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										518.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										518.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-66",
									"maxclass": "comment",
									"text": "Modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238.0,
										518.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238.0,
										518.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-67",
									"maxclass": "comment",
									"text": "Wide multi-voice chorus.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64.0,
										533.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64.0,
										533.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-68",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										78.0,
										34.0,
										28.0
									],
									"text": "16",
									"texton": "16",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										78.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-69",
									"maxclass": "comment",
									"text": "GATE REVERB",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										77.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										77.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-70",
									"maxclass": "comment",
									"text": "Early ref. (gate)",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										77.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										77.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-71",
									"maxclass": "comment",
									"text": "Reverb cut off abruptly (RANDOM pattern).",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										92.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										92.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-72",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										109.5,
										34.0,
										28.0
									],
									"text": "17",
									"texton": "17",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										109.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-73",
									"maxclass": "comment",
									"text": "REVERSE GATE",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										108.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										108.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-74",
									"maxclass": "comment",
									"text": "Early ref. (gate)",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										108.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										108.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-75",
									"maxclass": "comment",
									"text": "Reverb that swells backwards and stops.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										123.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										123.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-76",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										141.0,
										34.0,
										28.0
									],
									"text": "18",
									"texton": "18",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										141.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-77",
									"maxclass": "comment",
									"text": "ADR-NOISE GATE",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										140.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										140.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-78",
									"maxclass": "comment",
									"text": "Gate · triggered",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										140.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										140.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-79",
									"maxclass": "comment",
									"text": "Noise gate with attack, decay, hold, release.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										155.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										155.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-80",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										172.5,
										34.0,
										28.0
									],
									"text": "19",
									"texton": "19",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										172.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-81",
									"maxclass": "comment",
									"text": "COMPRESSOR",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										171.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										171.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-82",
									"maxclass": "comment",
									"text": "Gate · triggered",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										171.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										171.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-83",
									"maxclass": "comment",
									"text": "Gate-type compressor.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										186.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										186.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-84",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										204.0,
										34.0,
										28.0
									],
									"text": "20",
									"texton": "20",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										204.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-85",
									"maxclass": "comment",
									"text": "REVERB & GATE",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										203.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										203.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-86",
									"maxclass": "comment",
									"text": "Reverb · triggered",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										203.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										203.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-87",
									"maxclass": "comment",
									"text": "Reverb that opens on input and closes after HOLD.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										218.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										218.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-88",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										235.5,
										34.0,
										28.0
									],
									"text": "21",
									"texton": "21",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										235.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-89",
									"maxclass": "comment",
									"text": "PITCH CHANGE A",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										234.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										234.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-90",
									"maxclass": "comment",
									"text": "Pitch",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										234.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										234.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-91",
									"maxclass": "comment",
									"text": "One pitch-shifted voice with feedback; MIDI BASE KEY.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										249.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										249.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-92",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										267.0,
										34.0,
										28.0
									],
									"text": "22",
									"texton": "22",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										267.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-93",
									"maxclass": "comment",
									"text": "PITCH CHANGE B",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										266.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										266.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-94",
									"maxclass": "comment",
									"text": "Pitch",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										266.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										266.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-95",
									"maxclass": "comment",
									"text": "Two pitch-shifted voices, mixed.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										281.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										281.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-96",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										298.5,
										34.0,
										28.0
									],
									"text": "23",
									"texton": "23",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										298.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-97",
									"maxclass": "comment",
									"text": "PITCH CHANGE C",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										297.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										297.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-98",
									"maxclass": "comment",
									"text": "Pitch",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										297.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										297.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-99",
									"maxclass": "comment",
									"text": "Two pitch-shifted voices, one per channel.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										312.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										312.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-100",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										330.0,
										34.0,
										28.0
									],
									"text": "24",
									"texton": "24",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										330.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-101",
									"maxclass": "comment",
									"text": "PITCH CHANGE D",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										329.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										329.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-102",
									"maxclass": "comment",
									"text": "Pitch",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										329.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										329.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-103",
									"maxclass": "comment",
									"text": "Same as A; a second slot for a variant.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										344.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										344.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-104",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										361.5,
										34.0,
										28.0
									],
									"text": "25",
									"texton": "25",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										361.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-105",
									"maxclass": "comment",
									"text": "FREEZE A",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										360.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										360.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-106",
									"maxclass": "comment",
									"text": "Freeze · triggered",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										360.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										360.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-107",
									"maxclass": "comment",
									"text": "Samples 2 s, plays a segment (START–END). REC MODE: AUTO.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										375.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										375.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-108",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										393.0,
										34.0,
										28.0
									],
									"text": "26",
									"texton": "26",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										393.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-109",
									"maxclass": "comment",
									"text": "FREEZE B",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										392.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										392.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-110",
									"maxclass": "comment",
									"text": "Freeze · triggered",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										392.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										392.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-111",
									"maxclass": "comment",
									"text": "Samples 2 s, plays it transposed (MIDI BASE KEY). REC MODE: MANUAL.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										407.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										407.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-112",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										424.5,
										34.0,
										28.0
									],
									"text": "27",
									"texton": "27",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										424.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-113",
									"maxclass": "comment",
									"text": "PAN",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										423.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										423.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-114",
									"maxclass": "comment",
									"text": "Pan",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										423.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										423.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-115",
									"maxclass": "comment",
									"text": "Automatic panning.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										438.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										438.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-116",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										456.0,
										34.0,
										28.0
									],
									"text": "28",
									"texton": "28",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										456.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-117",
									"maxclass": "comment",
									"text": "TRIGGERED PAN",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										455.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										455.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-118",
									"maxclass": "comment",
									"text": "Pan · triggered",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										455.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										455.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-119",
									"maxclass": "comment",
									"text": "Panning that sweeps once when triggered.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										470.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										470.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-120",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										487.5,
										34.0,
										28.0
									],
									"text": "29",
									"texton": "29",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										487.5,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-121",
									"maxclass": "comment",
									"text": "DELAY VIBRATO",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										486.5,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										486.5,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-122",
									"maxclass": "comment",
									"text": "Vibrato · triggered",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										486.5,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										486.5,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-123",
									"maxclass": "comment",
									"text": "Vibrato that starts after a delay and grows.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										501.5,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										501.5,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-124",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510.0,
										519.0,
										34.0,
										28.0
									],
									"text": "30",
									"texton": "30",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510.0,
										519.0,
										34.0,
										28.0
									]
								}
							},
							{
								"box": {
									"id": "obj-125",
									"maxclass": "comment",
									"text": "PARAMETRIC EQ.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										518.0,
										170.0,
										18.0
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										518.0,
										170.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-126",
									"maxclass": "comment",
									"text": "EQ",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728.0,
										518.0,
										240.0,
										18.0
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728.0,
										518.0,
										240.0,
										18.0
									]
								}
							},
							{
								"box": {
									"id": "obj-127",
									"maxclass": "comment",
									"text": "Parametric equaliser with HPF, LPF and delay.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554.0,
										533.0,
										440.0,
										16.0
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554.0,
										533.0,
										440.0,
										16.0
									]
								}
							},
							{
								"box": {
									"id": "obj-128",
									"maxclass": "comment",
									"text": "EXTRA PROGRAMS  91–99",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20,
										562,
										600,
										26
									],
									"fontsize": 18.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										20,
										562,
										600,
										26
									]
								}
							},
							{
								"box": {
									"id": "obj-129",
									"maxclass": "comment",
									"text": "New digital effects added in this free version (2026). They are not part of the original SPX90 II. Read-only, like 1–30: edit and STORE a copy in 31–90.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20,
										590,
										960,
										20
									],
									"fontsize": 11.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										20,
										590,
										960,
										20
									]
								}
							},
							{
								"box": {
									"id": "obj-130",
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										20,
										612,
										960,
										1
									],
									"mode": 0,
									"bgcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"background": 1,
									"border": 0,
									"presentation": 1,
									"presentation_rect": [
										20,
										612,
										960,
										1
									]
								}
							},
							{
								"box": {
									"id": "obj-131",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20,
										624.0,
										34,
										28
									],
									"text": "91",
									"texton": "91",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20,
										624.0,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-132",
									"maxclass": "comment",
									"text": "REVERSE DELAY",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										623.0,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										623.0,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-133",
									"maxclass": "comment",
									"text": "Extra · delay",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238,
										623.0,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238,
										623.0,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-134",
									"maxclass": "comment",
									"text": "Plays the input backwards in segments (LENGTH), with feedback.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										638.0,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										638.0,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-135",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20,
										655.5,
										34,
										28
									],
									"text": "92",
									"texton": "92",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20,
										655.5,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-136",
									"maxclass": "comment",
									"text": "DYN FILTER",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										654.5,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										654.5,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-137",
									"maxclass": "comment",
									"text": "Extra · filter",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238,
										654.5,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238,
										654.5,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-138",
									"maxclass": "comment",
									"text": "Envelope filter (Mu-Tron III idea): the input level sweeps a resonant filter.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										669.5,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										669.5,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-139",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20,
										687.0,
										34,
										28
									],
									"text": "93",
									"texton": "93",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20,
										687.0,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-140",
									"maxclass": "comment",
									"text": "FREQ SHIFT",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										686.0,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										686.0,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-141",
									"maxclass": "comment",
									"text": "Extra · modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238,
										686.0,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238,
										686.0,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-142",
									"maxclass": "comment",
									"text": "Frequency shifter: moves every partial by the same Hz (inharmonic).",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										701.0,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										701.0,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-143",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20,
										718.5,
										34,
										28
									],
									"text": "94",
									"texton": "94",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20,
										718.5,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-144",
									"maxclass": "comment",
									"text": "RING MOD",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										717.5,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										717.5,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-145",
									"maxclass": "comment",
									"text": "Extra · modulation",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238,
										717.5,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238,
										717.5,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-146",
									"maxclass": "comment",
									"text": "Ring modulator: sum and difference tones; MIDI KEY TRACK.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										732.5,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										732.5,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-147",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										20,
										750.0,
										34,
										28
									],
									"text": "95",
									"texton": "95",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										20,
										750.0,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-148",
									"maxclass": "comment",
									"text": "SHIMMER",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										749.0,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										749.0,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-149",
									"maxclass": "comment",
									"text": "Extra · reverb",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										238,
										749.0,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										238,
										749.0,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-150",
									"maxclass": "comment",
									"text": "Reverb with an octave-up pitch shifter in its feedback loop.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										64,
										764.0,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										64,
										764.0,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-151",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510,
										624.0,
										34,
										28
									],
									"text": "96",
									"texton": "96",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510,
										624.0,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-152",
									"maxclass": "comment",
									"text": "GRAIN FREEZE",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554,
										623.0,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554,
										623.0,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-153",
									"maxclass": "comment",
									"text": "Extra · granular · triggered",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728,
										623.0,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728,
										623.0,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-154",
									"maxclass": "comment",
									"text": "Records 2 s like FREEZE A and plays it as a cloud of grains.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554,
										638.0,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554,
										638.0,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-155",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510,
										655.5,
										34,
										28
									],
									"text": "97",
									"texton": "97",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510,
										655.5,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-156",
									"maxclass": "comment",
									"text": "GRANULAR",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554,
										654.5,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554,
										654.5,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-157",
									"maxclass": "comment",
									"text": "Extra · granular",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728,
										654.5,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728,
										654.5,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-158",
									"maxclass": "comment",
									"text": "Live granulation of the input: size, density, scatter, pitch.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554,
										669.5,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554,
										669.5,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-159",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510,
										687.0,
										34,
										28
									],
									"text": "98",
									"texton": "98",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510,
										687.0,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-160",
									"maxclass": "comment",
									"text": "REVERSE IN",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554,
										686.0,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554,
										686.0,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-161",
									"maxclass": "comment",
									"text": "Extra · real time",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728,
										686.0,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728,
										686.0,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-162",
									"maxclass": "comment",
									"text": "The input played backwards in short 150 ms segments.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554,
										701.0,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554,
										701.0,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-163",
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"patching_rect": [
										510,
										718.5,
										34,
										28
									],
									"text": "99",
									"texton": "99",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 12.0,
									"fontface": 1,
									"bgcolor": [
										0.22,
										0.22,
										0.25,
										1.0
									],
									"bgoncolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.3,
										0.62,
										0.4,
										0.55
									],
									"borderoncolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"presentation": 1,
									"presentation_rect": [
										510,
										718.5,
										34,
										28
									]
								}
							},
							{
								"box": {
									"id": "obj-164",
									"maxclass": "comment",
									"text": "RESYNTH",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554,
										717.5,
										170,
										18
									],
									"fontsize": 12.0,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554,
										717.5,
										170,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-165",
									"maxclass": "comment",
									"text": "Extra · resynthesis",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										728,
										717.5,
										240,
										18
									],
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.42,
										0.8,
										0.52,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										728,
										717.5,
										240,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-166",
									"maxclass": "comment",
									"text": "Pitch + harmonic analysis → 16 oscillators (sine/tri/square/FM) + light reverb.",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										554,
										732.5,
										440,
										16
									],
									"fontsize": 10.0,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"linecount": 1,
									"presentation": 1,
									"presentation_rect": [
										554,
										732.5,
										440,
										16
									]
								}
							},
							{
								"box": {
									"id": "obj-1",
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										0,
										0,
										1000,
										800
									],
									"mode": 0,
									"bgcolor": [
										0.085,
										0.085,
										0.095,
										1.0
									],
									"background": 1,
									"presentation": 1,
									"presentation_rect": [
										0,
										0,
										1000,
										800
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-5",
										0
									],
									"destination": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-8",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-12",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-16",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-28",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-32",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-36",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-40",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-44",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-48",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-52",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-56",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-60",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-64",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-68",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-72",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-76",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-80",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-84",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-88",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-92",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-96",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-100",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-104",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-108",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-112",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-116",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-120",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-124",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-131",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-135",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-139",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-143",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-147",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-151",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-155",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-159",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-163",
										1
									],
									"destination": [
										"obj-5",
										0
									]
								}
							}
						],
						"description": "Factory program list"
					},
					"saved_object_attributes": {
						"description": "",
						"digest": "",
						"globalpatchername": "",
						"tags": ""
					}
				}
			},
			{
				"box": {
					"id": "obj-302",
					"maxclass": "newobj",
					"text": "loadmess 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						290.0,
						130.0,
						70.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-301",
					"maxclass": "newobj",
					"text": "- 70.",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						900.0,
						355.0,
						40.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-300",
					"maxclass": "newobj",
					"text": "fromsymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600.0,
						250.0,
						70.0,
						22.0
					]
				}
			},
			{
				"box": {
					"fontface": 1,
					"fontsize": 15.0,
					"id": "obj-2",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						8.0,
						1500.0,
						23.0
					],
					"text": "Yamaha SPX90 II (1987) - digital emulation for Max 8, v1.0 (30 programs + 9 EXTRA)  |  Version by Joan Bages Rubi - www.joanbages.com - 2026  |  programmed with Claude Code (Anthropic), reviewed with ChatGPT Codex (OpenAI)"
				}
			},
			{
				"box": {
					"id": "obj-3",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						30.0,
						1200.0,
						20.0
					],
					"text": "Presentation mode (Cmd+Alt+E) = the front panel and the controls. Pedal: space bar (next), b (previous), MIDI sustain pedal (CC64), Program Change = direct memory. Click the MEMORY/TRIGGER jack = pedal. MIDI IN (card 4) chooses the MIDI device; MINILAB 3 MAP shows what each MiniLab control does."
				}
			},
			{
				"box": {
					"border": 0,
					"filename": "spx90ii_panel.js",
					"id": "obj-4",
					"maxclass": "jsui",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						20.0,
						60.0,
						1087.5,
						93.75
					],
					"presentation": 1,
					"presentation_rect": [
						10.0,
						10.0,
						1200.0,
						103.5
					]
				}
			},
			{
				"box": {
					"id": "obj-6",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20.0,
						230.0,
						56.0,
						22.0
					],
					"text": "adc~ 1"
				}
			},
			{
				"box": {
					"id": "obj-7",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						110.0,
						200.0,
						42.0,
						22.0
					],
					"text": "open"
				}
			},
			{
				"box": {
					"id": "obj-10",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						110.0,
						230.0,
						77.0,
						22.0
					],
					"text": "sfplay~ 1"
				}
			},
			{
				"box": {
					"id": "obj-14",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20.0,
						265.0,
						105.0,
						22.0
					],
					"text": "selector~ 2 1"
				}
			},
			{
				"box": {
					"id": "obj-15",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 4,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal"
					],
					"patching_rect": [
						20.0,
						330.0,
						420.0,
						22.0
					],
					"text": "gen~ spx90ii"
				}
			},
			{
				"box": {
					"id": "obj-19",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						460.0,
						290.0,
						119.0,
						22.0
					],
					"text": "prepend vintage"
				}
			},
			{
				"box": {
					"id": "obj-21",
					"maxclass": "number",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						650.0,
						175.0,
						50.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-22",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						591.0,
						290.0,
						98.0,
						22.0
					],
					"text": "prepend pwin"
				}
			},
			{
				"box": {
					"id": "obj-23",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						460.0,
						255.0,
						84.0,
						22.0
					],
					"text": "loadmess 1"
				}
			},
			{
				"box": {
					"id": "obj-24",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						580.0,
						255.0,
						105.0,
						22.0
					],
					"text": "loadmess 2"
				}
			},
			{
				"box": {
					"format": 6,
					"id": "obj-27",
					"maxclass": "flonum",
					"maximum": 12.0,
					"minimum": -70.0,
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"bang"
					],
					"parameter_enable": 0,
					"patching_rect": [
						840.0,
						175.0,
						50.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						534.0,
						220.0,
						58.0,
						22.0
					],
					"fontsize": 12.0,
					"bgcolor": [
						0.1,
						0.1,
						0.11,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"tricolor": [
						0.42,
						0.8,
						0.52,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-28",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						840.0,
						395.0,
						49.0,
						22.0
					],
					"text": "dbtoa"
				}
			},
			{
				"box": {
					"id": "obj-29",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						900.0,
						360.0,
						91.0,
						22.0
					],
					"text": "loadmess 70."
				}
			},
			{
				"box": {
					"id": "obj-30",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20.0,
						425.0,
						49.0,
						22.0
					],
					"text": "*~ 1."
				}
			},
			{
				"box": {
					"id": "obj-31",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						80.0,
						425.0,
						49.0,
						22.0
					],
					"text": "*~ 1."
				}
			},
			{
				"box": {
					"id": "obj-32",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						465.0,
						70.0,
						22.0
					],
					"text": "dac~ 1 2"
				}
			},
			{
				"box": {
					"id": "obj-33",
					"maxclass": "meter~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						150.0,
						425.0,
						15.0,
						90.0
					],
					"presentation": 1,
					"presentation_rect": [
						324.0,
						254.0,
						268.0,
						10.0
					]
				}
			},
			{
				"box": {
					"id": "obj-34",
					"maxclass": "meter~",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						170.0,
						425.0,
						15.0,
						90.0
					],
					"presentation": 1,
					"presentation_rect": [
						324.0,
						268.0,
						268.0,
						10.0
					]
				}
			},
			{
				"box": {
					"id": "obj-36",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						250.0,
						465.0,
						91.0,
						22.0
					],
					"text": "route power"
				}
			},
			{
				"box": {
					"id": "obj-37",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"bang",
						""
					],
					"patching_rect": [
						250.0,
						490.0,
						63.0,
						22.0
					],
					"text": "sel 1 0"
				}
			},
			{
				"box": {
					"id": "obj-38",
					"linecount": 2,
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						250.0,
						520.0,
						55.0,
						35.0
					],
					"text": ";\rdsp start"
				}
			},
			{
				"box": {
					"id": "obj-40",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						480.0,
						365.0,
						91.0,
						22.0
					],
					"text": "peakamp~ 50"
				}
			},
			{
				"box": {
					"id": "obj-41",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"float"
					],
					"patching_rect": [
						480.0,
						430.0,
						98.0,
						22.0
					],
					"text": "snapshot~ 50"
				}
			},
			{
				"box": {
					"id": "obj-42",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"int",
						"int"
					],
					"patching_rect": [
						480.0,
						455.0,
						56.0,
						22.0
					],
					"text": "change"
				}
			},
			{
				"box": {
					"id": "obj-43",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						480.0,
						480.0,
						126.0,
						22.0
					],
					"text": "prepend frzstate"
				}
			},
			{
				"box": {
					"id": "obj-44",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"int",
						"int"
					],
					"patching_rect": [
						1000.0,
						260.0,
						56.0,
						22.0
					],
					"text": "notein"
				}
			},
			{
				"box": {
					"id": "obj-45",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1000.0,
						290.0,
						70.0,
						22.0
					],
					"text": "pack 0 0 0"
				}
			},
			{
				"box": {
					"id": "obj-46",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1000.0,
						321.0,
						98.0,
						22.0
					],
					"text": "prepend note"
				}
			},
			{
				"box": {
					"id": "obj-47",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						480.0,
						395.0,
						105.0,
						22.0
					],
					"text": "prepend level"
				}
			},
			{
				"box": {
					"id": "obj-48",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 4,
					"outlettype": [
						"int",
						"int",
						"int",
						"int"
					],
					"patching_rect": [
						620.0,
						365.0,
						40.0,
						22.0
					],
					"text": "key"
				}
			},
			{
				"box": {
					"id": "obj-49",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 3,
					"outlettype": [
						"bang",
						"bang",
						""
					],
					"patching_rect": [
						620.0,
						395.0,
						77.0,
						22.0
					],
					"text": "sel 32 98"
				}
			},
			{
				"box": {
					"id": "obj-50",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620.0,
						425.0,
						42.0,
						22.0
					],
					"text": "foot"
				}
			},
			{
				"box": {
					"id": "obj-51",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						670.0,
						425.0,
						70.0,
						22.0
					],
					"text": "footprev"
				}
			},
			{
				"box": {
					"id": "obj-52",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						770.0,
						365.0,
						70.0,
						22.0
					],
					"text": "ctlin 64"
				}
			},
			{
				"box": {
					"id": "obj-53",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						770.0,
						395.0,
						42.0,
						22.0
					],
					"text": "> 63"
				}
			},
			{
				"box": {
					"id": "obj-54",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"int",
						"int"
					],
					"patching_rect": [
						770.0,
						420.0,
						56.0,
						22.0
					],
					"text": "change"
				}
			},
			{
				"box": {
					"id": "obj-55",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"bang",
						""
					],
					"patching_rect": [
						770.0,
						445.0,
						49.0,
						22.0
					],
					"text": "sel 1"
				}
			},
			{
				"box": {
					"id": "obj-56",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"int",
						"int"
					],
					"patching_rect": [
						870.0,
						365.0,
						49.0,
						22.0
					],
					"text": "pgmin"
				}
			},
			{
				"box": {
					"id": "obj-57",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						870.0,
						417.0,
						91.0,
						22.0
					],
					"text": "prepend pgm"
				}
			},
			{
				"box": {
					"id": "obj-58",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						980.0,
						425.0,
						56.0,
						22.0
					],
					"text": "reload"
				}
			},
			{
				"box": {
					"id": "obj-59",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1055.0,
						426.0,
						300.0,
						20.0
					],
					"text": "reload = read spx90ii-memories.txt again (created on the first STORE)"
				}
			},
			{
				"box": {
					"fontface": 1,
					"id": "obj-64",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						570.0,
						1100.0,
						20.0
					],
					"text": "FACTORY ROM 1-30: 1-4 REV  5-6 EARLY REF  7 DELAY L,R  8 ECHO  9-10 FLANGE  11-12 CHORUS  13 PHASING  14 TREMOLO  15 SYMPHONIC"
				}
			},
			{
				"box": {
					"id": "obj-65",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20.0,
						599.0,
						1235.0,
						20.0
					],
					"text": "16 GATE REVERB  17 REVERSE GATE  18 ADR-NOISE GATE  19 COMPRESSOR  20 REVERB & GATE  21-24 PITCH A-D  25-26 FREEZE A/B  27 AUTO PAN  28 TRIGGERED PAN  29 DELAY VIBRATO  30 PARAMETRIC EQ."
				}
			},
			{
				"box": {
					"id": "obj-90",
					"maxclass": "newobj",
					"text": "pak 1. 0.",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						840.0,
						425.0,
						70.0,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-91",
					"maxclass": "newobj",
					"text": "expr $f1*$f2",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						840.0,
						450.0,
						85.0,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-92",
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						840.0,
						475.0,
						45.0,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-93",
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [
						840.0,
						500.0,
						45.0,
						22.0
					],
					"outlettype": [
						"signal",
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-94",
					"maxclass": "newobj",
					"text": "delay 1800",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						320.0,
						560.0,
						70.0,
						22.0
					],
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"id": "obj-95",
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						320.0,
						590.0,
						29.5,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-96",
					"maxclass": "message",
					"text": "stop",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						400.0,
						560.0,
						35.0,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-97",
					"maxclass": "message",
					"text": "0",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						445.0,
						560.0,
						29.5,
						22.0
					],
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"id": "obj-98",
					"maxclass": "comment",
					"text": "POWER: mutes only this rack (Max's DSP keeps running). On power-up the output opens after 1.8 s (the original's MUTE relay).",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						250.0,
						620.0,
						560.0,
						33.0
					]
				}
			},
			{
				"box": {
					"id": "obj-100",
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
						600.0,
						560.0,
						70.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-101",
					"maxclass": "newobj",
					"text": "if $f1 < 31250 then $f1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600.0,
						590.0,
						150.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-102",
					"maxclass": "newobj",
					"text": "prepend WARNING: SPX90II needs a sample rate of 31250 Hz or more (44100 or 48000 recommended). Current:",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600.0,
						620.0,
						560.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-103",
					"maxclass": "newobj",
					"text": "print SPX90II",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						600.0,
						650.0,
						85.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-201",
					"maxclass": "comment",
					"text": "SPX90 II for Max  —  the Yamaha SPX90 II (1987), rebuilt with AI",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						700.0,
						400.0,
						26.0
					],
					"fontsize": 17.0,
					"fontface": 1,
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"linecount": 1,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						14.0,
						120.0,
						620.0,
						26.0
					]
				}
			},
			{
				"box": {
					"id": "obj-202",
					"maxclass": "comment",
					"text": "v1.0  ·  Joan Bagés Rubí  ·  www.joanbages.com  ·  2026  ·  GPL-3.0  ·  Claude Code + ChatGPT Codex",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						730.0,
						400.0,
						20.0
					],
					"fontsize": 11.0,
					"fontface": 0,
					"textcolor": [
						0.8,
						0.8,
						0.82,
						1.0
					],
					"linecount": 1,
					"textjustification": 2,
					"presentation": 1,
					"presentation_rect": [
						640.0,
						125.0,
						566.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-205",
					"maxclass": "comment",
					"text": "1   INPUT",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						840.0,
						250.0,
						20.0
					],
					"fontsize": 12.5,
					"fontface": 1,
					"textcolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"linecount": 1,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						22.0,
						170.0,
						268.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-207",
					"maxclass": "comment",
					"text": "2   OUTPUT",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						865.0,
						250.0,
						20.0
					],
					"fontsize": 12.5,
					"fontface": 1,
					"textcolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"linecount": 1,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						324.0,
						170.0,
						268.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-209",
					"maxclass": "comment",
					"text": "3   SERVICE",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						890.0,
						250.0,
						20.0
					],
					"fontsize": 12.5,
					"fontface": 1,
					"textcolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"linecount": 1,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						626.0,
						170.0,
						268.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-211",
					"maxclass": "comment",
					"text": "4   PEDAL  ·  MIDI  ·  MEMORIES",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						915.0,
						250.0,
						20.0
					],
					"fontsize": 12.5,
					"fontface": 1,
					"textcolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"linecount": 1,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						928.0,
						170.0,
						268.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-212",
					"maxclass": "tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"int",
						"",
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						290.0,
						160.0,
						120.0,
						24.0
					],
					"tabs": [
						"MIC",
						"FILE"
					],
					"fontsize": 11.0,
					"fontface": 1,
					"rounded": 6.0,
					"bgcolor": [
						0.145,
						0.145,
						0.16,
						1.0
					],
					"tabcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"htabcolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"colorselectedtext": 0,
					"presentation": 1,
					"presentation_rect": [
						22.0,
						198.0,
						268.0,
						26.0
					],
					"multiline": 0
				}
			},
			{
				"box": {
					"id": "obj-213",
					"maxclass": "newobj",
					"text": "+ 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						290.0,
						190.0,
						32.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-214",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						110.0,
						120.0,
						90.0,
						24.0
					],
					"text": "OPEN FILE…",
					"texton": "OPEN FILE…",
					"mode": 0,
					"rounded": 6.0,
					"fontsize": 11.0,
					"fontface": 1,
					"bgcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"bgoncolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.35,
						0.35,
						0.38,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						22.0,
						234.0,
						126.0,
						26.0
					]
				}
			},
			{
				"box": {
					"id": "obj-215",
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						110.0,
						150.0,
						24.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-216",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						160.0,
						175.0,
						50.0,
						24.0
					],
					"text": "PLAY",
					"texton": "STOP",
					"mode": 1,
					"rounded": 6.0,
					"fontsize": 11.0,
					"fontface": 1,
					"bgcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"bgoncolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.35,
						0.35,
						0.38,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						156.0,
						234.0,
						64.0,
						26.0
					]
				}
			},
			{
				"box": {
					"id": "obj-217",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						215.0,
						150.0,
						50.0,
						24.0
					],
					"text": "LOOP",
					"texton": "LOOP",
					"mode": 1,
					"rounded": 6.0,
					"fontsize": 11.0,
					"fontface": 1,
					"bgcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"bgoncolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.35,
						0.35,
						0.38,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						226.0,
						234.0,
						64.0,
						26.0
					]
				}
			},
			{
				"box": {
					"id": "obj-218",
					"maxclass": "newobj",
					"text": "prepend loop",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						215.0,
						178.0,
						80.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-219",
					"maxclass": "comment",
					"text": "MIC = audio input 1 (mono, like the original).\nFILE: open a sound file, then PLAY (LOOP repeats it).",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						960.0,
						260.0,
						36.0
					],
					"fontsize": 10.5,
					"fontface": 0,
					"textcolor": [
						0.62,
						0.62,
						0.65,
						1.0
					],
					"linecount": 2,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						22.0,
						268.0,
						268.0,
						36.0
					]
				}
			},
			{
				"box": {
					"id": "obj-220",
					"maxclass": "comment",
					"text": "LEVEL (dB)",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						1000.0,
						90.0,
						20.0
					],
					"fontsize": 10.5,
					"fontface": 0,
					"textcolor": [
						0.62,
						0.62,
						0.65,
						1.0
					],
					"linecount": 1,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						324.0,
						198.0,
						90.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-221",
					"maxclass": "slider",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						900.0,
						330.0,
						120.0,
						20.0
					],
					"floatoutput": 1,
					"size": 82.0,
					"orientation": 1,
					"bgcolor": [
						0.1,
						0.1,
						0.11,
						1.0
					],
					"knobcolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"elementcolor": [
						0.25,
						0.25,
						0.28,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						324.0,
						220.0,
						200.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-222",
					"maxclass": "comment",
					"text": "Final level after the rack (−70 to +12 dB).  Meters: L / R.",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						1030.0,
						260.0,
						20.0
					],
					"fontsize": 10.5,
					"fontface": 0,
					"textcolor": [
						0.62,
						0.62,
						0.65,
						1.0
					],
					"linecount": 1,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						324.0,
						282.0,
						268.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-223",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						460.0,
						225.0,
						110.0,
						24.0
					],
					"text": "VINTAGE  OFF",
					"texton": "VINTAGE  ON",
					"mode": 1,
					"rounded": 6.0,
					"fontsize": 11.0,
					"fontface": 1,
					"bgcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"bgoncolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.35,
						0.35,
						0.38,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						626.0,
						198.0,
						268.0,
						26.0
					]
				}
			},
			{
				"box": {
					"id": "obj-224",
					"maxclass": "comment",
					"text": "Pitch window (samples)",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						1060.0,
						160.0,
						20.0
					],
					"fontsize": 10.5,
					"fontface": 0,
					"textcolor": [
						0.62,
						0.62,
						0.65,
						1.0
					],
					"linecount": 1,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						626.0,
						236.0,
						160.0,
						20.0
					]
				}
			},
			{
				"box": {
					"id": "obj-225",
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
						600.0,
						225.0,
						80.0,
						22.0
					],
					"items": [
						"256",
						",",
						"512",
						",",
						"1024",
						",",
						"2048",
						",",
						"4096"
					],
					"fontsize": 11.0,
					"bgcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"arrow": 1,
					"presentation": 1,
					"presentation_rect": [
						794.0,
						234.0,
						100.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-226",
					"maxclass": "comment",
					"text": "VINTAGE = 16-bit converters + the 1987 pre/de-emphasis.\nPitch window: larger = smoother, more latency.",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						1090.0,
						260.0,
						36.0
					],
					"fontsize": 10.5,
					"fontface": 0,
					"textcolor": [
						0.62,
						0.62,
						0.65,
						1.0
					],
					"linecount": 2,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						626.0,
						268.0,
						268.0,
						36.0
					]
				}
			},
			{
				"box": {
					"id": "obj-227",
					"maxclass": "comment",
					"text": "SPACE = foot switch (next memory)  ·  B = previous\nMIDI: CC64 = foot switch  ·  Prog. Change (UTILITY)\nnotes = trigger / transpose · MiniLab 3: see MAP",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						1130.0,
						280.0,
						52.0
					],
					"fontsize": 10.5,
					"fontface": 0,
					"textcolor": [
						0.62,
						0.62,
						0.65,
						1.0
					],
					"linecount": 3,
					"textjustification": 0,
					"presentation": 1,
					"presentation_rect": [
						928.0,
						224.0,
						268.0,
						52.0
					]
				}
			},
			{
				"box": {
					"id": "obj-228",
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						980.0,
						370.0,
						130.0,
						24.0
					],
					"text": "RELOAD MEMORIES",
					"texton": "RELOAD MEMORIES",
					"mode": 0,
					"rounded": 6.0,
					"fontsize": 11.0,
					"fontface": 1,
					"bgcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"bgoncolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.35,
						0.35,
						0.38,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						1066.0,
						310.0,
						130.0,
						26.0
					]
				}
			},
			{
				"box": {
					"id": "obj-229",
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						980.0,
						400.0,
						24.0,
						22.0
					]
				}
			},
			{
				"box": {
					"id": "obj-262",
					"maxclass": "comment",
					"text": "User memories are saved in spx90ii-memories.txt, next to this patch.   Full manual: docs/MANUAL.md",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						1560.0,
						700.0,
						18.0
					],
					"fontsize": 10.0,
					"fontface": 0,
					"textcolor": [
						0.62,
						0.62,
						0.65,
						1.0
					],
					"linecount": 1,
					"textjustification": 2,
					"presentation": 1,
					"presentation_rect": [
						262.0,
						359.0,
						946.0,
						18.0
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "MIDI IN",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1150,
						170,
						60,
						20
					],
					"fontsize": 10.5,
					"fontface": 1,
					"textcolor": [
						0.62,
						0.62,
						0.65,
						1.0
					],
					"presentation": 1,
					"presentation_rect": [
						928.0,
						198.0,
						52.0,
						20.0
					],
					"id": "obj-449"
				}
			},
			{
				"box": {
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
						1150,
						260,
						200,
						22
					],
					"items": [
						"all"
					],
					"fontsize": 11.0,
					"bgcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"arrow": 1,
					"id": "obj-450",
					"presentation": 1,
					"presentation_rect": [
						982.0,
						196.0,
						146.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1360,
						200,
						62,
						22
					],
					"text": "REFRESH",
					"texton": "REFRESH",
					"mode": 0,
					"rounded": 6.0,
					"fontsize": 10.0,
					"fontface": 1,
					"bgcolor": [
						0.22,
						0.22,
						0.25,
						1.0
					],
					"bgoncolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.35,
						0.35,
						0.38,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"id": "obj-451",
					"presentation": 1,
					"presentation_rect": [
						1134.0,
						196.0,
						62.0,
						22.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1150,
						200,
						60,
						22
					],
					"id": "obj-452",
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b b",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						1150,
						230,
						40,
						22
					],
					"id": "obj-453",
					"outlettype": [
						"bang",
						"bang"
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiinfo",
					"numinlets": 2,
					"numoutlets": 2,
					"patching_rect": [
						1200,
						230,
						60,
						22
					],
					"id": "obj-454",
					"outlettype": [
						"",
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "insert 0 all, set 0",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1270,
						230,
						110,
						22
					],
					"id": "obj-455"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "tosymbol",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1150,
						290,
						60,
						22
					],
					"id": "obj-456",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend port",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1150,
						320,
						80,
						22
					],
					"id": "obj-457",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "ctlin",
					"numinlets": 1,
					"numoutlets": 3,
					"patching_rect": [
						1150,
						360,
						45,
						22
					],
					"id": "obj-458",
					"outlettype": [
						"int",
						"int",
						"int"
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "pack 0 0 0",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [
						1150,
						390,
						70,
						22
					],
					"id": "obj-459",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cc",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1150,
						420,
						70,
						22
					],
					"id": "obj-460",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "r spx_vol",
					"numinlets": 0,
					"numoutlets": 1,
					"patching_rect": [
						1040,
						300,
						70,
						22
					],
					"id": "obj-461",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1250,
						470,
						140,
						24
					],
					"text": "MINILAB 3 MAP…",
					"texton": "MINILAB 3 MAP…",
					"mode": 0,
					"rounded": 6.0,
					"fontsize": 11.0,
					"fontface": 1,
					"bgcolor": [
						0.3,
						0.62,
						0.4,
						1.0
					],
					"bgoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"borderoncolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"id": "obj-462",
					"presentation": 1,
					"presentation_rect": [
						928.0,
						278.0,
						130.0,
						24.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1250,
						500,
						24,
						22
					],
					"id": "obj-463",
					"outlettype": [
						"bang"
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "open",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1250,
						530,
						40,
						22
					],
					"id": "obj-464"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "pcontrol",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						1250,
						560,
						60,
						22
					],
					"id": "obj-465",
					"outlettype": [
						""
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p minilab3",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1250,
						590,
						80,
						22
					],
					"id": "obj-466",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 5,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							100.0,
							80.0,
							1215.0,
							578.0
						],
						"openinpresentation": 1,
						"bgcolor": [
							0.085,
							0.085,
							0.095,
							1.0
						],
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridsize": [
							15.0,
							15.0
						],
						"toolbarvisible": 0,
						"statusbarvisible": 2,
						"description": "MiniLab 3 map",
						"boxes": [
							{
								"box": {
									"maxclass": "comment",
									"text": "ARTURIA MINILAB 3   →   SPX90II",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 16,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 0,
									"id": "ml-1",
									"ignoreclick": 1,
									"patching_rect": [
										20,
										12,
										760,
										24
									],
									"presentation": 1,
									"presentation_rect": [
										20,
										12,
										760,
										24
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "Factory program “Arturia”. Choose the MiniLab in MIDI IN (rack, card 4). Yellow = what each control does in this rack. The drawing moves with the real controls.",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"textjustification": 0,
									"id": "ml-2",
									"ignoreclick": 1,
									"patching_rect": [
										20,
										38,
										760,
										20
									],
									"presentation": 1,
									"presentation_rect": [
										20,
										38,
										760,
										20
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "Shift",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.1,
										0.1,
										0.1,
										1.0
									],
									"textjustification": 1,
									"id": "ml-5",
									"ignoreclick": 1,
									"patching_rect": [
										77.8,
										101.0,
										40.8,
										16
									],
									"presentation": 1,
									"presentation_rect": [
										77.8,
										101.0,
										40.8,
										16
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "Hold",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.1,
										0.1,
										0.1,
										1.0
									],
									"textjustification": 1,
									"id": "ml-7",
									"ignoreclick": 1,
									"patching_rect": [
										125.4,
										101.0,
										40.8,
										16
									],
									"presentation": 1,
									"presentation_rect": [
										125.4,
										101.0,
										40.8,
										16
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "Oct-",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.1,
										0.1,
										0.1,
										1.0
									],
									"textjustification": 1,
									"id": "ml-9",
									"ignoreclick": 1,
									"patching_rect": [
										77.8,
										133.6,
										40.8,
										16
									],
									"presentation": 1,
									"presentation_rect": [
										77.8,
										133.6,
										40.8,
										16
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "Oct+",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.1,
										0.1,
										0.1,
										1.0
									],
									"textjustification": 1,
									"id": "ml-11",
									"ignoreclick": 1,
									"patching_rect": [
										125.4,
										133.6,
										40.8,
										16
									],
									"presentation": 1,
									"presentation_rect": [
										125.4,
										133.6,
										40.8,
										16
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "–",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.5,
										0.5,
										0.5,
										1.0
									],
									"textjustification": 1,
									"id": "ml-13",
									"ignoreclick": 1,
									"patching_rect": [
										75.8,
										226.0,
										42.0,
										16
									],
									"presentation": 1,
									"presentation_rect": [
										75.8,
										226.0,
										42.0,
										16
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "VALUE",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7.5,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-15",
									"ignoreclick": 1,
									"patching_rect": [
										122.80000000000001,
										304.0,
										46.0,
										14
									],
									"presentation": 1,
									"presentation_rect": [
										122.80000000000001,
										304.0,
										46.0,
										14
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "pitch  mod",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7.5,
									"fontface": 0,
									"textcolor": [
										0.6,
										0.6,
										0.62,
										1.0
									],
									"textjustification": 0,
									"id": "ml-16",
									"ignoreclick": 1,
									"patching_rect": [
										75.80000000000001,
										315.36,
										60,
										14
									],
									"presentation": 1,
									"presentation_rect": [
										75.80000000000001,
										315.36,
										60,
										14
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "turn\nMEMORY ▲▼\nclick\nRECALL",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8.5,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.8,
										1.0,
										1.0
									],
									"textjustification": 1,
									"id": "ml-18",
									"ignoreclick": 1,
									"linecount": 4,
									"patching_rect": [
										179.8,
										82.2,
										79.0,
										62
									],
									"presentation": 1,
									"presentation_rect": [
										179.8,
										82.2,
										79.0,
										62
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "Shift+turn DATA\nShift+click PARAM",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7.5,
									"fontface": 0,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-20",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										175.8,
										204.04000000000002,
										87.0,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										175.8,
										204.04000000000002,
										87.0,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "1",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 0,
									"id": "ml-22",
									"ignoreclick": 1,
									"patching_rect": [
										249.20000000000005,
										83.96000000000001,
										12,
										12
									],
									"presentation": 1,
									"presentation_rect": [
										249.20000000000005,
										83.96000000000001,
										12,
										12
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM 1",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-23",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										251.20000000000005,
										129.96,
										68,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										251.20000000000005,
										129.96,
										68,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "2",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 0,
									"id": "ml-25",
									"ignoreclick": 1,
									"patching_rect": [
										317.20000000000005,
										83.96000000000001,
										12,
										12
									],
									"presentation": 1,
									"presentation_rect": [
										317.20000000000005,
										83.96000000000001,
										12,
										12
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM 2",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-26",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										319.20000000000005,
										129.96,
										68,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										319.20000000000005,
										129.96,
										68,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "3",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 0,
									"id": "ml-28",
									"ignoreclick": 1,
									"patching_rect": [
										385.20000000000005,
										83.96000000000001,
										12,
										12
									],
									"presentation": 1,
									"presentation_rect": [
										385.20000000000005,
										83.96000000000001,
										12,
										12
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM 3",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-29",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										387.20000000000005,
										129.96,
										68,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										387.20000000000005,
										129.96,
										68,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "4",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 0,
									"id": "ml-31",
									"ignoreclick": 1,
									"patching_rect": [
										453.20000000000005,
										83.96000000000001,
										12,
										12
									],
									"presentation": 1,
									"presentation_rect": [
										453.20000000000005,
										83.96000000000001,
										12,
										12
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM 4",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-32",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										455.20000000000005,
										129.96,
										68,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										455.20000000000005,
										129.96,
										68,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "5",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 0,
									"id": "ml-34",
									"ignoreclick": 1,
									"patching_rect": [
										249.20000000000005,
										154.0,
										12,
										12
									],
									"presentation": 1,
									"presentation_rect": [
										249.20000000000005,
										154.0,
										12,
										12
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM 5",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-35",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										251.20000000000005,
										200.0,
										68,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										251.20000000000005,
										200.0,
										68,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "6",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 0,
									"id": "ml-37",
									"ignoreclick": 1,
									"patching_rect": [
										317.20000000000005,
										154.0,
										12,
										12
									],
									"presentation": 1,
									"presentation_rect": [
										317.20000000000005,
										154.0,
										12,
										12
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM 6",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-38",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										319.20000000000005,
										200.0,
										68,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										319.20000000000005,
										200.0,
										68,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "7",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 0,
									"id": "ml-40",
									"ignoreclick": 1,
									"patching_rect": [
										385.20000000000005,
										154.0,
										12,
										12
									],
									"presentation": 1,
									"presentation_rect": [
										385.20000000000005,
										154.0,
										12,
										12
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM 7",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-41",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										387.20000000000005,
										200.0,
										68,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										387.20000000000005,
										200.0,
										68,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "8",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 0,
									"id": "ml-43",
									"ignoreclick": 1,
									"patching_rect": [
										453.20000000000005,
										154.0,
										12,
										12
									],
									"presentation": 1,
									"presentation_rect": [
										453.20000000000005,
										154.0,
										12,
										12
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM 8",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-44",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										455.20000000000005,
										200.0,
										68,
										28
									],
									"presentation": 1,
									"presentation_rect": [
										455.20000000000005,
										200.0,
										68,
										28
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "INPUT",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7.5,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-46",
									"ignoreclick": 1,
									"patching_rect": [
										521.0,
										197.96,
										52,
										14
									],
									"presentation": 1,
									"presentation_rect": [
										521.0,
										197.96,
										52,
										14
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "BALANCE",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7.5,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-48",
									"ignoreclick": 1,
									"patching_rect": [
										568.6,
										197.96,
										52,
										14
									],
									"presentation": 1,
									"presentation_rect": [
										568.6,
										197.96,
										52,
										14
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "OUT LVL",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7.5,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-50",
									"ignoreclick": 1,
									"patching_rect": [
										617.5600000000001,
										197.96,
										52,
										14
									],
									"presentation": 1,
									"presentation_rect": [
										617.5600000000001,
										197.96,
										52,
										14
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "VOLUME",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7.5,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-52",
									"ignoreclick": 1,
									"patching_rect": [
										665.1600000000001,
										197.96,
										52,
										14
									],
									"presentation": 1,
									"presentation_rect": [
										665.1600000000001,
										197.96,
										52,
										14
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PARAM-\nETER",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 1,
									"id": "ml-54",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										194.4,
										241.3,
										48.3,
										30
									],
									"presentation": 1,
									"presentation_rect": [
										194.4,
										241.3,
										48.3,
										30
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "1",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 0,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 1,
									"id": "ml-55",
									"ignoreclick": 1,
									"patching_rect": [
										206.56,
										282.96000000000004,
										24,
										13
									],
									"presentation": 1,
									"presentation_rect": [
										206.56,
										282.96000000000004,
										24,
										13
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "DATA\n▼",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 1,
									"id": "ml-57",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										261.0,
										241.3,
										48.3,
										30
									],
									"presentation": 1,
									"presentation_rect": [
										261.0,
										241.3,
										48.3,
										30
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "2",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 0,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 1,
									"id": "ml-58",
									"ignoreclick": 1,
									"patching_rect": [
										273.20000000000005,
										282.96000000000004,
										24,
										13
									],
									"presentation": 1,
									"presentation_rect": [
										273.20000000000005,
										282.96000000000004,
										24,
										13
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "DATA\n▲",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 1,
									"id": "ml-60",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										327.7,
										241.3,
										48.3,
										30
									],
									"presentation": 1,
									"presentation_rect": [
										327.7,
										241.3,
										48.3,
										30
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "3",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 0,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 1,
									"id": "ml-61",
									"ignoreclick": 1,
									"patching_rect": [
										339.84000000000003,
										282.96000000000004,
										24,
										13
									],
									"presentation": 1,
									"presentation_rect": [
										339.84000000000003,
										282.96000000000004,
										24,
										13
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "LOOP\nfreeze",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 1,
									"id": "ml-63",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										394.3,
										241.3,
										48.3,
										30
									],
									"presentation": 1,
									"presentation_rect": [
										394.3,
										241.3,
										48.3,
										30
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "4",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 0,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 1,
									"id": "ml-64",
									"ignoreclick": 1,
									"patching_rect": [
										406.48,
										282.96000000000004,
										24,
										13
									],
									"presentation": 1,
									"presentation_rect": [
										406.48,
										282.96000000000004,
										24,
										13
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "STOP\nfreeze",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 1,
									"id": "ml-66",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										461.0,
										241.3,
										48.3,
										30
									],
									"presentation": 1,
									"presentation_rect": [
										461.0,
										241.3,
										48.3,
										30
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "5",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 0,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 1,
									"id": "ml-67",
									"ignoreclick": 1,
									"patching_rect": [
										473.12000000000006,
										282.96000000000004,
										24,
										13
									],
									"presentation": 1,
									"presentation_rect": [
										473.12000000000006,
										282.96000000000004,
										24,
										13
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "PLAY\nfreeze",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 1,
									"id": "ml-69",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										529.0,
										241.3,
										48.3,
										30
									],
									"presentation": 1,
									"presentation_rect": [
										529.0,
										241.3,
										48.3,
										30
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "6",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 0,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 1,
									"id": "ml-70",
									"ignoreclick": 1,
									"patching_rect": [
										541.12,
										282.96000000000004,
										24,
										13
									],
									"presentation": 1,
									"presentation_rect": [
										541.12,
										282.96000000000004,
										24,
										13
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "REC\nfreeze",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 1,
									"id": "ml-72",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										597.0,
										241.3,
										48.3,
										30
									],
									"presentation": 1,
									"presentation_rect": [
										597.0,
										241.3,
										48.3,
										30
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "7",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 0,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 1,
									"id": "ml-73",
									"ignoreclick": 1,
									"patching_rect": [
										609.12,
										282.96000000000004,
										24,
										13
									],
									"presentation": 1,
									"presentation_rect": [
										609.12,
										282.96000000000004,
										24,
										13
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "BYPASS",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textjustification": 1,
									"id": "ml-75",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										665.0,
										241.3,
										48.3,
										30
									],
									"presentation": 1,
									"presentation_rect": [
										665.0,
										241.3,
										48.3,
										30
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "8",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 7,
									"fontface": 0,
									"textcolor": [
										0.55,
										0.55,
										0.58,
										1.0
									],
									"textjustification": 1,
									"id": "ml-76",
									"ignoreclick": 1,
									"patching_rect": [
										677.12,
										282.96000000000004,
										24,
										13
									],
									"presentation": 1,
									"presentation_rect": [
										677.12,
										282.96000000000004,
										24,
										13
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "KEYS  →  BASE KEY (PITCH CHANGE, FREEZE B, GRAIN FREEZE, GRANULAR)\nKEY TRACK (RING MOD)  ·  MIDI TRG (gates, compressor, triggered pan…)",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 8.5,
									"fontface": 1,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"textjustification": 1,
									"id": "ml-102",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										107.6,
										444.8,
										576.2,
										34
									],
									"presentation": 1,
									"presentation_rect": [
										107.6,
										444.8,
										576.2,
										34
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "WHAT EACH CONTROL DOES\n\nKNOBS 1-8 — the parameters of the program on the LCD, in their order (RECORD, OVER DUB and PLAY are skipped). The LCD jumps to the parameter you turn; the yellow names follow the program.\n\nFADERS — 1 INPUT · 2 BALANCE · 3 OUT LEVEL · 4 VOLUME (final level, −70…+12 dB).\n\nMAIN ENCODER — turn = MEMORY ▲▼ (the number blinks) · click = RECALL.\nSHIFT + ENCODER — turn = DATA ▲▼ · click = PARAMETER.\n\nMOD STRIP — the value of the parameter on the LCD (or BALANCE / OUT LVL).\nPITCH STRIP — not used.\n\nPADS 1-3 — PARAMETER · DATA ▼ · DATA ▲ (same as the rack keys).\nPADS 4-7 — FREEZE A/B: LOOP on/off · STOP · PLAY · REC.\n   REC: 1st press = REC READY, 2nd press = record now (AUTO: the sound starts it). REC also works in GRAIN FREEZE.\nPAD 8 — BYPASS.\n\nSUSTAIN PEDAL (CC64) — foot switch: next memory, trigger with FOOT TRIGGER on, or next preset (PRESETS window).\n\nPads: notes 36-43 on channel 10 (factory) or CC 102-109. Saved knob/fader moves change the memory only after STORE.\n\nThe drawing follows the MiniLab: knobs, faders and the mod strip move, pads and the encoder light up, pressed keys turn yellow (two octaves shown).",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.85,
										0.85,
										0.87,
										1.0
									],
									"textjustification": 0,
									"id": "ml-104",
									"ignoreclick": 1,
									"linecount": 32,
									"patching_rect": [
										800,
										64,
										395,
										470
									],
									"presentation": 1,
									"presentation_rect": [
										800,
										64,
										395,
										470
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "LAST MIDI MESSAGE",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 10,
									"fontface": 1,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"textjustification": 0,
									"id": "ml-105",
									"ignoreclick": 1,
									"patching_rect": [
										20,
										538,
										130,
										20
									],
									"presentation": 1,
									"presentation_rect": [
										20,
										538,
										130,
										20
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "(move a control of the MiniLab)",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"fontsize": 11,
									"bgcolor": [
										0.13,
										0.13,
										0.15,
										1.0
									],
									"textcolor": [
										0.55,
										0.8,
										1.0,
										1.0
									],
									"id": "ml-mon",
									"ignoreclick": 1,
									"patching_rect": [
										150,
										536,
										1045,
										22
									],
									"presentation": 1,
									"presentation_rect": [
										150,
										536,
										1045,
										22
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.06,
										0.06,
										0.07,
										0.92
									],
									"rounded": 6,
									"id": "ml-103",
									"patching_rect": [
										103.6,
										441.8,
										584.2,
										38
									],
									"presentation": 1,
									"presentation_rect": [
										103.6,
										441.8,
										584.2,
										38
									]
								}
							},
							{
								"box": {
									"maxclass": "dial",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"parameter_enable": 0,
									"size": 128.0,
									"degrees": 270,
									"thickness": 80.0,
									"mode": 0,
									"ignoreclick": 1,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"outlinecolor": [
										0.5,
										0.5,
										0.53,
										1.0
									],
									"needlecolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"vtracking": 1,
									"id": "ml-42",
									"varname": "ml_kn8",
									"patching_rect": [
										473.20000000000005,
										167.0,
										32,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										473.20000000000005,
										167.0,
										32,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "dial",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"parameter_enable": 0,
									"size": 128.0,
									"degrees": 270,
									"thickness": 80.0,
									"mode": 0,
									"ignoreclick": 1,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"outlinecolor": [
										0.5,
										0.5,
										0.53,
										1.0
									],
									"needlecolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"vtracking": 1,
									"id": "ml-39",
									"varname": "ml_kn7",
									"patching_rect": [
										405.20000000000005,
										167.0,
										32,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										405.20000000000005,
										167.0,
										32,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "dial",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"parameter_enable": 0,
									"size": 128.0,
									"degrees": 270,
									"thickness": 80.0,
									"mode": 0,
									"ignoreclick": 1,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"outlinecolor": [
										0.5,
										0.5,
										0.53,
										1.0
									],
									"needlecolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"vtracking": 1,
									"id": "ml-36",
									"varname": "ml_kn6",
									"patching_rect": [
										337.20000000000005,
										167.0,
										32,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										337.20000000000005,
										167.0,
										32,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "dial",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"parameter_enable": 0,
									"size": 128.0,
									"degrees": 270,
									"thickness": 80.0,
									"mode": 0,
									"ignoreclick": 1,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"outlinecolor": [
										0.5,
										0.5,
										0.53,
										1.0
									],
									"needlecolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"vtracking": 1,
									"id": "ml-33",
									"varname": "ml_kn5",
									"patching_rect": [
										269.20000000000005,
										167.0,
										32,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										269.20000000000005,
										167.0,
										32,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "dial",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"parameter_enable": 0,
									"size": 128.0,
									"degrees": 270,
									"thickness": 80.0,
									"mode": 0,
									"ignoreclick": 1,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"outlinecolor": [
										0.5,
										0.5,
										0.53,
										1.0
									],
									"needlecolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"vtracking": 1,
									"id": "ml-30",
									"varname": "ml_kn4",
									"patching_rect": [
										473.20000000000005,
										96.96000000000001,
										32,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										473.20000000000005,
										96.96000000000001,
										32,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "dial",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"parameter_enable": 0,
									"size": 128.0,
									"degrees": 270,
									"thickness": 80.0,
									"mode": 0,
									"ignoreclick": 1,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"outlinecolor": [
										0.5,
										0.5,
										0.53,
										1.0
									],
									"needlecolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"vtracking": 1,
									"id": "ml-27",
									"varname": "ml_kn3",
									"patching_rect": [
										405.20000000000005,
										96.96000000000001,
										32,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										405.20000000000005,
										96.96000000000001,
										32,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "dial",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"parameter_enable": 0,
									"size": 128.0,
									"degrees": 270,
									"thickness": 80.0,
									"mode": 0,
									"ignoreclick": 1,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"outlinecolor": [
										0.5,
										0.5,
										0.53,
										1.0
									],
									"needlecolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"vtracking": 1,
									"id": "ml-24",
									"varname": "ml_kn2",
									"patching_rect": [
										337.20000000000005,
										96.96000000000001,
										32,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										337.20000000000005,
										96.96000000000001,
										32,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "dial",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"float"
									],
									"parameter_enable": 0,
									"size": 128.0,
									"degrees": 270,
									"thickness": 80.0,
									"mode": 0,
									"ignoreclick": 1,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"outlinecolor": [
										0.5,
										0.5,
										0.53,
										1.0
									],
									"needlecolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"vtracking": 1,
									"id": "ml-21",
									"varname": "ml_kn1",
									"patching_rect": [
										269.20000000000005,
										96.96000000000001,
										32,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										269.20000000000005,
										96.96000000000001,
										32,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.14,
										0.14,
										0.16,
										1.0
									],
									"rounded": 0,
									"id": "ml-19",
									"border": 1,
									"bordercolor": [
										0.45,
										0.45,
										0.48,
										1.0
									],
									"varname": "ml_enc",
									"shape": 1,
									"patching_rect": [
										201.56,
										168.04000000000002,
										34,
										34
									],
									"presentation": 1,
									"presentation_rect": [
										201.56,
										168.04000000000002,
										34,
										34
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.62,
										0.62,
										0.64,
										1.0
									],
									"rounded": 4,
									"id": "ml-4",
									"patching_rect": [
										77.8,
										98.0,
										40.8,
										21.8
									],
									"presentation": 1,
									"presentation_rect": [
										77.8,
										98.0,
										40.8,
										21.8
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.62,
										0.62,
										0.64,
										1.0
									],
									"rounded": 4,
									"id": "ml-6",
									"patching_rect": [
										125.4,
										98.0,
										40.8,
										21.8
									],
									"presentation": 1,
									"presentation_rect": [
										125.4,
										98.0,
										40.8,
										21.8
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.62,
										0.62,
										0.64,
										1.0
									],
									"rounded": 4,
									"id": "ml-8",
									"patching_rect": [
										77.8,
										130.6,
										40.8,
										21.8
									],
									"presentation": 1,
									"presentation_rect": [
										77.8,
										130.6,
										40.8,
										21.8
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.62,
										0.62,
										0.64,
										1.0
									],
									"rounded": 4,
									"id": "ml-10",
									"patching_rect": [
										125.4,
										130.6,
										40.8,
										21.8
									],
									"presentation": 1,
									"presentation_rect": [
										125.4,
										130.6,
										40.8,
										21.8
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.16,
										0.16,
										0.18,
										1.0
									],
									"rounded": 4,
									"id": "ml-12",
									"border": 1,
									"bordercolor": [
										0.3,
										0.3,
										0.33,
										1.0
									],
									"patching_rect": [
										79.8,
										166.0,
										34.0,
										136.0
									],
									"presentation": 1,
									"presentation_rect": [
										79.8,
										166.0,
										34.0,
										136.0
									]
								}
							},
							{
								"box": {
									"maxclass": "slider",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"parameter_enable": 0,
									"size": 128.0,
									"orientation": 2,
									"ignoreclick": 1,
									"bgcolor": [
										0.02,
										0.02,
										0.02,
										1.0
									],
									"knobcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"elementcolor": [
										0.2,
										0.2,
										0.22,
										1.0
									],
									"thickness": 40.0,
									"id": "ml-14",
									"varname": "ml_mod",
									"patching_rect": [
										128.8,
										166.0,
										34.0,
										136.0
									],
									"presentation": 1,
									"presentation_rect": [
										128.8,
										166.0,
										34.0,
										136.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.01,
										0.01,
										0.02,
										1.0
									],
									"rounded": 4,
									"id": "ml-17",
									"border": 1,
									"bordercolor": [
										0.25,
										0.25,
										0.28,
										1.0
									],
									"patching_rect": [
										177.8,
										76.2,
										83.0,
										142.8
									],
									"presentation": 1,
									"presentation_rect": [
										177.8,
										76.2,
										83.0,
										142.8
									]
								}
							},
							{
								"box": {
									"maxclass": "slider",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"parameter_enable": 0,
									"size": 128.0,
									"orientation": 2,
									"ignoreclick": 1,
									"bgcolor": [
										0.02,
										0.02,
										0.02,
										1.0
									],
									"knobcolor": [
										0.82,
										0.82,
										0.84,
										1.0
									],
									"elementcolor": [
										0.2,
										0.2,
										0.22,
										1.0
									],
									"thickness": 40.0,
									"id": "ml-45",
									"varname": "ml_fd1",
									"patching_rect": [
										537.5,
										103.4,
										19.0,
										92.5
									],
									"presentation": 1,
									"presentation_rect": [
										537.5,
										103.4,
										19.0,
										92.5
									]
								}
							},
							{
								"box": {
									"maxclass": "slider",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"parameter_enable": 0,
									"size": 128.0,
									"orientation": 2,
									"ignoreclick": 1,
									"bgcolor": [
										0.02,
										0.02,
										0.02,
										1.0
									],
									"knobcolor": [
										0.82,
										0.82,
										0.84,
										1.0
									],
									"elementcolor": [
										0.2,
										0.2,
										0.22,
										1.0
									],
									"thickness": 40.0,
									"id": "ml-47",
									"varname": "ml_fd2",
									"patching_rect": [
										585.1,
										103.4,
										19.0,
										92.5
									],
									"presentation": 1,
									"presentation_rect": [
										585.1,
										103.4,
										19.0,
										92.5
									]
								}
							},
							{
								"box": {
									"maxclass": "slider",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"parameter_enable": 0,
									"size": 128.0,
									"orientation": 2,
									"ignoreclick": 1,
									"bgcolor": [
										0.02,
										0.02,
										0.02,
										1.0
									],
									"knobcolor": [
										0.82,
										0.82,
										0.84,
										1.0
									],
									"elementcolor": [
										0.2,
										0.2,
										0.22,
										1.0
									],
									"thickness": 40.0,
									"id": "ml-49",
									"varname": "ml_fd3",
									"patching_rect": [
										634.0,
										103.4,
										19.0,
										92.5
									],
									"presentation": 1,
									"presentation_rect": [
										634.0,
										103.4,
										19.0,
										92.5
									]
								}
							},
							{
								"box": {
									"maxclass": "slider",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"parameter_enable": 0,
									"size": 128.0,
									"orientation": 2,
									"ignoreclick": 1,
									"bgcolor": [
										0.02,
										0.02,
										0.02,
										1.0
									],
									"knobcolor": [
										0.82,
										0.82,
										0.84,
										1.0
									],
									"elementcolor": [
										0.2,
										0.2,
										0.22,
										1.0
									],
									"thickness": 40.0,
									"id": "ml-51",
									"varname": "ml_fd4",
									"patching_rect": [
										681.6,
										103.4,
										19.0,
										92.5
									],
									"presentation": 1,
									"presentation_rect": [
										681.6,
										103.4,
										19.0,
										92.5
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.1,
										0.1,
										0.11,
										1.0
									],
									"rounded": 5,
									"id": "ml-53",
									"border": 2,
									"bordercolor": [
										0.35,
										0.6,
										0.95,
										1
									],
									"varname": "ml_pad1",
									"patching_rect": [
										193.4,
										231.3,
										50.3,
										50.3
									],
									"presentation": 1,
									"presentation_rect": [
										193.4,
										231.3,
										50.3,
										50.3
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.1,
										0.1,
										0.11,
										1.0
									],
									"rounded": 5,
									"id": "ml-56",
									"border": 2,
									"bordercolor": [
										0.35,
										0.6,
										0.95,
										1
									],
									"varname": "ml_pad2",
									"patching_rect": [
										260.0,
										231.3,
										50.3,
										50.3
									],
									"presentation": 1,
									"presentation_rect": [
										260.0,
										231.3,
										50.3,
										50.3
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.1,
										0.1,
										0.11,
										1.0
									],
									"rounded": 5,
									"id": "ml-59",
									"border": 2,
									"bordercolor": [
										0.35,
										0.6,
										0.95,
										1
									],
									"varname": "ml_pad3",
									"patching_rect": [
										326.7,
										231.3,
										50.3,
										50.3
									],
									"presentation": 1,
									"presentation_rect": [
										326.7,
										231.3,
										50.3,
										50.3
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.1,
										0.1,
										0.11,
										1.0
									],
									"rounded": 5,
									"id": "ml-62",
									"border": 2,
									"bordercolor": [
										0.95,
										0.65,
										0.5,
										1
									],
									"varname": "ml_pad4",
									"patching_rect": [
										393.3,
										231.3,
										50.3,
										50.3
									],
									"presentation": 1,
									"presentation_rect": [
										393.3,
										231.3,
										50.3,
										50.3
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.1,
										0.1,
										0.11,
										1.0
									],
									"rounded": 5,
									"id": "ml-65",
									"border": 2,
									"bordercolor": [
										0.35,
										0.6,
										0.95,
										1
									],
									"varname": "ml_pad5",
									"patching_rect": [
										460.0,
										231.3,
										50.3,
										50.3
									],
									"presentation": 1,
									"presentation_rect": [
										460.0,
										231.3,
										50.3,
										50.3
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.1,
										0.1,
										0.11,
										1.0
									],
									"rounded": 5,
									"id": "ml-68",
									"border": 2,
									"bordercolor": [
										0.4,
										0.85,
										0.5,
										1
									],
									"varname": "ml_pad6",
									"patching_rect": [
										528.0,
										231.3,
										50.3,
										50.3
									],
									"presentation": 1,
									"presentation_rect": [
										528.0,
										231.3,
										50.3,
										50.3
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.1,
										0.1,
										0.11,
										1.0
									],
									"rounded": 5,
									"id": "ml-71",
									"border": 2,
									"bordercolor": [
										0.95,
										0.4,
										0.4,
										1
									],
									"varname": "ml_pad7",
									"patching_rect": [
										596.0,
										231.3,
										50.3,
										50.3
									],
									"presentation": 1,
									"presentation_rect": [
										596.0,
										231.3,
										50.3,
										50.3
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.1,
										0.1,
										0.11,
										1.0
									],
									"rounded": 5,
									"id": "ml-74",
									"border": 2,
									"bordercolor": [
										0.95,
										0.85,
										0.4,
										1
									],
									"varname": "ml_pad8",
									"patching_rect": [
										664.0,
										231.3,
										50.3,
										50.3
									],
									"presentation": 1,
									"presentation_rect": [
										664.0,
										231.3,
										50.3,
										50.3
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-92",
									"varname": "ml_key1",
									"patching_rect": [
										98.4,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										98.4,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-93",
									"varname": "ml_key3",
									"patching_rect": [
										142.1,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										142.1,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-94",
									"varname": "ml_key6",
									"patching_rect": [
										229.6,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										229.6,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-95",
									"varname": "ml_key8",
									"patching_rect": [
										273.3,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										273.3,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-96",
									"varname": "ml_key10",
									"patching_rect": [
										317.0,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										317.0,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-97",
									"varname": "ml_key13",
									"patching_rect": [
										404.5,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										404.5,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-98",
									"varname": "ml_key15",
									"patching_rect": [
										448.2,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										448.2,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-99",
									"varname": "ml_key18",
									"patching_rect": [
										535.6,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										535.6,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-100",
									"varname": "ml_key20",
									"patching_rect": [
										579.4,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										579.4,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.05,
										0.05,
										0.05,
										1.0
									],
									"rounded": 2,
									"id": "ml-101",
									"varname": "ml_key22",
									"patching_rect": [
										623.1,
										317.0,
										25.8,
										112.2
									],
									"presentation": 1,
									"presentation_rect": [
										623.1,
										317.0,
										25.8,
										112.2
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-91",
									"varname": "ml_key24",
									"patching_rect": [
										680.4,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										680.4,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-90",
									"varname": "ml_key23",
									"patching_rect": [
										636.7,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										636.7,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-89",
									"varname": "ml_key21",
									"patching_rect": [
										593.0,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										593.0,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-88",
									"varname": "ml_key19",
									"patching_rect": [
										549.2,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										549.2,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-87",
									"varname": "ml_key17",
									"patching_rect": [
										505.5,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										505.5,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-86",
									"varname": "ml_key16",
									"patching_rect": [
										461.8,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										461.8,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-85",
									"varname": "ml_key14",
									"patching_rect": [
										418.1,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										418.1,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-84",
									"varname": "ml_key12",
									"patching_rect": [
										374.3,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										374.3,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-83",
									"varname": "ml_key11",
									"patching_rect": [
										330.6,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										330.6,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-82",
									"varname": "ml_key9",
									"patching_rect": [
										286.9,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										286.9,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-81",
									"varname": "ml_key7",
									"patching_rect": [
										243.2,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										243.2,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-80",
									"varname": "ml_key5",
									"patching_rect": [
										199.5,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										199.5,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-79",
									"varname": "ml_key4",
									"patching_rect": [
										155.7,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										155.7,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-78",
									"varname": "ml_key2",
									"patching_rect": [
										112.0,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										112.0,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.95,
										0.95,
										0.95,
										1.0
									],
									"rounded": 3,
									"id": "ml-77",
									"varname": "ml_key0",
									"patching_rect": [
										68.3,
										317.0,
										42.4,
										185.0
									],
									"presentation": 1,
									"presentation_rect": [
										68.3,
										317.0,
										42.4,
										185.0
									]
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.06,
										0.06,
										0.07,
										1.0
									],
									"rounded": 18,
									"id": "ml-3",
									"border": 1,
									"bordercolor": [
										0.3,
										0.3,
										0.33,
										1.0
									],
									"patching_rect": [
										20.0,
										64.0,
										763.0,
										461.0
									],
									"presentation": 1,
									"presentation_rect": [
										20.0,
										64.0,
										763.0,
										461.0
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r spx_midimon",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										600,
										90,
										22
									],
									"id": "ml-r1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r spx_mlknobs",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										140,
										600,
										90,
										22
									],
									"id": "ml-r2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "route 1 2 3 4 5 6 7 8",
									"numinlets": 1,
									"numoutlets": 9,
									"outlettype": [
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										"",
										""
									],
									"patching_rect": [
										140,
										630,
										200,
										22
									],
									"id": "ml-rt"
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										20,
										700,
										30,
										30
									],
									"id": "ml-in",
									"comment": ""
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend set",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										140,
										665,
										75,
										22
									],
									"id": "ml-ps0"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend set",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										220,
										665,
										75,
										22
									],
									"id": "ml-ps1"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend set",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										300,
										665,
										75,
										22
									],
									"id": "ml-ps2"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend set",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										380,
										665,
										75,
										22
									],
									"id": "ml-ps3"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend set",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										460,
										665,
										75,
										22
									],
									"id": "ml-ps4"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend set",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										540,
										665,
										75,
										22
									],
									"id": "ml-ps5"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend set",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										620,
										665,
										75,
										22
									],
									"id": "ml-ps6"
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend set",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										700,
										665,
										75,
										22
									],
									"id": "ml-ps7"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"ml-r1",
										0
									],
									"destination": [
										"ml-mon",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-r2",
										0
									],
									"destination": [
										"ml-rt",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-rt",
										0
									],
									"destination": [
										"ml-ps0",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-ps0",
										0
									],
									"destination": [
										"ml-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-rt",
										1
									],
									"destination": [
										"ml-ps1",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-ps1",
										0
									],
									"destination": [
										"ml-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-rt",
										2
									],
									"destination": [
										"ml-ps2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-ps2",
										0
									],
									"destination": [
										"ml-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-rt",
										3
									],
									"destination": [
										"ml-ps3",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-ps3",
										0
									],
									"destination": [
										"ml-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-rt",
										4
									],
									"destination": [
										"ml-ps4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-ps4",
										0
									],
									"destination": [
										"ml-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-rt",
										5
									],
									"destination": [
										"ml-ps5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-ps5",
										0
									],
									"destination": [
										"ml-38",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-rt",
										6
									],
									"destination": [
										"ml-ps6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-ps6",
										0
									],
									"destination": [
										"ml-41",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-rt",
										7
									],
									"destination": [
										"ml-ps7",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"ml-ps7",
										0
									],
									"destination": [
										"ml-44",
										0
									]
								}
							}
						]
					},
					"varname": "mlmap"
				}
			},
			{
				"box": {
					"id": "obj-203",
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						760.0,
						50.0,
						5.0
					],
					"mode": 0,
					"bgcolor": [
						0.42,
						0.8,
						0.52,
						1.0
					],
					"rounded": 0,
					"border": 0,
					"bordercolor": [
						0.3,
						0.62,
						0.4,
						0.55
					],
					"presentation": 1,
					"presentation_rect": [
						14.0,
						150.0,
						1192.0,
						1.0
					],
					"background": 1
				}
			},
			{
				"box": {
					"id": "obj-204",
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						790.0,
						50.0,
						5.0
					],
					"mode": 0,
					"bgcolor": [
						0.145,
						0.145,
						0.16,
						1.0
					],
					"rounded": 8,
					"border": 1,
					"bordercolor": [
						0.3,
						0.62,
						0.4,
						0.55
					],
					"presentation": 1,
					"presentation_rect": [
						10.0,
						162.0,
						292.0,
						180.0
					],
					"background": 1
				}
			},
			{
				"box": {
					"id": "obj-206",
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						800.0,
						50.0,
						5.0
					],
					"mode": 0,
					"bgcolor": [
						0.145,
						0.145,
						0.16,
						1.0
					],
					"rounded": 8,
					"border": 1,
					"bordercolor": [
						0.3,
						0.62,
						0.4,
						0.55
					],
					"presentation": 1,
					"presentation_rect": [
						312.0,
						162.0,
						292.0,
						180.0
					],
					"background": 1
				}
			},
			{
				"box": {
					"id": "obj-208",
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						810.0,
						50.0,
						5.0
					],
					"mode": 0,
					"bgcolor": [
						0.145,
						0.145,
						0.16,
						1.0
					],
					"rounded": 8,
					"border": 1,
					"bordercolor": [
						0.3,
						0.62,
						0.4,
						0.55
					],
					"presentation": 1,
					"presentation_rect": [
						614.0,
						162.0,
						292.0,
						180.0
					],
					"background": 1
				}
			},
			{
				"box": {
					"id": "obj-210",
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1100.0,
						820.0,
						50.0,
						5.0
					],
					"mode": 0,
					"bgcolor": [
						0.145,
						0.145,
						0.16,
						1.0
					],
					"rounded": 8,
					"border": 1,
					"bordercolor": [
						0.3,
						0.62,
						0.4,
						0.55
					],
					"presentation": 1,
					"presentation_rect": [
						916.0,
						162.0,
						292.0,
						180.0
					],
					"background": 1
				}
			},
			{
				"box": {
					"bgcolor": [
						0.085,
						0.085,
						0.095,
						1.0
					],
					"id": "obj-1",
					"maxclass": "panel",
					"mode": 0,
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1180.0,
						700.0,
						60.0,
						30.0
					],
					"presentation": 1,
					"presentation_rect": [
						0.0,
						0.0,
						1220.0,
						394.0
					],
					"background": 1
				}
			},
			{
				"box": {
					"maxclass": "textbutton",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						1420,
						470,
						120,
						24
					],
					"text": "PRESETS…",
					"texton": "PRESETS…",
					"mode": 0,
					"rounded": 6.0,
					"fontsize": 11.0,
					"fontface": 1,
					"bgcolor": [
						0.25,
						0.42,
						0.72,
						1.0
					],
					"bgoncolor": [
						0.36,
						0.55,
						0.9,
						1.0
					],
					"textcolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"textoncolor": [
						0.93,
						0.93,
						0.93,
						1.0
					],
					"bordercolor": [
						0.36,
						0.55,
						0.9,
						1.0
					],
					"borderoncolor": [
						0.36,
						0.55,
						0.9,
						1.0
					],
					"id": "obj-470",
					"presentation": 1,
					"presentation_rect": [
						1066.0,
						278.0,
						130.0,
						24.0
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "t b",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"bang"
					],
					"patching_rect": [
						1420,
						500,
						24,
						22
					],
					"id": "obj-471"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "open",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1420,
						530,
						40,
						22
					],
					"id": "obj-472"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "pcontrol",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1420,
						560,
						60,
						22
					],
					"id": "obj-473"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "p presets",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1420,
						590,
						70,
						22
					],
					"id": "obj-474",
					"varname": "presets",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 8,
							"minor": 6,
							"revision": 5,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							140.0,
							100.0,
							480.0,
							496.0
						],
						"openinpresentation": 1,
						"bgcolor": [
							0.085,
							0.085,
							0.095,
							1.0
						],
						"default_fontsize": 12.0,
						"default_fontface": 0,
						"default_fontname": "Arial",
						"gridsize": [
							15.0,
							15.0
						],
						"toolbarvisible": 0,
						"statusbarvisible": 2,
						"description": "Presets",
						"boxes": [
							{
								"box": {
									"maxclass": "comment",
									"text": "PRESETS",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 16,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"id": "pr-1",
									"ignoreclick": 1,
									"patching_rect": [
										16,
										10,
										448,
										24
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										10,
										448,
										24
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "Snapshots of the whole sound, in any number and in your own order.\nKept apart from the memories, in spx90ii-presets.txt.",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 10,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"id": "pr-2",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										16,
										34,
										448,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										34,
										448,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "NO PRESETS",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 22,
									"fontface": 1,
									"textcolor": [
										0.55,
										0.8,
										1.0,
										1.0
									],
									"id": "pr-4",
									"ignoreclick": 1,
									"varname": "p_info",
									"patching_rect": [
										26,
										76,
										428,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										26,
										76,
										428,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 11,
									"fontface": 0,
									"textcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"id": "pr-5",
									"ignoreclick": 1,
									"varname": "p_name",
									"patching_rect": [
										26,
										110,
										428,
										22
									],
									"presentation": 1,
									"presentation_rect": [
										26,
										110,
										428,
										22
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "s spx_pcmd",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										560,
										560,
										80,
										22
									],
									"id": "pr-6"
								}
							},
							{
								"box": {
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"text": "◀  PREV",
									"texton": "◀  PREV",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 15,
									"fontface": 1,
									"bgcolor": [
										0.25,
										0.42,
										0.72,
										1.0
									],
									"bgoncolor": [
										0.325,
										0.546,
										0.9359999999999999,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.325,
										0.546,
										0.9359999999999999,
										1.0
									],
									"borderoncolor": [
										0.325,
										0.546,
										0.9359999999999999,
										1.0
									],
									"id": "pr-7",
									"patching_rect": [
										16,
										148,
										218,
										42
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										148,
										218,
										42
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										560,
										470,
										24,
										22
									],
									"id": "pr-8",
									"outlettype": [
										"bang"
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "pprev",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										560,
										500,
										60,
										22
									],
									"id": "pr-9"
								}
							},
							{
								"box": {
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"text": "NEXT  ▶",
									"texton": "NEXT  ▶",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 15,
									"fontface": 1,
									"bgcolor": [
										0.25,
										0.42,
										0.72,
										1.0
									],
									"bgoncolor": [
										0.325,
										0.546,
										0.9359999999999999,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.325,
										0.546,
										0.9359999999999999,
										1.0
									],
									"borderoncolor": [
										0.325,
										0.546,
										0.9359999999999999,
										1.0
									],
									"id": "pr-10",
									"patching_rect": [
										246,
										148,
										218,
										42
									],
									"presentation": 1,
									"presentation_rect": [
										246,
										148,
										218,
										42
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										630,
										470,
										24,
										22
									],
									"id": "pr-11",
									"outlettype": [
										"bang"
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "pnext",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										630,
										500,
										60,
										22
									],
									"id": "pr-12"
								}
							},
							{
								"box": {
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"text": "SAVE NEW",
									"texton": "SAVE NEW",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 13,
									"fontface": 1,
									"bgcolor": [
										0.3,
										0.62,
										0.4,
										1.0
									],
									"bgoncolor": [
										0.39,
										0.806,
										0.52,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.39,
										0.806,
										0.52,
										1.0
									],
									"borderoncolor": [
										0.39,
										0.806,
										0.52,
										1.0
									],
									"id": "pr-13",
									"patching_rect": [
										16,
										236,
										218,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										236,
										218,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										700,
										470,
										24,
										22
									],
									"id": "pr-14",
									"outlettype": [
										"bang"
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "psave",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										700,
										500,
										60,
										22
									],
									"id": "pr-15"
								}
							},
							{
								"box": {
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"text": "OVERWRITE",
									"texton": "OVERWRITE",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 13,
									"fontface": 1,
									"bgcolor": [
										0.78,
										0.5,
										0.22,
										1.0
									],
									"bgoncolor": [
										1,
										0.65,
										0.28600000000000003,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										1,
										0.65,
										0.28600000000000003,
										1.0
									],
									"borderoncolor": [
										1,
										0.65,
										0.28600000000000003,
										1.0
									],
									"id": "pr-16",
									"patching_rect": [
										246,
										236,
										218,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										246,
										236,
										218,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										770,
										470,
										24,
										22
									],
									"id": "pr-17",
									"outlettype": [
										"bang"
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "pover",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										770,
										500,
										60,
										22
									],
									"id": "pr-18"
								}
							},
							{
								"box": {
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"text": "MOVE ▲",
									"texton": "MOVE ▲",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 11,
									"fontface": 1,
									"bgcolor": [
										0.3,
										0.3,
										0.33,
										1.0
									],
									"bgoncolor": [
										0.39,
										0.39,
										0.42900000000000005,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.39,
										0.39,
										0.42900000000000005,
										1.0
									],
									"borderoncolor": [
										0.39,
										0.39,
										0.42900000000000005,
										1.0
									],
									"id": "pr-19",
									"patching_rect": [
										16,
										276,
										106,
										26
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										276,
										106,
										26
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										840,
										470,
										24,
										22
									],
									"id": "pr-20",
									"outlettype": [
										"bang"
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "pup",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										840,
										500,
										60,
										22
									],
									"id": "pr-21"
								}
							},
							{
								"box": {
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"text": "MOVE ▼",
									"texton": "MOVE ▼",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 11,
									"fontface": 1,
									"bgcolor": [
										0.3,
										0.3,
										0.33,
										1.0
									],
									"bgoncolor": [
										0.39,
										0.39,
										0.42900000000000005,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.39,
										0.39,
										0.42900000000000005,
										1.0
									],
									"borderoncolor": [
										0.39,
										0.39,
										0.42900000000000005,
										1.0
									],
									"id": "pr-22",
									"patching_rect": [
										128,
										276,
										106,
										26
									],
									"presentation": 1,
									"presentation_rect": [
										128,
										276,
										106,
										26
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										910,
										470,
										24,
										22
									],
									"id": "pr-23",
									"outlettype": [
										"bang"
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "pdown",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										910,
										500,
										60,
										22
									],
									"id": "pr-24"
								}
							},
							{
								"box": {
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"text": "DELETE",
									"texton": "DELETE",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 11,
									"fontface": 1,
									"bgcolor": [
										0.66,
										0.26,
										0.26,
										1.0
									],
									"bgoncolor": [
										0.8580000000000001,
										0.338,
										0.338,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.8580000000000001,
										0.338,
										0.338,
										1.0
									],
									"borderoncolor": [
										0.8580000000000001,
										0.338,
										0.338,
										1.0
									],
									"id": "pr-25",
									"patching_rect": [
										246,
										276,
										106,
										26
									],
									"presentation": 1,
									"presentation_rect": [
										246,
										276,
										106,
										26
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										980,
										470,
										24,
										22
									],
									"id": "pr-26",
									"outlettype": [
										"bang"
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "pdel",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										980,
										500,
										60,
										22
									],
									"id": "pr-27"
								}
							},
							{
								"box": {
									"maxclass": "textbutton",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										"int"
									],
									"parameter_enable": 0,
									"text": "CLEAR ALL",
									"texton": "CLEAR ALL",
									"mode": 0,
									"rounded": 6.0,
									"fontsize": 11,
									"fontface": 1,
									"bgcolor": [
										0.66,
										0.26,
										0.26,
										1.0
									],
									"bgoncolor": [
										0.8580000000000001,
										0.338,
										0.338,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"textoncolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"bordercolor": [
										0.8580000000000001,
										0.338,
										0.338,
										1.0
									],
									"borderoncolor": [
										0.8580000000000001,
										0.338,
										0.338,
										1.0
									],
									"id": "pr-28",
									"patching_rect": [
										358,
										276,
										106,
										26
									],
									"presentation": 1,
									"presentation_rect": [
										358,
										276,
										106,
										26
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "t b",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										1050,
										470,
										24,
										22
									],
									"id": "pr-29",
									"outlettype": [
										"bang"
									]
								}
							},
							{
								"box": {
									"maxclass": "message",
									"text": "pclear",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1050,
										500,
										60,
										22
									],
									"id": "pr-30"
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "GO TO",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 10,
									"fontface": 1,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"id": "pr-31",
									"ignoreclick": 1,
									"patching_rect": [
										16,
										202,
										50,
										20
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										202,
										50,
										20
									]
								}
							},
							{
								"box": {
									"maxclass": "umenu",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"int",
										"",
										""
									],
									"parameter_enable": 0,
									"items": [],
									"fontsize": 12,
									"bgcolor": [
										0.13,
										0.13,
										0.15,
										1.0
									],
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"arrow": 1,
									"id": "pr-32",
									"varname": "p_list",
									"patching_rect": [
										70,
										200,
										394,
										24
									],
									"presentation": 1,
									"presentation_rect": [
										70,
										200,
										394,
										24
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "+ 1",
									"numinlets": 2,
									"numoutlets": 1,
									"patching_rect": [
										560,
										380,
										35,
										22
									],
									"id": "pr-33",
									"outlettype": [
										"int"
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend pgo",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										560,
										410,
										80,
										22
									],
									"id": "pr-34",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"maxclass": "toggle",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"parameter_enable": 0,
									"bgcolor": [
										0.13,
										0.13,
										0.15,
										1.0
									],
									"checkedcolor": [
										1.0,
										0.82,
										0.35,
										1.0
									],
									"uncheckedcolor": [
										0.35,
										0.35,
										0.38,
										1.0
									],
									"id": "pr-35",
									"varname": "p_foot",
									"patching_rect": [
										16,
										316,
										22,
										22
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										316,
										22,
										22
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "prepend pfoot",
									"numinlets": 1,
									"numoutlets": 1,
									"patching_rect": [
										660,
										410,
										85,
										22
									],
									"id": "pr-36",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "FOOT SWITCH STEPS THE PRESETS — pedal / space bar = NEXT, B = PREV (instead of the memories; FOOT TRIGGER is ignored)",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 10,
									"fontface": 1,
									"textcolor": [
										0.93,
										0.93,
										0.93,
										1.0
									],
									"id": "pr-37",
									"ignoreclick": 1,
									"linecount": 2,
									"patching_rect": [
										44,
										314,
										420,
										32
									],
									"presentation": 1,
									"presentation_rect": [
										44,
										314,
										420,
										32
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 10.5,
									"fontface": 0,
									"textcolor": [
										0.75,
										0.88,
										0.75,
										1.0
									],
									"id": "pr-38",
									"ignoreclick": 1,
									"varname": "p_stat",
									"patching_rect": [
										16,
										352,
										448,
										20
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										352,
										448,
										20
									]
								}
							},
							{
								"box": {
									"maxclass": "comment",
									"text": "SAVE NEW adds the sound you hear now at the end of the list: the program with all its parameters (also changes not stored in a memory), the name, BALANCE, OUT LVL, the memory number, the INPUT knob, BYPASS and FOOT TRIGGER. OVERWRITE replaces the selected preset. PREV / NEXT and GO TO load a preset; after the last one comes the first. MOVE changes the order. DELETE removes the selected preset; CLEAR ALL removes all of them (press it twice). Presets do not change the memories, and changing a memory later does not change a preset. VOLUME is not part of a preset. To keep one list per piece, copy spx90ii-presets.txt with another name and bring it back when you need it.",
									"numinlets": 1,
									"numoutlets": 0,
									"fontsize": 9.5,
									"fontface": 0,
									"textcolor": [
										0.62,
										0.62,
										0.65,
										1.0
									],
									"id": "pr-39",
									"ignoreclick": 1,
									"linecount": 8,
									"patching_rect": [
										16,
										378,
										448,
										110
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										378,
										448,
										110
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r spx_pinfo",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										760,
										370,
										90,
										22
									],
									"id": "pr-40",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r spx_pname",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										760,
										410,
										90,
										22
									],
									"id": "pr-41",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r spx_plist",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										760,
										450,
										90,
										22
									],
									"id": "pr-42",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r spx_pfoot",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										760,
										490,
										90,
										22
									],
									"id": "pr-43",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"maxclass": "newobj",
									"text": "r spx_pstat",
									"numinlets": 0,
									"numoutlets": 1,
									"patching_rect": [
										760,
										530,
										90,
										22
									],
									"id": "pr-44",
									"outlettype": [
										""
									]
								}
							},
							{
								"box": {
									"maxclass": "inlet",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										560,
										620,
										30,
										30
									],
									"id": "pr-in",
									"comment": ""
								}
							},
							{
								"box": {
									"maxclass": "panel",
									"numinlets": 1,
									"numoutlets": 0,
									"mode": 0,
									"bgcolor": [
										0.02,
										0.03,
										0.04,
										1.0
									],
									"rounded": 8,
									"border": 1,
									"bordercolor": [
										0.3,
										0.3,
										0.33,
										1.0
									],
									"id": "pr-3",
									"ignoreclick": 1,
									"patching_rect": [
										16,
										70,
										448,
										68
									],
									"presentation": 1,
									"presentation_rect": [
										16,
										70,
										448,
										68
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"pr-7",
										0
									],
									"destination": [
										"pr-8",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-8",
										0
									],
									"destination": [
										"pr-9",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-9",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-10",
										0
									],
									"destination": [
										"pr-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-11",
										0
									],
									"destination": [
										"pr-12",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-12",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-13",
										0
									],
									"destination": [
										"pr-14",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-14",
										0
									],
									"destination": [
										"pr-15",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-15",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-16",
										0
									],
									"destination": [
										"pr-17",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-17",
										0
									],
									"destination": [
										"pr-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-18",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-19",
										0
									],
									"destination": [
										"pr-20",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-20",
										0
									],
									"destination": [
										"pr-21",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-21",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-22",
										0
									],
									"destination": [
										"pr-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-23",
										0
									],
									"destination": [
										"pr-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-24",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-25",
										0
									],
									"destination": [
										"pr-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-26",
										0
									],
									"destination": [
										"pr-27",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-27",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-28",
										0
									],
									"destination": [
										"pr-29",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-29",
										0
									],
									"destination": [
										"pr-30",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-30",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-32",
										0
									],
									"destination": [
										"pr-33",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-33",
										0
									],
									"destination": [
										"pr-34",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-34",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-35",
										0
									],
									"destination": [
										"pr-36",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-36",
										0
									],
									"destination": [
										"pr-6",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-40",
										0
									],
									"destination": [
										"pr-4",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-41",
										0
									],
									"destination": [
										"pr-5",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-42",
										0
									],
									"destination": [
										"pr-32",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-43",
										0
									],
									"destination": [
										"pr-35",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"pr-44",
										0
									],
									"destination": [
										"pr-38",
										0
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "r spx_pcmd",
					"numinlets": 0,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						30,
						80,
						22
					],
					"id": "obj-475"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-14",
						2
					],
					"source": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-15",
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
						"obj-30",
						0
					],
					"source": [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-31",
						0
					],
					"source": [
						"obj-15",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-40",
						0
					],
					"source": [
						"obj-15",
						2
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-41",
						0
					],
					"source": [
						"obj-15",
						3
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-15",
						0
					],
					"source": [
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-22",
						0
					],
					"source": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-15",
						0
					],
					"source": [
						"obj-22",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-28",
						0
					],
					"source": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-32",
						0
					],
					"order": 1,
					"source": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-33",
						0
					],
					"order": 0,
					"source": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-32",
						1
					],
					"order": 1,
					"source": [
						"obj-31",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-34",
						0
					],
					"order": 0,
					"source": [
						"obj-31",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-37",
						0
					],
					"source": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-38",
						0
					],
					"source": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-15",
						0
					],
					"order": 1,
					"source": [
						"obj-4",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-36",
						0
					],
					"source": [
						"obj-4",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-47",
						0
					],
					"source": [
						"obj-40",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-42",
						0
					],
					"source": [
						"obj-41",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-43",
						0
					],
					"source": [
						"obj-42",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
						0
					],
					"source": [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-45",
						1
					],
					"source": [
						"obj-44",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-45",
						0
					],
					"source": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
						0
					],
					"source": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
						0
					],
					"source": [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-49",
						0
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
						"obj-50",
						0
					],
					"source": [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-51",
						0
					],
					"source": [
						"obj-49",
						1
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
						0
					],
					"source": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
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
						"obj-53",
						0
					],
					"source": [
						"obj-52",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-54",
						0
					],
					"source": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-55",
						0
					],
					"source": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-50",
						0
					],
					"source": [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-4",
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
						"obj-4",
						0
					],
					"source": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-14",
						1
					],
					"source": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-10",
						0
					],
					"source": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						0
					],
					"destination": [
						"obj-90",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						0
					],
					"destination": [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-94",
						0
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-95",
						0
					],
					"destination": [
						"obj-90",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						1
					],
					"destination": [
						"obj-96",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-96",
						0
					],
					"destination": [
						"obj-94",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						1
					],
					"destination": [
						"obj-97",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-97",
						0
					],
					"destination": [
						"obj-90",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						0
					],
					"destination": [
						"obj-91",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-91",
						0
					],
					"destination": [
						"obj-92",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						0
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-93",
						0
					],
					"destination": [
						"obj-30",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-93",
						0
					],
					"destination": [
						"obj-31",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						1
					],
					"destination": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-101",
						0
					],
					"destination": [
						"obj-102",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-102",
						0
					],
					"destination": [
						"obj-103",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-212",
						0
					],
					"destination": [
						"obj-213",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-213",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-214",
						1
					],
					"destination": [
						"obj-215",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-215",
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
						"obj-216",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-217",
						0
					],
					"destination": [
						"obj-218",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-218",
						0
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						0
					],
					"destination": [
						"obj-221",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-23",
						0
					],
					"destination": [
						"obj-223",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-223",
						0
					],
					"destination": [
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-228",
						1
					],
					"destination": [
						"obj-229",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-229",
						0
					],
					"destination": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-225",
						1
					],
					"destination": [
						"obj-300",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-300",
						0
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-221",
						0
					],
					"destination": [
						"obj-301",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-301",
						0
					],
					"destination": [
						"obj-27",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-302",
						0
					],
					"destination": [
						"obj-212",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-404",
						1
					],
					"destination": [
						"obj-403",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-403",
						0
					],
					"destination": [
						"obj-402",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-402",
						0
					],
					"destination": [
						"obj-401",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-401",
						0
					],
					"destination": [
						"obj-400",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-414",
						1
					],
					"destination": [
						"obj-413",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-413",
						0
					],
					"destination": [
						"obj-412",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-412",
						0
					],
					"destination": [
						"obj-411",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-411",
						0
					],
					"destination": [
						"obj-410",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						0
					],
					"destination": [
						"obj-420",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						1
					],
					"destination": [
						"obj-420",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-420",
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
						"obj-400",
						0
					],
					"destination": [
						"obj-421",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-421",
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
						"obj-44",
						2
					],
					"destination": [
						"obj-45",
						2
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
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-452",
						0
					],
					"destination": [
						"obj-453",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-451",
						0
					],
					"destination": [
						"obj-453",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-453",
						1
					],
					"destination": [
						"obj-454",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-454",
						0
					],
					"destination": [
						"obj-450",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-453",
						0
					],
					"destination": [
						"obj-455",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-455",
						0
					],
					"destination": [
						"obj-450",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-450",
						1
					],
					"destination": [
						"obj-456",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-456",
						0
					],
					"destination": [
						"obj-457",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-457",
						0
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-457",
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
						"obj-457",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-457",
						0
					],
					"destination": [
						"obj-458",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-458",
						0
					],
					"destination": [
						"obj-459",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-458",
						1
					],
					"destination": [
						"obj-459",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-458",
						2
					],
					"destination": [
						"obj-459",
						2
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-459",
						0
					],
					"destination": [
						"obj-460",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-460",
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
						"obj-461",
						0
					],
					"destination": [
						"obj-221",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-462",
						0
					],
					"destination": [
						"obj-463",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-463",
						0
					],
					"destination": [
						"obj-464",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-464",
						0
					],
					"destination": [
						"obj-465",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-465",
						0
					],
					"destination": [
						"obj-466",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-470",
						0
					],
					"destination": [
						"obj-471",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-471",
						0
					],
					"destination": [
						"obj-472",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-472",
						0
					],
					"destination": [
						"obj-473",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-473",
						0
					],
					"destination": [
						"obj-474",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-475",
						0
					],
					"destination": [
						"obj-4",
						0
					]
				}
			}
		],
		"autosave": 0,
		"bgcolor": [
			0.085,
			0.085,
			0.095,
			1.0
		]
	}
}