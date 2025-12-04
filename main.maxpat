{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 8,
			"minor" : 5,
			"revision" : 0,
			"architecture" : "x64",
			"modernui" : 1
		},
		"classnamespace" : "box",
		"rect" : [ 34.0, 77.0, 1600.0, 1000.0 ],
		"bglocked" : 0,
		"openinpresentation" : 1,
		"default_fontsize" : 12.0,
		"default_fontface" : 0,
		"default_fontname" : "Arial",
		"gridonopen" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"gridsnaponopen" : 1,
		"objectsnaponopen" : 1,
		"statusbarvisible" : 2,
		"toolbarvisible" : 1,
		"lefttoolbarpinned" : 0,
		"toptoolbarpinned" : 0,
		"righttoolbarpinned" : 0,
		"bottomtoolbarpinned" : 0,
		"toolbars_unpinned_last_save" : 0,
		"tallnewobj" : 0,
		"boxanimatetime" : 200,
		"enablehscroll" : 1,
		"enablevscroll" : 1,
		"devicewidth" : 0.0,
		"description" : "Interactive Body-Tracking Audiovisual System - Main Control Interface",
		"digest" : "Real-time performance tool with body tracking, audio glitches, and 3D video effects",
		"tags" : "performance, body tracking, glitch, audiovisual",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [
			{
				"box" : 				{
					"bgcolor" : [ 0.1, 0.1, 0.12, 1.0 ],
					"id" : "panel_bg",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 0.0, 0.0, 1600.0, 1000.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 0.0, 0.0, 1200.0, 800.0 ],
					"rounded" : 0
				}
			},
			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 24.0,
					"id" : "title",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 20.0, 10.0, 600.0, 33.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 20.0, 10.0, 600.0, 33.0 ],
					"text" : "BODY-TRACKING AUDIOVISUAL GLITCH SYSTEM",
					"textcolor" : [ 0.9, 0.9, 0.95, 1.0 ]
				}
			},
			{
				"box" : 				{
					"fontsize" : 11.0,
					"id" : "subtitle",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 20.0, 45.0, 400.0, 19.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 20.0, 45.0, 400.0, 19.0 ],
					"text" : "Movement-controlled interactive performance system",
					"textcolor" : [ 0.6, 0.6, 0.65, 1.0 ]
				}
			},
			{
				"box" : 				{
					"bgcolor" : [ 0.15, 0.15, 0.18, 1.0 ],
					"id" : "panel_tracking",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 20.0, 80.0, 280.0, 300.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 20.0, 80.0, 280.0, 300.0 ],
					"rounded" : 6
				}
			},
			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 14.0,
					"id" : "label_tracking",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 90.0, 200.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 90.0, 200.0, 22.0 ],
					"text" : "BODY TRACKING",
					"textcolor" : [ 0.4, 0.8, 0.9, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "toggle_tracking",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 30.0, 120.0, 30.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 120.0, 30.0, 30.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "tracking_enable",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Tracking",
							"parameter_type" : 2
						}
					},
					"varname" : "tracking_enable"
				}
			},
			{
				"box" : 				{
					"id" : "label_tracking_enable",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 70.0, 125.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 70.0, 125.0, 100.0, 20.0 ],
					"text" : "Enable Tracking",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "btn_calibrate",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 180.0, 120.0, 30.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 180.0, 120.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_calibrate",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 215.0, 125.0, 60.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 215.0, 125.0, 60.0, 20.0 ],
					"text" : "Calibrate",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_sensitivity",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 165.0, 80.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 165.0, 80.0, 20.0 ],
					"text" : "Sensitivity",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "slider_sensitivity",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 30.0, 185.0, 200.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 185.0, 200.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "sensitivity",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Sensitivity",
							"parameter_type" : 0
						}
					},
					"size" : 1.0,
					"varname" : "sensitivity"
				}
			},
			{
				"box" : 				{
					"id" : "num_sensitivity",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 240.0, 185.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 240.0, 183.0, 50.0, 22.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_smoothing",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 215.0, 80.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 215.0, 80.0, 20.0 ],
					"text" : "Smoothing",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "slider_smoothing",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 30.0, 235.0, 200.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 235.0, 200.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "smoothing",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Smoothing",
							"parameter_type" : 0
						}
					},
					"size" : 1.0,
					"varname" : "smoothing"
				}
			},
			{
				"box" : 				{
					"id" : "num_smoothing",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 240.0, 235.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 240.0, 233.0, 50.0, 22.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_z_output",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 270.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 270.0, 100.0, 20.0 ],
					"text" : "Z-Axis Velocity",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "meter_z",
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 30.0, 290.0, 120.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 290.0, 120.0, 30.0 ],
					"setminmax" : [ 0.0, 1.0 ],
					"setstyle" : 1,
					"slidercolor" : [ 0.2, 0.8, 0.4, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_arm_output",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 160.0, 270.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 160.0, 270.0, 100.0, 20.0 ],
					"text" : "Arm Activity",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "meter_arm",
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 160.0, 290.0, 120.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 160.0, 290.0, 120.0, 30.0 ],
					"setminmax" : [ 0.0, 1.0 ],
					"setstyle" : 1,
					"slidercolor" : [ 0.8, 0.4, 0.2, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_debug_view",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 335.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 335.0, 100.0, 20.0 ],
					"text" : "Debug View",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "toggle_debug",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 110.0, 333.0, 20.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 110.0, 333.0, 20.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "debug_view",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Debug",
							"parameter_type" : 2
						}
					},
					"varname" : "debug_view"
				}
			},
			{
				"box" : 				{
					"bgcolor" : [ 0.15, 0.15, 0.18, 1.0 ],
					"id" : "panel_audio",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 320.0, 80.0, 280.0, 300.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 320.0, 80.0, 280.0, 300.0 ],
					"rounded" : 6
				}
			},
			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 14.0,
					"id" : "label_audio",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 330.0, 90.0, 200.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 90.0, 200.0, 22.0 ],
					"text" : "AUDIO ENGINE",
					"textcolor" : [ 0.9, 0.6, 0.4, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "toggle_audio",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 330.0, 120.0, 30.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 120.0, 30.0, 30.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "audio_enable",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Audio",
							"parameter_type" : 2
						}
					},
					"varname" : "audio_enable"
				}
			},
			{
				"box" : 				{
					"id" : "label_audio_enable",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 370.0, 125.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 370.0, 125.0, 100.0, 20.0 ],
					"text" : "Play Audio",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "btn_load_audio",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 480.0, 120.0, 30.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 480.0, 120.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_load_audio",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 515.0, 125.0, 70.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 515.0, 125.0, 70.0, 20.0 ],
					"text" : "Load File",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_volume",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 330.0, 165.0, 80.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 165.0, 80.0, 20.0 ],
					"text" : "Volume",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "slider_volume",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 330.0, 185.0, 200.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 185.0, 200.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "volume",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Volume",
							"parameter_type" : 0
						}
					},
					"size" : 1.0,
					"varname" : "volume"
				}
			},
			{
				"box" : 				{
					"id" : "num_volume",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 540.0, 185.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 540.0, 183.0, 50.0, 22.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_audio_glitch",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 330.0, 215.0, 120.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 215.0, 120.0, 20.0 ],
					"text" : "Audio Glitch Intensity",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "slider_audio_glitch",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 330.0, 235.0, 200.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 235.0, 200.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "audio_glitch_intensity",
							"parameter_mmax" : 2.0,
							"parameter_shortname" : "Audio Glitch",
							"parameter_type" : 0
						}
					},
					"size" : 2.0,
					"varname" : "audio_glitch_intensity"
				}
			},
			{
				"box" : 				{
					"id" : "num_audio_glitch",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 540.0, 235.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 540.0, 233.0, 50.0, 22.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_audio_meters",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 330.0, 270.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 270.0, 100.0, 20.0 ],
					"text" : "Output Level",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "meter_audio_l",
					"maxclass" : "meter~",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 330.0, 290.0, 120.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 290.0, 120.0, 20.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "meter_audio_r",
					"maxclass" : "meter~",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 460.0, 290.0, 120.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 460.0, 290.0, 120.0, 20.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_safe_mode_audio",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 330.0, 335.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 330.0, 335.0, 100.0, 20.0 ],
					"text" : "Safe Mode",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "toggle_safe_audio",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 410.0, 333.0, 20.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 410.0, 333.0, 20.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "safe_mode_audio",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Safe Audio",
							"parameter_type" : 2
						}
					},
					"varname" : "safe_mode_audio"
				}
			},
			{
				"box" : 				{
					"bgcolor" : [ 0.15, 0.15, 0.18, 1.0 ],
					"id" : "panel_video",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 620.0, 80.0, 280.0, 300.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 620.0, 80.0, 280.0, 300.0 ],
					"rounded" : 6
				}
			},
			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 14.0,
					"id" : "label_video",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 630.0, 90.0, 200.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 630.0, 90.0, 200.0, 22.0 ],
					"text" : "VIDEO ENGINE",
					"textcolor" : [ 0.6, 0.4, 0.9, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "toggle_video",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 630.0, 120.0, 30.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 630.0, 120.0, 30.0, 30.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "video_enable",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Video",
							"parameter_type" : 2
						}
					},
					"varname" : "video_enable"
				}
			},
			{
				"box" : 				{
					"id" : "label_video_enable",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 670.0, 125.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 670.0, 125.0, 100.0, 20.0 ],
					"text" : "Enable Render",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "toggle_fullscreen",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 780.0, 120.0, 30.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 780.0, 120.0, 30.0, 30.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "fullscreen",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Fullscreen",
							"parameter_type" : 2
						}
					},
					"varname" : "fullscreen"
				}
			},
			{
				"box" : 				{
					"id" : "label_fullscreen",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 815.0, 125.0, 70.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 815.0, 125.0, 70.0, 20.0 ],
					"text" : "Fullscreen",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_video_glitch",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 630.0, 165.0, 120.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 630.0, 165.0, 120.0, 20.0 ],
					"text" : "Video Glitch Intensity",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"floatoutput" : 1,
					"id" : "slider_video_glitch",
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 630.0, 185.0, 200.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 630.0, 185.0, 200.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "video_glitch_intensity",
							"parameter_mmax" : 2.0,
							"parameter_shortname" : "Video Glitch",
							"parameter_type" : 0
						}
					},
					"size" : 2.0,
					"varname" : "video_glitch_intensity"
				}
			},
			{
				"box" : 				{
					"id" : "num_video_glitch",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 840.0, 185.0, 50.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 840.0, 183.0, 50.0, 22.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_fps",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 630.0, 270.0, 50.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 630.0, 270.0, 50.0, 20.0 ],
					"text" : "FPS:",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"fontsize" : 18.0,
					"id" : "num_fps",
					"maxclass" : "number",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 680.0, 265.0, 60.0, 29.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 680.0, 265.0, 60.0, 29.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_safe_mode_video",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 630.0, 335.0, 100.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 630.0, 335.0, 100.0, 20.0 ],
					"text" : "Safe Mode",
					"textcolor" : [ 0.7, 0.7, 0.75, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "toggle_safe_video",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 710.0, 333.0, 20.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 710.0, 333.0, 20.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_longname" : "safe_mode_video",
							"parameter_mmax" : 1.0,
							"parameter_shortname" : "Safe Video",
							"parameter_type" : 2
						}
					},
					"varname" : "safe_mode_video"
				}
			},
			{
				"box" : 				{
					"bgcolor" : [ 0.15, 0.15, 0.18, 1.0 ],
					"id" : "panel_presets",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 920.0, 80.0, 260.0, 300.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 920.0, 80.0, 260.0, 300.0 ],
					"rounded" : 6
				}
			},
			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 14.0,
					"id" : "label_presets",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 930.0, 90.0, 200.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 930.0, 90.0, 200.0, 22.0 ],
					"text" : "PRESETS",
					"textcolor" : [ 0.9, 0.85, 0.4, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "preset_buttons",
					"maxclass" : "preset",
					"numinlets" : 1,
					"numoutlets" : 5,
					"outlettype" : [ "preset", "int", "preset", "int", "" ],
					"patching_rect" : [ 930.0, 120.0, 200.0, 40.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 930.0, 120.0, 200.0, 40.0 ],
					"preset_data" : [ 						{
							"number" : 1,
							"data" : [ 5, "obj-17", "toggle", "int", 1, 5, "obj-30", "slider", "float", 0.5, 5, "obj-34", "slider", "float", 0.5, 5, "obj-51", "toggle", "int", 1, 5, "obj-55", "slider", "float", 0.8, 5, "obj-59", "slider", "float", 1.0, 5, "obj-73", "toggle", "int", 1, 5, "obj-80", "slider", "float", 1.0 ]
						}
					 ]
				}
			},
			{
				"box" : 				{
					"id" : "btn_save_preset",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 930.0, 180.0, 30.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 930.0, 180.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_save_preset",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 970.0, 185.0, 80.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 970.0, 185.0, 80.0, 20.0 ],
					"text" : "Save Preset",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "btn_load_preset",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1060.0, 180.0, 30.0, 30.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1060.0, 180.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_load_preset",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1100.0, 185.0, 80.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1100.0, 185.0, 80.0, 20.0 ],
					"text" : "Load Preset",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "pattr_hub",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 930.0, 240.0, 150.0, 22.0 ],
					"text" : "pattrstorage main_presets"
				}
			},
			{
				"box" : 				{
					"id" : "body_tracking",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 4,
					"outlettype" : [ "float", "float", "jit_matrix", "" ],
					"patching_rect" : [ 100.0, 500.0, 200.0, 22.0 ],
					"text" : "p_body_tracking"
				}
			},
			{
				"box" : 				{
					"id" : "audio_engine",
					"maxclass" : "newobj",
					"numinlets" : 5,
					"numoutlets" : 4,
					"outlettype" : [ "signal", "signal", "float", "" ],
					"patching_rect" : [ 400.0, 500.0, 200.0, 22.0 ],
					"text" : "p_audio_engine"
				}
			},
			{
				"box" : 				{
					"id" : "video_render",
					"maxclass" : "newobj",
					"numinlets" : 5,
					"numoutlets" : 3,
					"outlettype" : [ "jit_gl_texture", "float", "" ],
					"patching_rect" : [ 700.0, 500.0, 200.0, 22.0 ],
					"text" : "p_video_render"
				}
			},
			{
				"box" : 				{
					"id" : "z_to_audio",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 250.0, 550.0, 50.0, 22.0 ],
					"text" : "* 1."
				}
			},
			{
				"box" : 				{
					"id" : "arm_to_video",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 550.0, 550.0, 50.0, 22.0 ],
					"text" : "* 1."
				}
			},
			{
				"box" : 				{
					"id" : "safe_audio_gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 250.0, 580.0, 80.0, 22.0 ],
					"text" : "gate"
				}
			},
			{
				"box" : 				{
					"id" : "safe_video_gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 550.0, 580.0, 80.0, 22.0 ],
					"text" : "gate"
				}
			},
			{
				"box" : 				{
					"id" : "safe_invert_audio",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 350.0, 400.0, 40.0, 22.0 ],
					"text" : "== 0"
				}
			},
			{
				"box" : 				{
					"id" : "safe_invert_video",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 650.0, 400.0, 40.0, 22.0 ],
					"text" : "== 0"
				}
			},
			{
				"box" : 				{
					"id" : "dac_output",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 400.0, 620.0, 50.0, 22.0 ],
					"text" : "dac~ 1 2"
				}
			},
			{
				"box" : 				{
					"id" : "opendialog_audio",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"patching_rect" : [ 480.0, 160.0, 100.0, 22.0 ],
					"text" : "opendialog sound"
				}
			},
			{
				"box" : 				{
					"id" : "loadbang",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 1100.0, 300.0, 60.0, 22.0 ],
					"text" : "loadbang"
				}
			},
			{
				"box" : 				{
					"id" : "init_defaults",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1100.0, 340.0, 60.0, 22.0 ],
					"text" : "recall 1"
				}
			},
			{
				"box" : 				{
					"id" : "ezdac",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 1050.0, 340.0, 40.0, 40.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 930.0, 300.0, 50.0, 50.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "label_master",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 990.0, 340.0, 60.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 990.0, 320.0, 80.0, 20.0 ],
					"text" : "DSP ON/OFF",
					"textcolor" : [ 0.8, 0.8, 0.85, 1.0 ]
				}
			}
		],
		"lines" : [
			{
				"patchline" : 				{
					"destination" : [ "body_tracking", 0 ],
					"source" : [ "toggle_tracking", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "body_tracking", 1 ],
					"source" : [ "btn_calibrate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "num_sensitivity", 0 ],
					"source" : [ "slider_sensitivity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "body_tracking", 2 ],
					"source" : [ "slider_sensitivity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "num_smoothing", 0 ],
					"source" : [ "slider_smoothing", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "body_tracking", 3 ],
					"source" : [ "slider_smoothing", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "meter_z", 0 ],
					"source" : [ "body_tracking", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_to_audio", 0 ],
					"source" : [ "body_tracking", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "meter_arm", 0 ],
					"source" : [ "body_tracking", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_to_video", 0 ],
					"source" : [ "body_tracking", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "audio_engine", 2 ],
					"source" : [ "toggle_audio", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "opendialog_audio", 0 ],
					"source" : [ "btn_load_audio", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "audio_engine", 1 ],
					"source" : [ "opendialog_audio", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "num_volume", 0 ],
					"source" : [ "slider_volume", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "audio_engine", 3 ],
					"source" : [ "slider_volume", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "num_audio_glitch", 0 ],
					"source" : [ "slider_audio_glitch", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "audio_engine", 4 ],
					"source" : [ "slider_audio_glitch", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_to_audio", 1 ],
					"source" : [ "slider_audio_glitch", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "safe_invert_audio", 0 ],
					"source" : [ "toggle_safe_audio", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "safe_audio_gate", 0 ],
					"source" : [ "safe_invert_audio", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "safe_audio_gate", 1 ],
					"source" : [ "z_to_audio", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "audio_engine", 0 ],
					"source" : [ "safe_audio_gate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "meter_audio_l", 0 ],
					"source" : [ "audio_engine", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "meter_audio_r", 0 ],
					"source" : [ "audio_engine", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "dac_output", 0 ],
					"source" : [ "audio_engine", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "dac_output", 1 ],
					"source" : [ "audio_engine", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "video_render", 1 ],
					"source" : [ "toggle_video", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "video_render", 4 ],
					"source" : [ "toggle_fullscreen", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "num_video_glitch", 0 ],
					"source" : [ "slider_video_glitch", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "video_render", 3 ],
					"source" : [ "slider_video_glitch", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_to_video", 1 ],
					"source" : [ "slider_video_glitch", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "safe_invert_video", 0 ],
					"source" : [ "toggle_safe_video", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "safe_video_gate", 0 ],
					"source" : [ "safe_invert_video", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "safe_video_gate", 1 ],
					"source" : [ "arm_to_video", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "video_render", 0 ],
					"source" : [ "safe_video_gate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "num_fps", 0 ],
					"source" : [ "video_render", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "init_defaults", 0 ],
					"source" : [ "loadbang", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pattr_hub", 0 ],
					"source" : [ "init_defaults", 0 ]
				}
			}
		],
		"parameters" : 		{
			"obj-17" : [ "tracking_enable", "Tracking", 0 ],
			"obj-30" : [ "sensitivity", "Sensitivity", 0 ],
			"obj-34" : [ "smoothing", "Smoothing", 0 ],
			"obj-42" : [ "debug_view", "Debug", 0 ],
			"obj-51" : [ "audio_enable", "Audio", 0 ],
			"obj-55" : [ "volume", "Volume", 0 ],
			"obj-59" : [ "audio_glitch_intensity", "Audio Glitch", 0 ],
			"obj-67" : [ "safe_mode_audio", "Safe Audio", 0 ],
			"obj-73" : [ "video_enable", "Video", 0 ],
			"obj-76" : [ "fullscreen", "Fullscreen", 0 ],
			"obj-80" : [ "video_glitch_intensity", "Video Glitch", 0 ],
			"obj-88" : [ "safe_mode_video", "Safe Video", 0 ],
			"parameterbanks" : 			{

			},
			"inherited_shortname" : 1
		},
		"dependency_cache" : [ 			{
				"name" : "p_body_tracking.maxpat",
				"bootpath" : "~/Documents/Max 8/Projects",
				"type" : "JSON",
				"implicit" : 1
			},
			{
				"name" : "p_audio_engine.maxpat",
				"bootpath" : "~/Documents/Max 8/Projects",
				"type" : "JSON",
				"implicit" : 1
			},
			{
				"name" : "p_video_render.maxpat",
				"bootpath" : "~/Documents/Max 8/Projects",
				"type" : "JSON",
				"implicit" : 1
			}
		]
	}
}
