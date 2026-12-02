{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 0,
			"revision" : 8,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 250.0, 93.0, 1156.0, 702.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "Drumstick effects example: stereo delay gen~ (drumstick_fx) with File/Mic input, motion test controls, wet/dry mix, scope, recording and Oopsy upload.",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-55",
					"maxclass" : "ezadc~",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "signal" ],
					"patching_rect" : [ 350.0, 175.0, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"args" : [ "pod" ],
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-51",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "oopsy.maxpat",
					"numinlets" : 1,
					"numoutlets" : 0,
					"offset" : [ 0.0, 0.0 ],
					"patching_rect" : [ 42.5, 475.0, 130.0, 128.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 12.0,
					"id" : "obj-1",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 25.0, 15.0, 1000.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 15.0, 1000.0, 20.0 ],
					"text" : "DRUMSTICK  /  AUDIO EFFECTS EXAMPLE",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 12.0,
					"id" : "obj-2",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 25.0, 63.0, 280.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 63.0, 280.0, 20.0 ],
					"text" : "INPUT: audio file or ADC 1",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgcolor2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0.0,
					"bgfillcolor_color" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color1" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_proportion" : 0.5,
					"bgfillcolor_type" : "color",
					"fontsize" : 12.0,
					"gradient" : 1,
					"id" : "obj-3",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 25.0, 105.0, 190.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 105.0, 190.0, 22.0 ],
					"text" : "open demo_strikes.wav",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgcolor2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0.0,
					"bgfillcolor_color" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color1" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_proportion" : 0.5,
					"bgfillcolor_type" : "color",
					"fontsize" : 12.0,
					"gradient" : 1,
					"id" : "obj-4",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 25.0, 151.0, 54.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 151.0, 54.0, 22.0 ],
					"text" : "open",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-5",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 88.0, 151.0, 195.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 88.0, 151.0, 195.0, 20.0 ],
					"text" : "choose your own file",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"checkedcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ],
					"id" : "obj-6",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 25.0, 199.0, 25.0, 25.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 199.0, 25.0, 25.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-7",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 65.0, 200.0, 180.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 65.0, 200.0, 180.0, 20.0 ],
					"text" : "FILE PLAY / STOP",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-8",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "bang" ],
					"patching_rect" : [ 25.0, 259.0, 144.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 259.0, 144.0, 22.0 ],
					"text" : "sfplay~ 1 @loop 1",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color1" : [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
					"bgfillcolor_color2" : [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
					"bgfillcolor_type" : "color",
					"fontsize" : 12.0,
					"id" : "obj-10",
					"items" : [ "File", ",", "Mic / contact mic" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 25.0, 322.0, 165.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 322.0, 165.0, 22.0 ],
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-11",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 225.0, 322.0, 45.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 225.0, 322.0, 45.0, 22.0 ],
					"text" : "+ 1",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-12",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 25.0, 365.0, 110.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 365.0, 110.0, 22.0 ],
					"text" : "loadmess 0",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-13",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 25.0, 420.0, 224.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 420.0, 224.0, 22.0 ],
					"text" : "selector~ 2 1 @ramptime 20",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-29",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 0,
							"revision" : 8,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "dsp.gen",
						"rect" : [ 250.0, 93.0, 1100.0, 640.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"boxes" : [ 							{
								"box" : 								{
									"id" : "c_time",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 40.0, 10.0, 300.0, 20.0 ],
									"text" : "DELAY TIME: 50 + 500 x tilt_pitch ms"
								}

							}
, 							{
								"box" : 								{
									"id" : "p_time",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 35.0, 286.0, 22.0 ],
									"text" : "param tilt_pitch 0.5 @min 0 @max 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "t_mul",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 70.0, 54.0, 22.0 ],
									"text" : "* 500"
								}

							}
, 							{
								"box" : 								{
									"id" : "t_add",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 100.0, 46.0, 22.0 ],
									"text" : "+ 50"
								}

							}
, 							{
								"box" : 								{
									"id" : "t_smp",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 130.0, 86.0, 22.0 ],
									"text" : "mstosamps"
								}

							}
, 							{
								"box" : 								{
									"id" : "tR_mul",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 160.0, 160.0, 54.0, 22.0 ],
									"text" : "* 1.5"
								}

							}
, 							{
								"box" : 								{
									"id" : "c_fb",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 360.0, 10.0, 260.0, 20.0 ],
									"text" : "FEEDBACK: 0.7 x tilt_roll"
								}

							}
