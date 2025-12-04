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
		"rect" : [ 100.0, 100.0, 1400.0, 900.0 ],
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
		"description" : "Audio Engine - Granular synthesis with glitch effects controlled by Z-axis movement",
		"digest" : "Granular synthesis engine with buffer manipulation and glitch effects",
		"tags" : "audio, granular, glitch, synthesis",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [
			{
				"box" : 				{
					"comment" : "Z-axis glitch amount (0-1)",
					"id" : "inlet_z_glitch",
					"index" : 1,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 50.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Audio file path",
					"id" : "inlet_filepath",
					"index" : 2,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 200.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Play/Stop toggle",
					"id" : "inlet_play",
					"index" : 3,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 350.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Master volume (0-1)",
					"id" : "inlet_volume",
					"index" : 4,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 500.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Glitch intensity multiplier",
					"id" : "inlet_intensity",
					"index" : 5,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 650.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "comment_title",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 800.0, 30.0, 300.0, 20.0 ],
					"text" : "=== GRANULAR AUDIO ENGINE WITH GLITCH ==="
				}
			},
			{
				"box" : 				{
					"id" : "buffer_main",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 200.0, 100.0, 180.0, 22.0 ],
					"text" : "buffer~ main_audio 60000 2"
				}
			},
			{
				"box" : 				{
					"id" : "comment_buffer",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 390.0, 100.0, 200.0, 20.0 ],
					"text" : "Main audio buffer (60 sec stereo)"
				}
			},
			{
				"box" : 				{
					"id" : "read_file",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 200.0, 70.0, 100.0, 22.0 ],
					"text" : "prepend read"
				}
			},
			{
				"box" : 				{
					"id" : "buffer_length",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "float", "float", "float", "float" ],
					"patching_rect" : [ 200.0, 140.0, 120.0, 22.0 ],
					"text" : "info~ main_audio"
				}
			},
			{
				"box" : 				{
					"id" : "glitch_intensity",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 50.0, 100.0, 50.0, 22.0 ],
					"text" : "* 1."
				}
			},
			{
				"box" : 				{
					"id" : "intensity_store",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 650.0, 70.0, 50.0, 22.0 ],
					"text" : "float 1."
				}
			},
			{
				"box" : 				{
					"id" : "comment_section_granular",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 180.0, 250.0, 20.0 ],
					"text" : "=== GRANULAR SYNTHESIS ENGINE ==="
				}
			},
			{
				"box" : 				{
					"id" : "grain_metro",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 50.0, 210.0, 80.0, 22.0 ],
					"text" : "metro 50"
				}
			},
			{
				"box" : 				{
					"id" : "grain_rate_base",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 140.0, 120.0, 22.0 ],
					"text" : "scale 0. 1. 50 5"
				}
			},
			{
				"box" : 				{
					"id" : "comment_grain_rate",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 180.0, 140.0, 200.0, 20.0 ],
					"text" : "Glitch increases grain trigger rate"
				}
			},
			{
				"box" : 				{
					"id" : "grain_random_rate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 100.0, 240.0, 60.0, 22.0 ],
					"text" : "random 20"
				}
			},
			{
				"box" : 				{
					"id" : "grain_rate_jitter",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 100.0, 270.0, 50.0, 22.0 ],
					"text" : "- 10"
				}
			},
			{
				"box" : 				{
					"id" : "poly_granular",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "signal", "signal", "int" ],
					"patching_rect" : [ 50.0, 450.0, 250.0, 22.0 ],
					"text" : "poly~ p_grain 16 @steal 1 @target 0"
				}
			},
			{
				"box" : 				{
					"id" : "comment_poly",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 310.0, 450.0, 200.0, 20.0 ],
					"text" : "16-voice polyphonic granular"
				}
			},
			{
				"box" : 				{
					"id" : "grain_params",
					"maxclass" : "newobj",
					"numinlets" : 6,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 410.0, 250.0, 22.0 ],
					"text" : "pack 0. 100. 1. 0. 0 1"
				}
			},
			{
				"box" : 				{
					"id" : "comment_pack",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 310.0, 410.0, 300.0, 20.0 ],
					"text" : "pos, grainsize, pitch, pan, reverse, trigger"
				}
			},
			{
				"box" : 				{
					"id" : "playhead_phasor",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 50.0, 300.0, 100.0, 22.0 ],
					"text" : "phasor~ 0.0167"
				}
			},
			{
				"box" : 				{
					"id" : "comment_phasor",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 160.0, 300.0, 200.0, 20.0 ],
					"text" : "Base playhead (1 cycle per minute)"
				}
			},
			{
				"box" : 				{
					"id" : "playhead_sample",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 50.0, 340.0, 80.0, 22.0 ],
					"text" : "snapshot~ 30"
				}
			},
			{
				"box" : 				{
					"id" : "grain_size_base",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 150.0, 340.0, 120.0, 22.0 ],
					"text" : "scale 0. 1. 100 10"
				}
			},
			{
				"box" : 				{
					"id" : "comment_grainsize",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 280.0, 340.0, 200.0, 20.0 ],
					"text" : "Glitch reduces grain size"
				}
			},
			{
				"box" : 				{
					"id" : "pitch_random",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 250.0, 340.0, 80.0, 22.0 ],
					"text" : "drunk 100 10"
				}
			},
			{
				"box" : 				{
					"id" : "pitch_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 250.0, 370.0, 100.0, 22.0 ],
					"text" : "scale 0 100 0.5 2."
				}
			},
			{
				"box" : 				{
					"id" : "pitch_glitch_mix",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 250.0, 400.0, 150.0, 22.0 ],
					"text" : "expr ($f2 * $f3) + (1 - $f3)"
				}
			},
			{
				"box" : 				{
					"id" : "pan_random",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 350.0, 370.0, 80.0, 22.0 ],
					"text" : "drunk 100 20"
				}
			},
			{
				"box" : 				{
					"id" : "pan_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 350.0, 400.0, 100.0, 22.0 ],
					"text" : "scale 0 100 -1. 1."
				}
			},
			{
				"box" : 				{
					"id" : "reverse_prob",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 450.0, 370.0, 60.0, 22.0 ],
					"text" : "random 100"
				}
			},
			{
				"box" : 				{
					"id" : "reverse_threshold",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 340.0, 100.0, 22.0 ],
					"text" : "scale 0. 1. 100 30"
				}
			},
			{
				"box" : 				{
					"id" : "reverse_compare",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 450.0, 400.0, 40.0, 22.0 ],
					"text" : "> 50"
				}
			},
			{
				"box" : 				{
					"id" : "comment_section_glitch",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 550.0, 180.0, 200.0, 20.0 ],
					"text" : "=== GLITCH EFFECTS ==="
				}
			},
			{
				"box" : 				{
					"id" : "freeze_trigger",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 550.0, 210.0, 60.0, 22.0 ],
					"text" : "> 0.7"
				}
			},
			{
				"box" : 				{
					"id" : "freeze_gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 550.0, 250.0, 50.0, 22.0 ],
					"text" : "gate"
				}
			},
			{
				"box" : 				{
					"id" : "freeze_position",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 550.0, 290.0, 60.0, 22.0 ],
					"text" : "float 0."
				}
			},
			{
				"box" : 				{
					"id" : "comment_freeze",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 620.0, 290.0, 200.0, 20.0 ],
					"text" : "Buffer freeze - locks playhead"
				}
			},
			{
				"box" : 				{
					"id" : "stutter_trigger",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 700.0, 210.0, 60.0, 22.0 ],
					"text" : "> 0.5"
				}
			},
			{
				"box" : 				{
					"id" : "stutter_metro",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 700.0, 250.0, 60.0, 22.0 ],
					"text" : "metro 80"
				}
			},
			{
				"box" : 				{
					"id" : "stutter_rate",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 760.0, 250.0, 100.0, 22.0 ],
					"text" : "scale 0. 1. 200 20"
				}
			},
			{
				"box" : 				{
					"id" : "stutter_jump",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 700.0, 290.0, 80.0, 22.0 ],
					"text" : "drunk 100 30"
				}
			},
			{
				"box" : 				{
					"id" : "stutter_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 700.0, 320.0, 80.0, 22.0 ],
					"text" : "scale 0 100 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "comment_stutter",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 790.0, 320.0, 150.0, 20.0 ],
					"text" : "Random position jumps"
				}
			},
			{
				"box" : 				{
					"id" : "position_select",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 550.0, 360.0, 200.0, 22.0 ],
					"text" : "expr if($i3\\, $f2\\, if($i1\\, $f1\\, $f1))"
				}
			},
			{
				"box" : 				{
					"id" : "scrub_noise",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 850.0, 250.0, 60.0, 22.0 ],
					"text" : "noise~"
				}
			},
			{
				"box" : 				{
					"id" : "scrub_amount",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 850.0, 210.0, 100.0, 22.0 ],
					"text" : "scale 0. 1. 0. 0.1"
				}
			},
			{
				"box" : 				{
					"id" : "scrub_mult",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 850.0, 290.0, 50.0, 22.0 ],
					"text" : "*~"
				}
			},
			{
				"box" : 				{
					"id" : "scrub_add",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 850.0, 330.0, 50.0, 22.0 ],
					"text" : "+~"
				}
			},
			{
				"box" : 				{
					"id" : "comment_scrub",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 910.0, 330.0, 150.0, 20.0 ],
					"text" : "Position scrubbing noise"
				}
			},
			{
				"box" : 				{
					"id" : "comment_section_output",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 500.0, 200.0, 20.0 ],
					"text" : "=== OUTPUT PROCESSING ==="
				}
			},
			{
				"box" : 				{
					"id" : "output_limiter_l",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "" ],
					"patching_rect" : [ 50.0, 530.0, 120.0, 22.0 ],
					"text" : "omx.peaklim~"
				}
			},
			{
				"box" : 				{
					"id" : "output_limiter_r",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "" ],
					"patching_rect" : [ 200.0, 530.0, 120.0, 22.0 ],
					"text" : "omx.peaklim~"
				}
			},
			{
				"box" : 				{
					"id" : "master_volume",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 50.0, 570.0, 50.0, 22.0 ],
					"text" : "*~ 0.8"
				}
			},
			{
				"box" : 				{
					"id" : "master_volume_r",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 200.0, 570.0, 50.0, 22.0 ],
					"text" : "*~ 0.8"
				}
			},
			{
				"box" : 				{
					"id" : "volume_line",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "bang" ],
					"patching_rect" : [ 500.0, 100.0, 80.0, 22.0 ],
					"text" : "line~ 0.8 50"
				}
			},
			{
				"box" : 				{
					"id" : "play_gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 50.0, 610.0, 50.0, 22.0 ],
					"text" : "*~ 1"
				}
			},
			{
				"box" : 				{
					"id" : "play_gate_r",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 200.0, 610.0, 50.0, 22.0 ],
					"text" : "*~ 1"
				}
			},
			{
				"box" : 				{
					"id" : "play_sig",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 350.0, 100.0, 50.0, 22.0 ],
					"text" : "sig~ 1"
				}
			},
			{
				"box" : 				{
					"id" : "meter_l",
					"maxclass" : "meter~",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 50.0, 650.0, 80.0, 20.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "meter_r",
					"maxclass" : "meter~",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 200.0, 650.0, 80.0, 20.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Audio out L",
					"id" : "outlet_audio_l",
					"index" : 1,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 50.0, 700.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Audio out R",
					"id" : "outlet_audio_r",
					"index" : 2,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 200.0, 700.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Current playback position (0-1)",
					"id" : "outlet_position",
					"index" : 3,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 400.0, 700.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Glitch state info",
					"id" : "outlet_glitch_state",
					"index" : 4,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 550.0, 700.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "glitch_state_pack",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 550.0, 650.0, 150.0, 22.0 ],
					"text" : "pack freeze stutter scrub"
				}
			},
			{
				"box" : 				{
					"id" : "dsp_toggle",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 900.0, 100.0, 80.0, 22.0 ],
					"text" : "dspstate~"
				}
			},
			{
				"box" : 				{
					"id" : "loadbang",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 900.0, 50.0, 60.0, 22.0 ],
					"text" : "loadbang"
				}
			},
			{
				"box" : 				{
					"id" : "startwindow",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 900.0, 140.0, 70.0, 22.0 ],
					"text" : "startwindow"
				}
			}
		],
		"lines" : [
			{
				"patchline" : 				{
					"destination" : [ "glitch_intensity", 0 ],
					"source" : [ "inlet_z_glitch", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "read_file", 0 ],
					"source" : [ "inlet_filepath", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "play_sig", 0 ],
					"source" : [ "inlet_play", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "volume_line", 0 ],
					"source" : [ "inlet_volume", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "intensity_store", 0 ],
					"source" : [ "inlet_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "glitch_intensity", 1 ],
					"source" : [ "intensity_store", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "buffer_main", 0 ],
					"source" : [ "read_file", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "buffer_length", 0 ],
					"source" : [ "buffer_main", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_rate_base", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_size_base", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "reverse_threshold", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "freeze_trigger", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "stutter_trigger", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "stutter_rate", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "scrub_amount", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pitch_glitch_mix", 2 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_metro", 0 ],
					"source" : [ "grain_rate_base", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_random_rate", 0 ],
					"source" : [ "grain_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pitch_random", 0 ],
					"source" : [ "grain_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_random", 0 ],
					"source" : [ "grain_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "reverse_prob", 0 ],
					"source" : [ "grain_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "playhead_phasor", 0 ],
					"source" : [ "grain_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_rate_jitter", 0 ],
					"source" : [ "grain_random_rate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "playhead_sample", 0 ],
					"source" : [ "playhead_phasor", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_params", 0 ],
					"source" : [ "playhead_sample", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_position", 0 ],
					"source" : [ "playhead_sample", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "freeze_gate", 1 ],
					"source" : [ "playhead_sample", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_params", 1 ],
					"source" : [ "grain_size_base", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pitch_scale", 0 ],
					"source" : [ "pitch_random", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pitch_glitch_mix", 1 ],
					"source" : [ "pitch_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_params", 2 ],
					"source" : [ "pitch_glitch_mix", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_scale", 0 ],
					"source" : [ "pan_random", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_params", 3 ],
					"source" : [ "pan_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "reverse_compare", 0 ],
					"source" : [ "reverse_prob", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "reverse_compare", 1 ],
					"source" : [ "reverse_threshold", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_params", 4 ],
					"source" : [ "reverse_compare", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "poly_granular", 0 ],
					"source" : [ "grain_params", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "output_limiter_l", 0 ],
					"source" : [ "poly_granular", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "output_limiter_r", 0 ],
					"source" : [ "poly_granular", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "master_volume", 0 ],
					"source" : [ "output_limiter_l", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "master_volume_r", 0 ],
					"source" : [ "output_limiter_r", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "master_volume", 1 ],
					"source" : [ "volume_line", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "master_volume_r", 1 ],
					"source" : [ "volume_line", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "play_gate", 0 ],
					"source" : [ "master_volume", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "play_gate_r", 0 ],
					"source" : [ "master_volume_r", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "play_gate", 1 ],
					"source" : [ "play_sig", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "play_gate_r", 1 ],
					"source" : [ "play_sig", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "meter_l", 0 ],
					"source" : [ "play_gate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_audio_l", 0 ],
					"source" : [ "play_gate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "meter_r", 0 ],
					"source" : [ "play_gate_r", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_audio_r", 0 ],
					"source" : [ "play_gate_r", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "freeze_gate", 0 ],
					"source" : [ "freeze_trigger", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "glitch_state_pack", 0 ],
					"source" : [ "freeze_trigger", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "freeze_position", 0 ],
					"source" : [ "freeze_gate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "stutter_metro", 0 ],
					"source" : [ "stutter_trigger", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "glitch_state_pack", 1 ],
					"source" : [ "stutter_trigger", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "stutter_metro", 1 ],
					"source" : [ "stutter_rate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "stutter_jump", 0 ],
					"source" : [ "stutter_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "stutter_scale", 0 ],
					"source" : [ "stutter_jump", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "scrub_mult", 1 ],
					"source" : [ "scrub_amount", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "scrub_mult", 0 ],
					"source" : [ "scrub_noise", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_glitch_state", 0 ],
					"source" : [ "glitch_state_pack", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "startwindow", 0 ],
					"source" : [ "loadbang", 0 ]
				}
			}
		]
	}
}
