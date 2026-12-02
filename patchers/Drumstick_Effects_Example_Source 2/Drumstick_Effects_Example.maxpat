{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 0,
			"revision": 8,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			114.0,
			93.0,
			1156.0,
			702.0
		],
		"gridsize": [
			15.0,
			15.0
		],
		"description": "Drumstick instrument example: project gen~ DSP (Final.maxpat) with File/Mic input, motion test controls, wet/dry mix, scope and recording.",
		"boxes": [
			{
				"box": {
					"id": "obj-55",
					"maxclass": "ezadc~",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						350.0,
						175.0,
						45.0,
						45.0
					]
				}
			},
			{
				"box": {
					"args": [
						"pod"
					],
					"bgmode": 0,
					"border": 0,
					"clickthrough": 0,
					"enablehscroll": 0,
					"enablevscroll": 0,
					"id": "obj-51",
					"lockeddragscroll": 0,
					"lockedsize": 0,
					"maxclass": "bpatcher",
					"name": "oopsy.maxpat",
					"numinlets": 1,
					"numoutlets": 0,
					"offset": [
						0.0,
						0.0
					],
					"patching_rect": [
						42.5,
						475.0,
						130.0,
						128.0
					],
					"viewvisibility": 1
				}
			},
			{
				"box": {
					"fontface": 1,
					"fontsize": 12.0,
					"id": "obj-1",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						25.0,
						15.0,
						1000.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						15.0,
						1000.0,
						20.0
					],
					"text": "DRUMSTICK  /  AUDIO EFFECTS EXAMPLE",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"fontface": 1,
					"fontsize": 12.0,
					"id": "obj-2",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						25.0,
						63.0,
						280.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						63.0,
						280.0,
						20.0
					],
					"text": "INPUT: audio file or ADC 1",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgcolor2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_angle": 270.0,
					"bgfillcolor_autogradient": 0.0,
					"bgfillcolor_color": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color1": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_proportion": 0.5,
					"bgfillcolor_type": "color",
					"fontsize": 12.0,
					"gradient": 1,
					"id": "obj-3",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						105.0,
						190.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						105.0,
						190.0,
						22.0
					],
					"text": "open demo_strikes.wav",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgcolor2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_angle": 270.0,
					"bgfillcolor_autogradient": 0.0,
					"bgfillcolor_color": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color1": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_proportion": 0.5,
					"bgfillcolor_type": "color",
					"fontsize": 12.0,
					"gradient": 1,
					"id": "obj-4",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						151.0,
						54.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						151.0,
						54.0,
						22.0
					],
					"text": "open",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-5",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						88.0,
						151.0,
						195.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						88.0,
						151.0,
						195.0,
						20.0
					],
					"text": "choose your own file",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"checkedcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					],
					"id": "obj-6",
					"maxclass": "toggle",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"parameter_enable": 0,
					"patching_rect": [
						25.0,
						199.0,
						25.0,
						25.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						199.0,
						25.0,
						25.0
					]
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-7",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						65.0,
						200.0,
						180.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						65.0,
						200.0,
						180.0,
						20.0
					],
					"text": "FILE PLAY / STOP",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-8",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						25.0,
						259.0,
						144.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						259.0,
						144.0,
						22.0
					],
					"text": "sfplay~ 1 @loop 1",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color1": [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_color2": [
						0.172137149796092,
						0.172137100044002,
						0.172137113045018,
						1
					],
					"bgfillcolor_type": "color",
					"fontsize": 12.0,
					"id": "obj-10",
					"items": [
						"File",
						",",
						"Mic / contact mic"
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
						25.0,
						322.0,
						165.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						322.0,
						165.0,
						22.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-11",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"int"
					],
					"patching_rect": [
						225.0,
						322.0,
						45.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						225.0,
						322.0,
						45.0,
						22.0
					],
					"text": "+ 1",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-12",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						25.0,
						365.0,
						110.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						365.0,
						110.0,
						22.0
					],
					"text": "loadmess 0",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-13",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						25.0,
						420.0,
						224.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						420.0,
						224.0,
						22.0
					],
					"text": "selector~ 2 1 @ramptime 20",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-29",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						350.0,
						420.0,
						168.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						350.0,
						420.0,
						168.0,
						22.0
					],
					"saved_object_attributes": {
						"exportname": "drumstick_fx"
					},
					"text": "gen~",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					],
					"varname": "drumstick_fx",
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 2,
							"revision": 1,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "dsp.gen",
						"rect": [
							134.0,
							134.0,
							1639.0,
							908.0
						],
						"boxes": [
							{
								"box": {
									"id": "obj-8",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										400.0,
										40.0,
										205.0,
										22.0
									],
									"text": "param base_freq 220 @min 50 @max 2000",
									"varname": "obj-4"
								}
							},
							{
								"box": {
									"id": "obj-7",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										450.0,
										740.0,
										35.0,
										22.0
									],
									"text": "out 2",
									"varname": "obj-3"
								}
							},
							{
								"box": {
									"id": "obj-4",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										100.0,
										740.0,
										35.0,
										22.0
									],
									"text": "out 1",
									"varname": "obj-0"
								}
							},
							{
								"box": {
									"id": "obj-20",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										640.0,
										100.0,
										61.0,
										22.0
									],
									"text": "* 2.756",
									"varname": "part_ratio"
								}
							},
							{
								"box": {
									"id": "obj-32",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										100.0,
										440.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "c1_add"
								}
							},
							{
								"box": {
									"id": "obj-33",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										170.0,
										410.0,
										54.0,
										22.0
									],
									"text": "+ 1557.",
									"varname": "c1_time"
								}
							},
							{
								"box": {
									"id": "obj-34",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										100.0,
										480.0,
										88.0,
										22.0
									],
									"text": "delay 2048",
									"varname": "c1_del"
								}
							},
							{
								"box": {
									"id": "obj-35",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										170.0,
										520.0,
										54.0,
										22.0
									],
									"text": "* 0.9",
									"varname": "c1_fb"
								}
							},
							{
								"box": {
									"id": "obj-36",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										250.0,
										440.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "c2_add"
								}
							},
							{
								"box": {
									"id": "obj-37",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										320.0,
										410.0,
										51.0,
										22.0
									],
									"text": "+ 1617.",
									"varname": "c2_time"
								}
							},
							{
								"box": {
									"id": "obj-38",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										250.0,
										480.0,
										88.0,
										22.0
									],
									"text": "delay 2048",
									"varname": "c2_del"
								}
							},
							{
								"box": {
									"id": "obj-39",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										320.0,
										520.0,
										54.0,
										22.0
									],
									"text": "* 0.9",
									"varname": "c2_fb"
								}
							},
							{
								"box": {
									"id": "obj-40",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										450.0,
										440.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "c3_add"
								}
							},
							{
								"box": {
									"id": "obj-41",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										520.0,
										410.0,
										51.0,
										22.0
									],
									"text": "+ 1491.",
									"varname": "c3_time"
								}
							},
							{
								"box": {
									"id": "obj-42",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										450.0,
										480.0,
										88.0,
										22.0
									],
									"text": "delay 2048",
									"varname": "c3_del"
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
										520.0,
										520.0,
										54.0,
										22.0
									],
									"text": "* 0.9",
									"varname": "c3_fb"
								}
							},
							{
								"box": {
									"id": "obj-44",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										600.0,
										440.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "c4_add"
								}
							},
							{
								"box": {
									"id": "obj-45",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										670.0,
										410.0,
										54.0,
										22.0
									],
									"text": "+ 1422.",
									"varname": "c4_time"
								}
							},
							{
								"box": {
									"id": "obj-46",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										600.0,
										480.0,
										88.0,
										22.0
									],
									"text": "delay 2048",
									"varname": "c4_del"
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
										670.0,
										520.0,
										54.0,
										22.0
									],
									"text": "* 0.9",
									"varname": "c4_fb"
								}
							},
							{
								"box": {
									"id": "obj-48",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										100.0,
										580.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "wetL"
								}
							},
							{
								"box": {
									"id": "obj-49",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										450.0,
										580.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "wetR"
								}
							},
							{
								"box": {
									"id": "obj-50",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										100.0,
										610.0,
										51.0,
										22.0
									],
									"text": "* 0.2",
									"varname": "wetL_gain"
								}
							},
							{
								"box": {
									"id": "obj-51",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										450.0,
										610.0,
										51.0,
										22.0
									],
									"text": "* 0.2",
									"varname": "wetR_gain"
								}
							},
							{
								"box": {
									"id": "obj-52",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										100.0,
										650.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "mixL"
								}
							},
							{
								"box": {
									"id": "obj-53",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										450.0,
										650.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "mixR"
								}
							},
							{
								"box": {
									"id": "obj-54",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										100.0,
										690.0,
										61.0,
										22.0
									],
									"text": "clip -1 1",
									"varname": "clipL"
								}
							},
							{
								"box": {
									"id": "obj-55",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										450.0,
										690.0,
										61.0,
										22.0
									],
									"text": "clip -1 1",
									"varname": "clipR"
								}
							},
							{
								"box": {
									"id": "obj-56",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										40.0,
										36.0,
										22.0
									],
									"text": "in 1",
									"varname": "in_L"
								}
							},
							{
								"box": {
									"id": "obj-58",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										80.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "in_sum"
								}
							},
							{
								"box": {
									"id": "obj-60",
									"linecount": 2,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										150.0,
										32.0,
										22.0
									],
									"text": "* 0.15",
									"varname": "ringmod"
								}
							},
							{
								"box": {
									"id": "obj-61",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										920.0,
										150.0,
										47.0,
										22.0
									],
									"text": "* 0.25",
									"varname": "in_direct"
								}
							},
							{
								"box": {
									"id": "obj-62",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										190.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "exc"
								}
							},
							{
								"box": {
									"id": "obj-63",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1000.0,
										40.0,
										82.0,
										22.0
									],
									"text": "samplerate",
									"varname": "sr"
								}
							},
							{
								"box": {
									"id": "obj-64",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1000.0,
										100.0,
										32.0,
										22.0
									],
									"text": "/",
									"varname": "r1_t"
								}
							},
							{
								"box": {
									"id": "obj-65",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1120.0,
										100.0,
										32.0,
										22.0
									],
									"text": "/",
									"varname": "r2_t"
								}
							},
							{
								"box": {
									"id": "obj-66",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										900.0,
										240.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "r1_add"
								}
							},
							{
								"box": {
									"id": "obj-67",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										900.0,
										280.0,
										81.0,
										22.0
									],
									"text": "delay 2000",
									"varname": "r1_del"
								}
							},
							{
								"box": {
									"id": "obj-68",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										980.0,
										320.0,
										54.0,
										22.0
									],
									"text": "* 0.985",
									"varname": "r1_fb"
								}
							},
							{
								"box": {
									"id": "obj-69",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1080.0,
										240.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "r2_add"
								}
							},
							{
								"box": {
									"id": "obj-70",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1080.0,
										280.0,
										81.0,
										22.0
									],
									"text": "delay 2000",
									"varname": "r2_del"
								}
							},
							{
								"box": {
									"id": "obj-71",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1160.0,
										320.0,
										54.0,
										22.0
									],
									"text": "* 0.985",
									"varname": "r2_fb"
								}
							},
							{
								"box": {
									"id": "obj-72",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										900.0,
										360.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "res_sum"
								}
							},
							{
								"box": {
									"id": "obj-73",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										900.0,
										390.0,
										54.0,
										22.0
									],
									"text": "* 0.35",
									"varname": "res_gain"
								}
							},
							{
								"box": {
									"id": "obj-74",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										420.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "proc"
								}
							},
							{
								"box": {
									"id": "obj-75",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										450.0,
										47.0,
										22.0
									],
									"text": "* 0.5",
									"varname": "proc_gain"
								}
							},
							{
								"box": {
									"id": "obj-76",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										400.0,
										410.0,
										32.0,
										22.0
									],
									"text": "+",
									"varname": "dry_total"
								}
							},
							{
								"box": {
									"id": "obj-77",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										110.0,
										37.0,
										22.0
									],
									"text": "* 1.",
									"varname": "in_mono"
								}
							},
							{
								"box": {
									"id": "obj-78",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										500.0,
										36.0,
										22.0
									],
									"text": "* 1.2",
									"varname": "drv"
								}
							},
							{
								"box": {
									"id": "obj-79",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										530.0,
										42.0,
										22.0
									],
									"text": "tanh",
									"varname": "sat"
								}
							},
							{
								"box": {
									"id": "obj-80",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										560.0,
										40.0,
										22.0
									],
									"text": "* 32768.",
									"varname": "crq"
								}
							},
							{
								"box": {
									"id": "obj-81",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										590.0,
										50.0,
										22.0
									],
									"text": "round",
									"varname": "crr"
								}
							},
							{
								"box": {
									"id": "obj-82",
									"linecount": 3,
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										620.0,
										37.0,
										22.0
									],
									"text": "/ 32768.",
									"varname": "crd"
								}
							},
							{
								"box": {
									"id": "obj-83",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										920.0,
										530.0,
										90.0,
										22.0
									],
									"text": "phasor 24000",
									"varname": "dsp"
								}
							},
							{
								"box": {
									"id": "obj-84",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										920.0,
										560.0,
										46.0,
										22.0
									],
									"text": "delta",
									"varname": "dsd"
								}
							},
							{
								"box": {
									"id": "obj-85",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										920.0,
										590.0,
										36.0,
										22.0
									],
									"text": "< 1",
									"varname": "dsw"
								}
							},
							{
								"box": {
									"id": "obj-86",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										650.0,
										46.0,
										22.0
									],
									"text": "latch",
									"varname": "dsh"
								}
							},
							{
								"box": {
									"id": "obj-87",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										680.0,
										47.0,
										22.0
									],
									"text": "* 0.5",
									"varname": "fx_out"
								}
							},
							{
								"box": {
									"id": "obj-88",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1100.0,
										500.0,
										94.0,
										22.0
									],
									"text": "phasor 2.333",
									"varname": "pp"
								}
							},
							{
								"box": {
									"id": "obj-89",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1100.0,
										530.0,
										34.0,
										22.0
									],
									"text": "!- 1",
									"varname": "pp_inv"
								}
							},
							{
								"box": {
									"id": "obj-90",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1100.0,
										560.0,
										53.0,
										22.0
									],
									"text": "pow 3.",
									"varname": "pp_pow"
								}
							},
							{
								"box": {
									"id": "obj-91",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1100.0,
										590.0,
										34.0,
										22.0
									],
									"text": "!- 1",
									"varname": "pp_dk"
								}
							},
							{
								"box": {
									"id": "obj-92",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1100.0,
										620.0,
										47.0,
										22.0
									],
									"text": "* 0.3",
									"varname": "pp_s"
								}
							},
							{
								"box": {
									"id": "obj-93",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1100.0,
										650.0,
										47.0,
										22.0
									],
									"text": "+ 0.7",
									"varname": "pp_o"
								}
							},
							{
								"box": {
									"id": "obj-94",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1100.0,
										680.0,
										83.0,
										22.0
									],
									"text": "slide 30 30",
									"varname": "pp_sl"
								}
							},
							{
								"box": {
									"id": "obj-95",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										200.0,
										670.0,
										32.0,
										22.0
									],
									"text": "*",
									"varname": "pumpL"
								}
							},
							{
								"box": {
									"id": "obj-96",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										550.0,
										670.0,
										32.0,
										22.0
									],
									"text": "*",
									"varname": "pumpR"
								}
							},
							{
								"box": {
									"id": "obj-97",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										980.0,
										620.0,
										54.0,
										22.0
									],
									"text": "+ 0.25",
									"varname": "ch_f"
								}
							},
							{
								"box": {
									"id": "obj-98",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										980.0,
										650.0,
										48.0,
										22.0
									],
									"text": "cycle",
									"varname": "ch_lfo"
								}
							},
							{
								"box": {
									"id": "obj-99",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										980.0,
										680.0,
										47.0,
										22.0
									],
									"text": "*",
									"varname": "ch_depth"
								}
							},
							{
								"box": {
									"id": "obj-100",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										980.0,
										710.0,
										50.0,
										22.0
									],
									"text": "+ 400.",
									"varname": "ch_t"
								}
							},
							{
								"box": {
									"id": "obj-101",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										800.0,
										740.0,
										81.0,
										22.0
									],
									"text": "delay 2000",
									"varname": "ch_del"
								}
							},
							{
								"box": {
									"id": "obj-102",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										640.0,
										10.0,
										232.0,
										22.0
									],
									"text": "param tilt_pitch 0.5 @min 0 @max 1",
									"varname": "p_tilt"
								}
							},
							{
								"box": {
									"id": "obj-103",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										640.0,
										40.0,
										44.0,
										22.0
									],
									"text": "- 0.5",
									"varname": "tilt_c"
								}
							},
							{
								"box": {
									"id": "obj-104",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										640.0,
										65.0,
										36.0,
										22.0
									],
									"text": "* 4.",
									"varname": "tilt_oct"
								}
							},
							{
								"box": {
									"id": "obj-105",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										720.0,
										65.0,
										44.0,
										22.0
									],
									"text": "exp2",
									"varname": "tilt_ratio"
								}
							},
							{
								"box": {
									"id": "obj-106",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										400.0,
										72.0,
										32.0,
										22.0
									],
									"text": "*",
									"varname": "freq"
								}
							},
							{
								"box": {
									"id": "p_roll",
									"maxclass": "newobj",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										860.0,
										10.0,
										200.0,
										22.0
									],
									"text": "param tilt_roll 0.5 @min 0 @max 1",
									"varname": "p_roll"
								}
							},
							{
								"box": {
									"id": "roll_scale",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										860.0,
										40.0,
										50.0,
										22.0
									],
									"text": "* 300.",
									"varname": "roll_scale"
								}
							},
							{
								"box": {
									"id": "roll_off",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										860.0,
										70.0,
										50.0,
										22.0
									],
									"text": "+ 1.5",
									"varname": "roll_off"
								}
							},
							{
								"box": {
									"id": "doc-roll-depth",
									"maxclass": "comment",
									"text": "Roll controls chorus depth: 0-300 samples; centre = 150. Delay = 400 + LFO * depth.",
									"patching_rect": [
										860.0,
										100.0,
										360.0,
										45.0
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-101",
										1
									],
									"source": [
										"obj-100",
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
										"obj-101",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-103",
										0
									],
									"source": [
										"obj-102",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-104",
										0
									],
									"source": [
										"obj-103",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-105",
										0
									],
									"source": [
										"obj-104",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-106",
										1
									],
									"source": [
										"obj-105",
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
									"order": 1,
									"source": [
										"obj-106",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-64",
										1
									],
									"order": 0,
									"source": [
										"obj-106",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-65",
										1
									],
									"source": [
										"obj-20",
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
									"source": [
										"obj-32",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-34",
										1
									],
									"source": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-35",
										0
									],
									"order": 0,
									"source": [
										"obj-34",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-48",
										0
									],
									"order": 1,
									"source": [
										"obj-34",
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
									"source": [
										"obj-35",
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
										"obj-36",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-38",
										1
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
										"obj-39",
										0
									],
									"order": 0,
									"source": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-48",
										1
									],
									"order": 1,
									"source": [
										"obj-38",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-36",
										1
									],
									"source": [
										"obj-39",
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
										"obj-40",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-42",
										1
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
									"order": 0,
									"source": [
										"obj-42",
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
									"order": 1,
									"source": [
										"obj-42",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-40",
										1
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
										"obj-46",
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
										"obj-46",
										1
									],
									"source": [
										"obj-45",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-47",
										0
									],
									"order": 0,
									"source": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-49",
										1
									],
									"order": 1,
									"source": [
										"obj-46",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-44",
										1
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
										"obj-50",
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
										"obj-51",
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
										"obj-52",
										1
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
										"obj-53",
										1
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
										"obj-95",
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
										"obj-96",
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
										"obj-4",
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
										"obj-7",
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
										"obj-58",
										0
									],
									"source": [
										"obj-56",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-77",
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
										"obj-62",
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
										"obj-62",
										1
									],
									"source": [
										"obj-61",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-66",
										0
									],
									"order": 1,
									"source": [
										"obj-62",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-69",
										0
									],
									"order": 0,
									"source": [
										"obj-62",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-74",
										0
									],
									"order": 2,
									"source": [
										"obj-62",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-64",
										0
									],
									"order": 1,
									"source": [
										"obj-63",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-65",
										0
									],
									"order": 0,
									"source": [
										"obj-63",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-67",
										1
									],
									"source": [
										"obj-64",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-70",
										1
									],
									"source": [
										"obj-65",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-67",
										0
									],
									"source": [
										"obj-66",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-68",
										0
									],
									"order": 0,
									"source": [
										"obj-67",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-72",
										0
									],
									"order": 1,
									"source": [
										"obj-67",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-66",
										1
									],
									"source": [
										"obj-68",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-70",
										0
									],
									"source": [
										"obj-69",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-71",
										0
									],
									"order": 0,
									"source": [
										"obj-70",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-72",
										1
									],
									"order": 1,
									"source": [
										"obj-70",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-69",
										1
									],
									"source": [
										"obj-71",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-73",
										0
									],
									"source": [
										"obj-72",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-74",
										1
									],
									"source": [
										"obj-73",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-75",
										0
									],
									"source": [
										"obj-74",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-76",
										1
									],
									"source": [
										"obj-75",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-78",
										0
									],
									"source": [
										"obj-76",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-60",
										0
									],
									"order": 1,
									"source": [
										"obj-77",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-61",
										0
									],
									"order": 0,
									"source": [
										"obj-77",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-79",
										0
									],
									"source": [
										"obj-78",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-80",
										0
									],
									"source": [
										"obj-79",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-106",
										0
									],
									"source": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-81",
										0
									],
									"source": [
										"obj-80",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-82",
										0
									],
									"source": [
										"obj-81",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-86",
										0
									],
									"source": [
										"obj-82",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-84",
										0
									],
									"source": [
										"obj-83",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-85",
										0
									],
									"source": [
										"obj-84",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-86",
										1
									],
									"source": [
										"obj-85",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-87",
										0
									],
									"source": [
										"obj-86",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-101",
										0
									],
									"order": 0,
									"source": [
										"obj-87",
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
									"order": 5,
									"source": [
										"obj-87",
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
									"order": 3,
									"source": [
										"obj-87",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-40",
										0
									],
									"order": 2,
									"source": [
										"obj-87",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-44",
										0
									],
									"order": 1,
									"source": [
										"obj-87",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-52",
										0
									],
									"order": 4,
									"source": [
										"obj-87",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-89",
										0
									],
									"source": [
										"obj-88",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-90",
										0
									],
									"source": [
										"obj-89",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-91",
										0
									],
									"source": [
										"obj-90",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-92",
										0
									],
									"source": [
										"obj-91",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-93",
										0
									],
									"source": [
										"obj-92",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-94",
										0
									],
									"source": [
										"obj-93",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-95",
										1
									],
									"order": 1,
									"source": [
										"obj-94",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-96",
										1
									],
									"order": 0,
									"source": [
										"obj-94",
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
										"obj-95",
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
										"obj-96",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-98",
										0
									],
									"source": [
										"obj-97",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-99",
										0
									],
									"source": [
										"obj-98",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-100",
										0
									],
									"source": [
										"obj-99",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"roll_scale",
										0
									],
									"source": [
										"p_roll",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"roll_scale",
										0
									],
									"destination": [
										"obj-99",
										1
									]
								}
							}
						]
					}
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-30",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						350.0,
						370.0,
						450.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						350.0,
						370.0,
						450.0,
						20.0
					],
					"text": "Double-click gen~ drumstick_fx to inspect the effect wiring.",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-31",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						560.0,
						285.0,
						520.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						560.0,
						285.0,
						520.0,
						20.0
					],
					"text": "gen~ = project instrument: 2 resonators, tanh + lo-fi, chorus, reverb, 140 BPM pump",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"display_range": [
						-70.0,
						3.0
					],
					"id": "obj-32",
					"lastchannelcount": 0,
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"orientation": 1,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"parameter_enable": 1,
					"patching_rect": [
						350.0,
						532.0,
						167.0,
						47.0
					],
					"presentation": 1,
					"presentation_rect": [
						350.0,
						532.0,
						167.0,
						47.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_initial": [
								-12.0
							],
							"parameter_initial_enable": 1,
							"parameter_longname": "WET",
							"parameter_mmax": 0.0,
							"parameter_mmin": -70.0,
							"parameter_modmode": 3,
							"parameter_shortname": "WET",
							"parameter_type": 0,
							"parameter_unitstyle": 4
						}
					},
					"varname": "wet_gain"
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-33",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						350.0,
						491.0,
						190.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						350.0,
						491.0,
						190.0,
						20.0
					],
					"text": "WET LEVEL (dB)",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-34",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						350.0,
						623.0,
						135.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						350.0,
						623.0,
						135.0,
						22.0
					],
					"text": "loadmess -12.",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"display_range": [
						-70.0,
						3.0
					],
					"id": "obj-35",
					"lastchannelcount": 0,
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"orientation": 1,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"parameter_enable": 1,
					"patching_rect": [
						565.0,
						532.0,
						167.0,
						47.0
					],
					"presentation": 1,
					"presentation_rect": [
						565.0,
						532.0,
						167.0,
						47.0
					],
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_initial": [
								-18.0
							],
							"parameter_initial_enable": 1,
							"parameter_longname": "DRY",
							"parameter_mmax": 0.0,
							"parameter_mmin": -70.0,
							"parameter_modmode": 3,
							"parameter_shortname": "DRY",
							"parameter_type": 0,
							"parameter_unitstyle": 4
						}
					},
					"varname": "dry_gain"
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-36",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						565.0,
						491.0,
						190.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						565.0,
						491.0,
						190.0,
						20.0
					],
					"text": "DRY LEVEL (dB)",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-37",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						565.0,
						623.0,
						135.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						565.0,
						623.0,
						135.0,
						22.0
					],
					"text": "loadmess -18.",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-38",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						460.0,
						675.0,
						50.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						460.0,
						675.0,
						50.0,
						22.0
					],
					"text": "+~",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-39",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						565.0,
						675.0,
						144.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						565.0,
						675.0,
						144.0,
						22.0
					],
					"text": "clip~ -0.88 0.88",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-40",
					"local": 1,
					"maxclass": "ezdac~",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [
						760.0,
						655.0,
						45.0,
						45.0
					],
					"presentation": 1,
					"presentation_rect": [
						760.0,
						655.0,
						45.0,
						45.0
					]
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-41",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						742.0,
						710.0,
						90.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						742.0,
						710.0,
						90.0,
						20.0
					],
					"text": "AUDIO",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"fontface": 1,
					"fontsize": 12.0,
					"id": "obj-42",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						825.0,
						370.0,
						430.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						825.0,
						370.0,
						430.0,
						20.0
					],
					"text": "PROCESSED SOUND: waveform / spectrum",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"automatic": 1,
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fgcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					],
					"id": "obj-43",
					"maxclass": "scope~",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [
						825.0,
						420.0,
						168.0,
						128.0
					],
					"presentation": 1,
					"presentation_rect": [
						825.0,
						420.0,
						168.0,
						128.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"id": "obj-44",
					"logfreq": 1,
					"maxclass": "spectroscope~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1020.0,
						420.0,
						238.0,
						128.0
					],
					"presentation": 1,
					"presentation_rect": [
						1020.0,
						420.0,
						238.0,
						128.0
					]
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-45",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						945.0,
						592.0,
						290.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						945.0,
						592.0,
						290.0,
						20.0
					],
					"text": "RECORD MIX: open -> 1 -> 0",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgcolor2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_angle": 270.0,
					"bgfillcolor_autogradient": 0.0,
					"bgfillcolor_color": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color1": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_proportion": 0.5,
					"bgfillcolor_type": "color",
					"fontsize": 12.0,
					"gradient": 1,
					"id": "obj-46",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						945.0,
						631.0,
						64.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						945.0,
						631.0,
						64.0,
						22.0
					],
					"text": "open",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgcolor2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_angle": 270.0,
					"bgfillcolor_autogradient": 0.0,
					"bgfillcolor_color": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color1": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_proportion": 0.5,
					"bgfillcolor_type": "color",
					"fontsize": 12.0,
					"gradient": 1,
					"id": "obj-47",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1036.0,
						631.0,
						43.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						1036.0,
						631.0,
						43.0,
						22.0
					],
					"text": "1",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgcolor2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_angle": 270.0,
					"bgfillcolor_autogradient": 0.0,
					"bgfillcolor_color": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color1": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_color2": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"bgfillcolor_proportion": 0.5,
					"bgfillcolor_type": "color",
					"fontsize": 12.0,
					"gradient": 1,
					"id": "obj-48",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1110.0,
						631.0,
						43.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						1110.0,
						631.0,
						43.0,
						22.0
					],
					"text": "0",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"fontsize": 12.0,
					"id": "obj-49",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						945.0,
						689.0,
						120.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						945.0,
						689.0,
						120.0,
						22.0
					],
					"text": "sfrecord~ 2",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"fontsize": 12.0,
					"id": "obj-50",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						25.0,
						748.0,
						1230.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						748.0,
						1230.0,
						20.0
					],
					"text": "START: turn AUDIO on; open demo_strikes.wav; turn FILE PLAY on. Mic: choose Mic / contact mic and wear headphones. Daisy: keep mydef.json beside this patch, then use Oopsy to upload.",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-60",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						460.0,
						705.0,
						50.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						460.0,
						705.0,
						50.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "+~",
					"outlettype": [
						"signal"
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-61",
					"maxclass": "newobj",
					"numinlets": 3,
					"numoutlets": 1,
					"patching_rect": [
						565.0,
						705.0,
						144.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						565.0,
						705.0,
						144.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "clip~ -0.88 0.88",
					"outlettype": [
						"signal"
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-70",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						560.0,
						105.0,
						520.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						560.0,
						105.0,
						520.0,
						20.0
					],
					"fontsize": 12.0,
					"text": "DRUMSTICK MOTION: test the sensor mappings without the Daisy",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					],
					"fontface": 1
				}
			},
			{
				"box": {
					"id": "obj-71",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						560.0,
						135.0,
						175.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						560.0,
						135.0,
						175.0,
						20.0
					],
					"fontsize": 12.0,
					"text": "tilt_pitch 0-1 (55-880 Hz)",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-81",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						560.0,
						160.0,
						90.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						560.0,
						160.0,
						90.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "loadmess 0.5",
					"outlettype": [
						""
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-91",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						560.0,
						195.0,
						70.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						560.0,
						195.0,
						70.0,
						22.0
					],
					"fontsize": 12.0,
					"outlettype": [
						"",
						"bang"
					],
					"minimum": 0.0,
					"maximum": 1.0,
					"parameter_enable": 0,
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-101",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						560.0,
						230.0,
						130.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						560.0,
						230.0,
						130.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "prepend tilt_pitch",
					"outlettype": [
						""
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-72",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						740.0,
						135.0,
						175.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						740.0,
						135.0,
						175.0,
						20.0
					],
					"fontsize": 12.0,
					"text": "tilt_roll 0-1 (chorus depth)",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-82",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						740.0,
						160.0,
						90.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						740.0,
						160.0,
						90.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "loadmess 0.5",
					"outlettype": [
						""
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-92",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						740.0,
						195.0,
						70.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						740.0,
						195.0,
						70.0,
						22.0
					],
					"fontsize": 12.0,
					"outlettype": [
						"",
						"bang"
					],
					"minimum": 0.0,
					"maximum": 1.0,
					"parameter_enable": 0,
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-102",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						740.0,
						230.0,
						130.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						740.0,
						230.0,
						130.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "prepend tilt_roll",
					"outlettype": [
						""
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-73",
					"maxclass": "comment",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						920.0,
						135.0,
						175.0,
						20.0
					],
					"presentation": 1,
					"presentation_rect": [
						920.0,
						135.0,
						175.0,
						20.0
					],
					"fontsize": 12.0,
					"text": "base_freq (Hz)",
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-83",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						920.0,
						160.0,
						90.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						920.0,
						160.0,
						90.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "loadmess 220.0",
					"outlettype": [
						""
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-93",
					"maxclass": "flonum",
					"numinlets": 1,
					"numoutlets": 2,
					"patching_rect": [
						920.0,
						195.0,
						70.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						920.0,
						195.0,
						70.0,
						22.0
					],
					"fontsize": 12.0,
					"outlettype": [
						"",
						"bang"
					],
					"minimum": 50.0,
					"maximum": 2000.0,
					"parameter_enable": 0,
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-103",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						920.0,
						230.0,
						130.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						920.0,
						230.0,
						130.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "prepend base_freq",
					"outlettype": [
						""
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-110",
					"maxclass": "newobj",
					"numinlets": 1,
					"numoutlets": 1,
					"patching_rect": [
						25.0,
						615.0,
						60.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						615.0,
						60.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "loadbang",
					"outlettype": [
						"bang"
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			},
			{
				"box": {
					"id": "obj-111",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"patching_rect": [
						25.0,
						645.0,
						318.0,
						22.0
					],
					"presentation": 1,
					"presentation_rect": [
						25.0,
						645.0,
						318.0,
						22.0
					],
					"fontsize": 12.0,
					"text": "target mydef.json, blocksize 48, samplerate 48khz, boost 1",
					"outlettype": [
						""
					],
					"bgcolor": [
						0.117647058823529,
						0.117647058823529,
						0.117647058823529,
						1.0
					],
					"textcolor": [
						0.933333333333333,
						0.933333333333333,
						0.933333333333333,
						1.0
					]
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-11",
						0
					],
					"midpoints": [
						34.5,
						355.0,
						215.0,
						355.0,
						215.0,
						310.0,
						234.5,
						310.0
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
						"obj-13",
						0
					],
					"midpoints": [
						234.5,
						400.0,
						34.5,
						400.0
					],
					"source": [
						"obj-11",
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
					"midpoints": [
						34.5,
						395.0,
						15.0,
						395.0,
						15.0,
						310.0,
						34.5,
						310.0
					],
					"source": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-29",
						0
					],
					"midpoints": [
						34.5,
						450.0,
						340.0,
						450.0,
						340.0,
						410.0,
						359.5,
						410.0
					],
					"source": [
						"obj-13",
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
					"midpoints": [
						359.5,
						450.0,
						340.0,
						450.0,
						340.0,
						520.0,
						359.5,
						520.0
					],
					"order": 2,
					"source": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-8",
						0
					],
					"midpoints": [
						34.5,
						140.0,
						15.0,
						140.0,
						15.0,
						250.0,
						34.5,
						250.0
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
						"obj-38",
						0
					],
					"midpoints": [
						359.5,
						590.0,
						340.0,
						590.0,
						340.0,
						665.0,
						469.5,
						665.0
					],
					"source": [
						"obj-32",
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
					"midpoints": [
						359.5,
						655.0,
						340.0,
						655.0,
						340.0,
						520.0,
						359.5,
						520.0
					],
					"source": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-35",
						0
					],
					"midpoints": [
						574.5,
						655.0,
						555.0,
						655.0,
						555.0,
						520.0,
						574.5,
						520.0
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
						"obj-39",
						0
					],
					"midpoints": [
						469.5,
						705.0,
						515.0,
						705.0,
						515.0,
						665.0,
						574.5,
						665.0
					],
					"source": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-40",
						0
					],
					"midpoints": [
						574.5,
						705.0,
						750.0,
						705.0,
						750.0,
						645.0,
						769.5,
						645.0
					],
					"order": 2,
					"source": [
						"obj-39",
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
					"midpoints": [
						574.5,
						705.0,
						935.0,
						705.0,
						935.0,
						680.0,
						954.5,
						680.0
					],
					"order": 0,
					"source": [
						"obj-39",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-8",
						0
					],
					"midpoints": [
						34.5,
						185.0,
						15.0,
						185.0,
						15.0,
						250.0,
						34.5,
						250.0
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
						"obj-49",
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
						"obj-49",
						0
					],
					"midpoints": [
						1045.5,
						665.0,
						1040.0,
						665.0,
						1040.0,
						670.0,
						954.5,
						670.0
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
					"midpoints": [
						1119.5,
						670.0,
						954.5,
						670.0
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
						"obj-13",
						2
					],
					"order": 1,
					"source": [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-8",
						0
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
						"obj-13",
						1
					],
					"midpoints": [
						34.5,
						290.0,
						15.0,
						290.0,
						15.0,
						410.0,
						137.0,
						410.0
					],
					"source": [
						"obj-8",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						1
					],
					"destination": [
						"obj-32",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-35",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						1
					],
					"destination": [
						"obj-38",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-38",
						1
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
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						1
					],
					"destination": [
						"obj-60",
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
						"obj-61",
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
						"obj-40",
						1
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
						"obj-49",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-39",
						0
					],
					"destination": [
						"obj-43",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-39",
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
						"obj-81",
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
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-82",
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
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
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
						"obj-103",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-103",
						0
					],
					"destination": [
						"obj-29",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-110",
						0
					],
					"destination": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-111",
						0
					],
					"destination": [
						"obj-51",
						0
					]
				}
			}
		],
		"parameters": {
			"obj-32": [
				"WET",
				"WET",
				0
			],
			"obj-35": [
				"DRY",
				"DRY",
				0
			],
			"obj-51::obj-32": [
				"live.text[2]",
				"FILTER",
				0
			],
			"obj-51::obj-33": [
				"live.text[1]",
				"FILTER",
				0
			],
			"obj-51::obj-34": [
				"live.text[3]",
				"FILTER",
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
					]
				}
			},
			"inherited_shortname": 1
		},
		"dependency_cache": [
			{
				"name": "oopsy.maxpat",
				"bootpath": "~/Documents/Max 9/Packages/oopsy/patchers",
				"patcherrelativepath": "../Documents/Max 9/Packages/oopsy/patchers",
				"type": "JSON",
				"implicit": 1
			},
			{
				"name": "oopsy.node4max.js",
				"bootpath": "~/Documents/Max 9/Packages/oopsy/javascript",
				"patcherrelativepath": "../Documents/Max 9/Packages/oopsy/javascript",
				"type": "TEXT",
				"implicit": 1
			},
			{
				"name": "oopsy.snoop.js",
				"bootpath": "~/Documents/Max 9/Packages/oopsy/javascript",
				"patcherrelativepath": "../Documents/Max 9/Packages/oopsy/javascript",
				"type": "TEXT",
				"implicit": 1
			}
		],
		"autosave": 0,
		"bgcolor": [
			0.235294117647059,
			0.235294117647059,
			0.235294117647059,
			1.0
		],
		"editing_bgcolor": [
			0.235294117647059,
			0.235294117647059,
			0.235294117647059,
			1.0
		]
	}
}