, 							{
								"box" : 								{
									"id" : "p_fb",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 360.0, 35.0, 278.0, 22.0 ],
									"text" : "param tilt_roll 0.5 @min 0 @max 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "fb_mul",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 360.0, 70.0, 54.0, 22.0 ],
									"text" : "* 0.7"
								}

							}
, 							{
								"box" : 								{
									"id" : "c_tone",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 660.0, 10.0, 420.0, 20.0 ],
									"text" : "TONE: low-pass in the feedback, a = 1 - exp(-2pi x tone / sr)"
								}

							}
, 							{
								"box" : 								{
									"id" : "p_tone",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 660.0, 35.0, 294.0, 22.0 ],
									"text" : "param tone 4000 @min 200 @max 12000"
								}

							}
, 							{
								"box" : 								{
									"id" : "sr",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 900.0, 70.0, 94.0, 22.0 ],
									"text" : "samplerate"
								}

							}
, 							{
								"box" : 								{
									"id" : "tone_w",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 660.0, 70.0, 94.0, 22.0 ],
									"text" : "* 6.283185"
								}

							}
, 							{
								"box" : 								{
									"id" : "tone_div",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 660.0, 100.0, 40.0, 22.0 ],
									"text" : "/"
								}

							}
, 							{
								"box" : 								{
									"id" : "tone_neg",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 660.0, 130.0, 46.0, 22.0 ],
									"text" : "* -1"
								}

							}
, 							{
								"box" : 								{
									"id" : "tone_exp",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 660.0, 160.0, 40.0, 22.0 ],
									"text" : "exp"
								}

							}
, 							{
								"box" : 								{
									"id" : "tone_a",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 660.0, 190.0, 46.0, 22.0 ],
									"text" : "!- 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "in1",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 250.0, 46.0, 22.0 ],
									"text" : "in 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "c_L",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 40.0, 290.0, 260.0, 20.0 ],
									"text" : "LEFT ECHO"
								}

							}
, 							{
								"box" : 								{
									"id" : "addL",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 320.0, 40.0, 22.0 ],
									"text" : "+"
								}

							}
, 							{
								"box" : 								{
									"id" : "delL",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 360.0, 102.0, 22.0 ],
									"text" : "delay 96000"
								}

							}
, 							{
								"box" : 								{
									"id" : "histL",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 240.0, 400.0, 70.0, 22.0 ],
									"text" : "history"
								}

							}
, 							{
								"box" : 								{
									"id" : "mixL",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 440.0, 40.0, 22.0 ],
									"text" : "mix"
								}

							}
, 							{
								"box" : 								{
									"id" : "fbmL",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 240.0, 480.0, 40.0, 22.0 ],
									"text" : "*"
								}

							}
, 							{
								"box" : 								{
									"id" : "clipL",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 520.0, 86.0, 22.0 ],
									"text" : "clip -1 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "outL",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 40.0, 560.0, 54.0, 22.0 ],
									"text" : "out 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "c_R",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 460.0, 290.0, 260.0, 20.0 ],
									"text" : "RIGHT ECHO (1.5 x later)"
								}

							}
, 							{
								"box" : 								{
									"id" : "addR",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 460.0, 320.0, 40.0, 22.0 ],
									"text" : "+"
								}

							}
, 							{
								"box" : 								{
									"id" : "delR",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 460.0, 360.0, 102.0, 22.0 ],
									"text" : "delay 96000"
								}

							}
, 							{
								"box" : 								{
									"id" : "histR",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 660.0, 400.0, 70.0, 22.0 ],
									"text" : "history"
								}

							}
, 							{
								"box" : 								{
									"id" : "mixR",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 460.0, 440.0, 40.0, 22.0 ],
									"text" : "mix"
								}

							}
, 							{
								"box" : 								{
									"id" : "fbmR",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 660.0, 480.0, 40.0, 22.0 ],
									"text" : "*"
								}

							}
