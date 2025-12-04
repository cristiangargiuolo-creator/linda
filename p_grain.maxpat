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
		"rect" : [ 100.0, 100.0, 600.0, 500.0 ],
		"bglocked" : 0,
		"openinpresentation" : 0,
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
		"description" : "Single granular voice for poly~",
		"digest" : "Granular synthesis voice with envelope",
		"tags" : "granular, voice, poly",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [
			{
				"box" : 				{
					"id" : "in_params",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 30.0, 30.0, 22.0 ],
					"text" : "in 1"
				}
			},
			{
				"box" : 				{
					"id" : "unpack_params",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 6,
					"outlettype" : [ "float", "float", "float", "float", "int", "int" ],
					"patching_rect" : [ 50.0, 70.0, 350.0, 22.0 ],
					"text" : "unpack 0. 100. 1. 0. 0 1"
				}
			},
			{
				"box" : 				{
					"id" : "comment_unpack",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 410.0, 70.0, 150.0, 20.0 ],
					"text" : "pos, size, pitch, pan, rev, trig"
				}
			},
			{
				"box" : 				{
					"id" : "trigger_grain",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "bang", "bang" ],
					"patching_rect" : [ 380.0, 110.0, 50.0, 22.0 ],
					"text" : "sel 1"
				}
			},
			{
				"box" : 				{
					"id" : "thispoly",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "int", "int" ],
					"patching_rect" : [ 380.0, 150.0, 60.0, 22.0 ],
					"text" : "thispoly~"
				}
			},
			{
				"box" : 				{
					"id" : "mute_msg",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 380.0, 190.0, 50.0, 22.0 ],
					"text" : "mute 0"
				}
			},
			{
				"box" : 				{
					"id" : "grain_env_time",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 130.0, 110.0, 50.0, 22.0 ],
					"text" : "* 0.001"
				}
			},
			{
				"box" : 				{
					"id" : "comment_env",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 190.0, 110.0, 100.0, 20.0 ],
					"text" : "ms to seconds"
				}
			},
			{
				"box" : 				{
					"id" : "grain_envelope",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "bang" ],
					"patching_rect" : [ 130.0, 200.0, 100.0, 22.0 ],
					"text" : "line~ 0."
				}
			},
			{
				"box" : 				{
					"id" : "env_attack",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 130.0, 150.0, 80.0, 22.0 ],
					"text" : "0., 1. $1, 0. $1"
				}
			},
			{
				"box" : 				{
					"id" : "comment_hann",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 220.0, 150.0, 150.0, 20.0 ],
					"text" : "Simple triangle envelope"
				}
			},
			{
				"box" : 				{
					"id" : "position_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 150.0, 60.0, 22.0 ],
					"text" : "* 60000."
				}
			},
			{
				"box" : 				{
					"id" : "comment_pos",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 120.0, 150.0, 100.0, 20.0 ],
					"text" : "0-1 to buffer ms"
				}
			},
			{
				"box" : 				{
					"id" : "reverse_select",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 210.0, 150.0, 80.0, 22.0 ],
					"text" : "switch 2 1"
				}
			},
			{
				"box" : 				{
					"id" : "pitch_normal",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 210.0, 110.0, 30.0, 22.0 ],
					"text" : "t f"
				}
			},
			{
				"box" : 				{
					"id" : "pitch_reverse",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 260.0, 110.0, 40.0, 22.0 ],
					"text" : "* -1."
				}
			},
			{
				"box" : 				{
					"id" : "groove_player",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 3,
					"outlettype" : [ "signal", "signal", "signal" ],
					"patching_rect" : [ 50.0, 250.0, 200.0, 22.0 ],
					"text" : "groove~ main_audio 2 @loop 0"
				}
			},
			{
				"box" : 				{
					"id" : "comment_groove",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 260.0, 250.0, 150.0, 20.0 ],
					"text" : "Buffer playback"
				}
			},
			{
				"box" : 				{
					"id" : "env_mult_l",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 50.0, 300.0, 50.0, 22.0 ],
					"text" : "*~"
				}
			},
			{
				"box" : 				{
					"id" : "env_mult_r",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 150.0, 300.0, 50.0, 22.0 ],
					"text" : "*~"
				}
			},
			{
				"box" : 				{
					"id" : "pan_left",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 290.0, 200.0, 100.0, 22.0 ],
					"text" : "expr sqrt(1-$f1)/2"
				}
			},
			{
				"box" : 				{
					"id" : "pan_right",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 290.0, 240.0, 100.0, 22.0 ],
					"text" : "expr sqrt(1+$f1)/2"
				}
			},
			{
				"box" : 				{
					"id" : "pan_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 290.0, 150.0, 100.0, 22.0 ],
					"text" : "scale -1. 1. 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "pan_mult_l",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 50.0, 340.0, 50.0, 22.0 ],
					"text" : "*~"
				}
			},
			{
				"box" : 				{
					"id" : "pan_mult_r",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 150.0, 340.0, 50.0, 22.0 ],
					"text" : "*~"
				}
			},
			{
				"box" : 				{
					"id" : "out_l",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 50.0, 400.0, 45.0, 22.0 ],
					"text" : "out~ 1"
				}
			},
			{
				"box" : 				{
					"id" : "out_r",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 150.0, 400.0, 45.0, 22.0 ],
					"text" : "out~ 2"
				}
			},
			{
				"box" : 				{
					"id" : "grain_done",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 200.0, 50.0, 22.0 ],
					"text" : "mute 1"
				}
			}
		],
		"lines" : [
			{
				"patchline" : 				{
					"destination" : [ "unpack_params", 0 ],
					"source" : [ "in_params", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "position_scale", 0 ],
					"source" : [ "unpack_params", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_env_time", 0 ],
					"source" : [ "unpack_params", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pitch_normal", 0 ],
					"source" : [ "unpack_params", 2 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pitch_reverse", 0 ],
					"source" : [ "unpack_params", 2 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_scale", 0 ],
					"source" : [ "unpack_params", 3 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "reverse_select", 0 ],
					"source" : [ "unpack_params", 4 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "trigger_grain", 0 ],
					"source" : [ "unpack_params", 5 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "mute_msg", 0 ],
					"source" : [ "trigger_grain", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "thispoly", 0 ],
					"source" : [ "mute_msg", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "env_attack", 0 ],
					"source" : [ "grain_env_time", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_envelope", 0 ],
					"source" : [ "env_attack", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "groove_player", 0 ],
					"source" : [ "position_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "reverse_select", 1 ],
					"source" : [ "pitch_normal", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "reverse_select", 2 ],
					"source" : [ "pitch_reverse", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "groove_player", 1 ],
					"source" : [ "reverse_select", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "env_mult_l", 0 ],
					"source" : [ "groove_player", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "env_mult_r", 0 ],
					"source" : [ "groove_player", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "env_mult_l", 1 ],
					"source" : [ "grain_envelope", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "env_mult_r", 1 ],
					"source" : [ "grain_envelope", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "grain_done", 0 ],
					"source" : [ "grain_envelope", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "thispoly", 0 ],
					"source" : [ "grain_done", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_left", 0 ],
					"source" : [ "pan_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_right", 0 ],
					"source" : [ "pan_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_mult_l", 0 ],
					"source" : [ "env_mult_l", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_mult_r", 0 ],
					"source" : [ "env_mult_r", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_mult_l", 1 ],
					"source" : [ "pan_left", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "pan_mult_r", 1 ],
					"source" : [ "pan_right", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "out_l", 0 ],
					"source" : [ "pan_mult_l", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "out_r", 0 ],
					"source" : [ "pan_mult_r", 0 ]
				}
			}
		]
	}
}