, 							{
								"box" : 								{
									"id" : "clipR",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 460.0, 520.0, 86.0, 22.0 ],
									"text" : "clip -1 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "outR",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 460.0, 560.0, 54.0, 22.0 ],
									"text" : "out 2"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "delL", 0 ],
									"source" : [ "addL", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "delR", 0 ],
									"source" : [ "addR", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "outL", 0 ],
									"source" : [ "clipL", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "outR", 0 ],
									"source" : [ "clipR", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "clipL", 0 ],
									"order" : 1,
									"source" : [ "delL", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "mixL", 1 ],
									"order" : 0,
									"source" : [ "delL", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "clipR", 0 ],
									"order" : 1,
									"source" : [ "delR", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "mixR", 1 ],
									"order" : 0,
									"source" : [ "delR", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "fbmL", 1 ],
									"order" : 1,
									"source" : [ "fb_mul", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "fbmR", 1 ],
									"order" : 0,
									"source" : [ "fb_mul", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "addL", 1 ],
									"source" : [ "fbmL", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "addR", 1 ],
									"source" : [ "fbmR", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "mixL", 0 ],
									"source" : [ "histL", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "mixR", 0 ],
									"source" : [ "histR", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "addL", 0 ],
									"order" : 1,
									"source" : [ "in1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "addR", 0 ],
									"order" : 0,
									"source" : [ "in1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "fbmL", 0 ],
									"order" : 0,
									"source" : [ "mixL", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "histL", 0 ],
									"order" : 1,
									"source" : [ "mixL", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "fbmR", 0 ],
									"order" : 0,
									"source" : [ "mixR", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "histR", 0 ],
									"order" : 1,
									"source" : [ "mixR", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "fb_mul", 0 ],
									"source" : [ "p_fb", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "t_mul", 0 ],
									"source" : [ "p_time", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "tone_w", 0 ],
									"source" : [ "p_tone", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "tone_div", 1 ],
									"source" : [ "sr", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "delR", 1 ],
									"source" : [ "tR_mul", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "t_smp", 0 ],
									"source" : [ "t_add", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "t_add", 0 ],
									"source" : [ "t_mul", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "delL", 1 ],
									"order" : 1,
									"source" : [ "t_smp", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "tR_mul", 0 ],
									"order" : 0,
									"source" : [ "t_smp", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "mixL", 2 ],
									"order" : 1,
									"source" : [ "tone_a", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "mixR", 2 ],
									"order" : 0,
									"source" : [ "tone_a", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "tone_neg", 0 ],
									"source" : [ "tone_div", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "tone_a", 0 ],
									"source" : [ "tone_exp", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "tone_exp", 0 ],
									"source" : [ "tone_neg", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "tone_div", 0 ],
									"source" : [ "tone_w", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 350.0, 420.0, 168.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 350.0, 420.0, 168.0, 22.0 ],
					"saved_object_attributes" : 					{
						"exportfolder" : "Macintosh HD:/Users/qinyitian/Downloads/",
						"exportname" : "4070datt_20_281_29"
					}
,
					"text" : "gen~",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ],
					"varname" : "4070datt_20_281_29"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-30",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 350.0, 370.0, 450.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 350.0, 370.0, 450.0, 20.0 ],
					"text" : "Double-click gen~ drumstick_fx to inspect the delay patch.",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-31",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 560.0, 285.0, 520.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 560.0, 285.0, 520.0, 20.0 ],
					"text" : "gen~ drumstick_fx = stereo delay: L echo = time, R echo = 1.5 x time, filtered feedback",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"display_range" : [ -70.0, 3.0 ],
					"id" : "obj-32",
					"lastchannelcount" : 0,
					"maxclass" : "live.gain~",
					"numinlets" : 2,
					"numoutlets" : 5,
					"orientation" : 1,
					"outlettype" : [ "signal", "signal", "", "float", "list" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 350.0, 532.0, 167.0, 47.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 350.0, 532.0, 167.0, 47.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ -12.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "WET",
							"parameter_mmax" : 0.0,
							"parameter_mmin" : -70.0,
							"parameter_modmode" : 3,
							"parameter_shortname" : "WET",
							"parameter_type" : 0,
							"parameter_unitstyle" : 4
						}

					}
,
					"varname" : "wet_gain"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-33",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 350.0, 491.0, 190.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 350.0, 491.0, 190.0, 20.0 ],
					"text" : "WET LEVEL (dB)",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-34",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 350.0, 623.0, 135.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 350.0, 623.0, 135.0, 22.0 ],
					"text" : "loadmess -12.",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"display_range" : [ -70.0, 3.0 ],
					"id" : "obj-35",
					"lastchannelcount" : 0,
					"maxclass" : "live.gain~",
					"numinlets" : 2,
					"numoutlets" : 5,
					"orientation" : 1,
					"outlettype" : [ "signal", "signal", "", "float", "list" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 565.0, 532.0, 167.0, 47.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 565.0, 532.0, 167.0, 47.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ -18.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "DRY",
							"parameter_mmax" : 0.0,
							"parameter_mmin" : -70.0,
							"parameter_modmode" : 3,
							"parameter_shortname" : "DRY",
							"parameter_type" : 0,
							"parameter_unitstyle" : 4
						}

					}
,
					"varname" : "dry_gain"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-36",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 565.0, 491.0, 190.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 565.0, 491.0, 190.0, 20.0 ],
					"text" : "DRY LEVEL (dB)",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-37",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 565.0, 623.0, 135.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 565.0, 623.0, 135.0, 22.0 ],
					"text" : "loadmess -18.",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-38",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 460.0, 675.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 460.0, 675.0, 50.0, 22.0 ],
					"text" : "+~",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-39",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 565.0, 675.0, 144.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 565.0, 675.0, 144.0, 22.0 ],
					"text" : "clip~ -0.88 0.88",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-40",
					"local" : 1,
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 760.0, 655.0, 45.0, 45.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 760.0, 655.0, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-41",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 742.0, 710.0, 90.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 742.0, 710.0, 90.0, 20.0 ],
					"text" : "AUDIO",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 12.0,
					"id" : "obj-42",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 825.0, 370.0, 430.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 825.0, 370.0, 430.0, 20.0 ],
					"text" : "PROCESSED SOUND: waveform / spectrum",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"automatic" : 1,
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fgcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ],
					"id" : "obj-43",
					"maxclass" : "scope~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 825.0, 420.0, 168.0, 128.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 825.0, 420.0, 168.0, 128.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"id" : "obj-44",
					"logfreq" : 1,
					"maxclass" : "spectroscope~",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1020.0, 420.0, 238.0, 128.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1020.0, 420.0, 238.0, 128.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-45",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 945.0, 592.0, 290.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 945.0, 592.0, 290.0, 20.0 ],
					"text" : "RECORD MIX: open -> 1 -> 0",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgcolor2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0.0,
					"bgfillcolor_color" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color1" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_proportion" : 0.5,
					"bgfillcolor_type" : "color",
					"fontsize" : 12.0,
					"gradient" : 1,
					"id" : "obj-46",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 945.0, 631.0, 64.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 945.0, 631.0, 64.0, 22.0 ],
					"text" : "open",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgcolor2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0.0,
					"bgfillcolor_color" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color1" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_proportion" : 0.5,
					"bgfillcolor_type" : "color",
					"fontsize" : 12.0,
					"gradient" : 1,
					"id" : "obj-47",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1036.0, 631.0, 43.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1036.0, 631.0, 43.0, 22.0 ],
					"text" : "1",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgcolor2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0.0,
					"bgfillcolor_color" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color1" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color2" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_proportion" : 0.5,
					"bgfillcolor_type" : "color",
					"fontsize" : 12.0,
					"gradient" : 1,
					"id" : "obj-48",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1110.0, 631.0, 43.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1110.0, 631.0, 43.0, 22.0 ],
					"text" : "0",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-49",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 945.0, 689.0, 120.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 945.0, 689.0, 120.0, 22.0 ],
					"text" : "sfrecord~ 2",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-60",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 460.0, 705.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 460.0, 705.0, 50.0, 22.0 ],
					"text" : "+~",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-61",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 565.0, 705.0, 144.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 565.0, 705.0, 144.0, 22.0 ],
					"text" : "clip~ -0.88 0.88",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 12.0,
					"id" : "obj-70",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 560.0, 105.0, 520.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 560.0, 105.0, 520.0, 20.0 ],
					"text" : "DRUMSTICK MOTION: test the sensor mappings without the Daisy",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-71",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 560.0, 135.0, 175.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 560.0, 135.0, 175.0, 20.0 ],
					"text" : "tilt_pitch 0-1 (delay 50-550 ms)",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-81",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 560.0, 160.0, 90.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 560.0, 160.0, 90.0, 22.0 ],
					"text" : "loadmess 0.5",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"format" : 6,
					"id" : "obj-91",
					"maxclass" : "flonum",
					"maximum" : 1.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 560.0, 195.0, 70.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 560.0, 195.0, 70.0, 22.0 ],
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-101",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 560.0, 230.0, 130.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 560.0, 230.0, 130.0, 22.0 ],
					"text" : "prepend tilt_pitch",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-72",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 740.0, 135.0, 175.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 740.0, 135.0, 175.0, 20.0 ],
					"text" : "tilt_roll 0-1 (feedback 0-0.7)",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-82",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 740.0, 160.0, 90.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 740.0, 160.0, 90.0, 22.0 ],
					"text" : "loadmess 0.5",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"format" : 6,
					"id" : "obj-92",
					"maxclass" : "flonum",
					"maximum" : 1.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 740.0, 195.0, 70.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 740.0, 195.0, 70.0, 22.0 ],
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-102",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 740.0, 230.0, 130.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 740.0, 230.0, 130.0, 22.0 ],
					"text" : "prepend tilt_roll",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-73",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 920.0, 135.0, 175.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 920.0, 135.0, 175.0, 20.0 ],
					"text" : "tone (Hz, feedback filter)",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-83",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 920.0, 160.0, 93.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 920.0, 160.0, 93.0, 22.0 ],
					"text" : "loadmess 4000.",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"format" : 6,
					"id" : "obj-93",
					"maxclass" : "flonum",
					"maximum" : 12000.0,
					"minimum" : 200.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 920.0, 195.0, 70.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 920.0, 195.0, 70.0, 22.0 ],
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-103",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 920.0, 230.0, 130.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 920.0, 230.0, 130.0, 22.0 ],
					"text" : "prepend tone",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"fontsize" : 12.0,
					"id" : "obj-110",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 25.0, 615.0, 60.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 615.0, 60.0, 22.0 ],
					"text" : "loadbang",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgcolor2" : [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
					"bgfillcolor_autogradient" : 0.0,
					"bgfillcolor_color" : [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
					"bgfillcolor_color1" : [ 0.117647058823529, 0.117647058823529, 0.117647058823529, 1.0 ],
					"bgfillcolor_color2" : [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
					"bgfillcolor_type" : "gradient",
					"fontsize" : 12.0,
					"gradient" : 1,
					"id" : "obj-111",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 25.0, 645.0, 321.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 25.0, 645.0, 321.0, 22.0 ],
					"text" : "target mydef.json, blocksize 48, samplerate 48khz, boost 1",
					"textcolor" : [ 0.933333333333333, 0.933333333333333, 0.933333333333333, 1.0 ]
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-11", 0 ],
					"midpoints" : [ 34.5, 355.0, 215.0, 355.0, 215.0, 310.0, 234.5, 310.0 ],
					"source" : [ "obj-10", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-29", 0 ],
					"source" : [ "obj-101", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-29", 0 ],
					"source" : [ "obj-102", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-29", 0 ],
					"source" : [ "obj-103", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-13", 0 ],
					"midpoints" : [ 234.5, 400.0, 34.5, 400.0 ],
					"source" : [ "obj-11", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-111", 0 ],
					"source" : [ "obj-110", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-51", 0 ],
					"source" : [ "obj-111", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-10", 0 ],
					"midpoints" : [ 34.5, 395.0, 15.0, 395.0, 15.0, 310.0, 34.5, 310.0 ],
					"source" : [ "obj-12", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-29", 0 ],
					"midpoints" : [ 34.5, 450.0, 340.0, 450.0, 340.0, 410.0, 359.5, 410.0 ],
					"order" : 2,
					"source" : [ "obj-13", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 1 ],
					"order" : 0,
					"source" : [ "obj-13", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 0 ],
					"order" : 1,
					"source" : [ "obj-13", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-32", 1 ],
					"source" : [ "obj-29", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-32", 0 ],
					"midpoints" : [ 359.5, 450.0, 340.0, 450.0, 340.0, 520.0, 359.5, 520.0 ],
					"source" : [ "obj-29", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"midpoints" : [ 34.5, 140.0, 15.0, 140.0, 15.0, 250.0, 34.5, 250.0 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-38", 0 ],
					"midpoints" : [ 359.5, 590.0, 340.0, 590.0, 340.0, 665.0, 469.5, 665.0 ],
					"source" : [ "obj-32", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-60", 0 ],
					"source" : [ "obj-32", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-32", 0 ],
					"midpoints" : [ 359.5, 655.0, 340.0, 655.0, 340.0, 520.0, 359.5, 520.0 ],
					"source" : [ "obj-34", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-38", 1 ],
					"order" : 1,
					"source" : [ "obj-35", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-38", 1 ],
					"source" : [ "obj-35", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-60", 1 ],
					"order" : 0,
					"source" : [ "obj-35", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 0 ],
					"midpoints" : [ 574.5, 655.0, 555.0, 655.0, 555.0, 520.0, 574.5, 520.0 ],
					"source" : [ "obj-37", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-39", 0 ],
					"midpoints" : [ 469.5, 705.0, 515.0, 705.0, 515.0, 665.0, 574.5, 665.0 ],
					"source" : [ "obj-38", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-40", 0 ],
					"midpoints" : [ 574.5, 705.0, 750.0, 705.0, 750.0, 645.0, 769.5, 645.0 ],
					"order" : 3,
					"source" : [ "obj-39", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-43", 0 ],
					"order" : 2,
					"source" : [ "obj-39", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-44", 0 ],
					"order" : 0,
					"source" : [ "obj-39", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-49", 0 ],
					"midpoints" : [ 574.5, 705.0, 935.0, 705.0, 935.0, 680.0, 954.5, 680.0 ],
					"order" : 1,
					"source" : [ "obj-39", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"midpoints" : [ 34.5, 185.0, 15.0, 185.0, 15.0, 250.0, 34.5, 250.0 ],
					"source" : [ "obj-4", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-49", 0 ],
					"source" : [ "obj-46", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-49", 0 ],
					"midpoints" : [ 1045.5, 665.0, 1040.0, 665.0, 1040.0, 670.0, 954.5, 670.0 ],
					"source" : [ "obj-47", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-49", 0 ],
					"midpoints" : [ 1119.5, 670.0, 954.5, 670.0 ],
					"source" : [ "obj-48", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-13", 2 ],
					"source" : [ "obj-55", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"source" : [ "obj-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-61", 0 ],
					"source" : [ "obj-60", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-40", 1 ],
					"order" : 1,
					"source" : [ "obj-61", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-49", 1 ],
					"order" : 0,
					"source" : [ "obj-61", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-13", 1 ],
					"midpoints" : [ 34.5, 290.0, 15.0, 290.0, 15.0, 410.0, 137.0, 410.0 ],
					"source" : [ "obj-8", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-91", 0 ],
					"source" : [ "obj-81", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-92", 0 ],
					"source" : [ "obj-82", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-93", 0 ],
					"source" : [ "obj-83", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-101", 0 ],
					"source" : [ "obj-91", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-102", 0 ],
					"source" : [ "obj-92", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-103", 0 ],
					"source" : [ "obj-93", 0 ]
				}

			}
 ],
		"parameters" : 		{
			"obj-32" : [ "WET", "WET", 0 ],
			"obj-35" : [ "DRY", "DRY", 0 ],
			"obj-51::obj-32" : [ "live.text[2]", "FILTER", 0 ],
			"obj-51::obj-33" : [ "live.text[1]", "FILTER", 0 ],
			"obj-51::obj-34" : [ "live.text[3]", "FILTER", 0 ],
			"parameterbanks" : 			{
				"0" : 				{
					"index" : 0,
					"name" : "",
					"parameters" : [ "-", "-", "-", "-", "-", "-", "-", "-" ]
				}

			}
,
			"inherited_shortname" : 1
		}
,
		"dependency_cache" : [ 			{
				"name" : "oopsy.maxpat",
				"bootpath" : "~/Documents/Max 9/Packages/oopsy/patchers",
				"patcherrelativepath" : "../../Packages/oopsy/patchers",
				"type" : "JSON",
				"implicit" : 1
			}
, 			{
				"name" : "oopsy.node4max.js",
				"bootpath" : "~/Documents/Max 9/Packages/oopsy/javascript",
				"patcherrelativepath" : "../../Packages/oopsy/javascript",
				"type" : "TEXT",
				"implicit" : 1
			}
, 			{
				"name" : "oopsy.snoop.js",
				"bootpath" : "~/Documents/Max 9/Packages/oopsy/javascript",
				"patcherrelativepath" : "../../Packages/oopsy/javascript",
				"type" : "TEXT",
				"implicit" : 1
			}
 ],
		"autosave" : 0,
		"bgcolor" : [ 0.235294117647059, 0.235294117647059, 0.235294117647059, 1.0 ],
		"editing_bgcolor" : [ 0.235294117647059, 0.235294117647059, 0.235294117647059, 1.0 ]
	}

}
