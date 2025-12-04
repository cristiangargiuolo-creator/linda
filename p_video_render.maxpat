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
		"description" : "Video Render Module - 3D face rendering with glitch shader effects",
		"digest" : "Renders 3D face model with GLSL glitch effects controlled by arm movement",
		"tags" : "video, 3D, opengl, glitch, shader",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [
			{
				"box" : 				{
					"comment" : "Arm glitch amount (0-1)",
					"id" : "inlet_arm_glitch",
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
					"comment" : "Toggle rendering on/off",
					"id" : "inlet_render_toggle",
					"index" : 2,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 200.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Model file path (.obj)",
					"id" : "inlet_model_path",
					"index" : 3,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 350.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Glitch intensity multiplier",
					"id" : "inlet_intensity",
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
					"comment" : "Fullscreen toggle",
					"id" : "inlet_fullscreen",
					"index" : 5,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 650.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "comment_title",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 800.0, 30.0, 350.0, 20.0 ],
					"text" : "=== 3D FACE RENDER ENGINE WITH GLITCH SHADERS ==="
				}
			},
			{
				"box" : 				{
					"id" : "glitch_intensity",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 50.0, 80.0, 50.0, 22.0 ],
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
					"patching_rect" : [ 500.0, 80.0, 50.0, 22.0 ],
					"text" : "float 1."
				}
			},
			{
				"box" : 				{
					"id" : "render_toggle",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 200.0, 80.0, 24.0, 24.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "render_metro",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 200.0, 120.0, 80.0, 22.0 ],
					"text" : "qmetro 16"
				}
			},
			{
				"box" : 				{
					"id" : "comment_metro",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 290.0, 120.0, 150.0, 20.0 ],
					"text" : "~60fps render rate"
				}
			},
			{
				"box" : 				{
					"id" : "jit_world",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 200.0, 160.0, 300.0, 22.0 ],
					"text" : "jit.world face_ctx @erase_color 0.05 0.05 0.08 1. @fsaa 1"
				}
			},
			{
				"box" : 				{
					"id" : "comment_world",
					"linecount" : 2,
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 510.0, 155.0, 200.0, 33.0 ],
					"text" : "OpenGL context with dark\nbackground, antialiasing"
				}
			},
			{
				"box" : 				{
					"id" : "fullscreen_msg",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 650.0, 80.0, 100.0, 22.0 ],
					"text" : "prepend fullscreen"
				}
			},
			{
				"box" : 				{
					"id" : "comment_section_model",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 200.0, 200.0, 20.0 ],
					"text" : "=== 3D MODEL LOADING ==="
				}
			},
			{
				"box" : 				{
					"id" : "model_read",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 350.0, 80.0, 80.0, 22.0 ],
					"text" : "prepend read"
				}
			},
			{
				"box" : 				{
					"id" : "jit_gl_model",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_gl_texture", "" ],
					"patching_rect" : [ 50.0, 250.0, 400.0, 22.0 ],
					"text" : "jit.gl.model face_ctx @name face_model @smooth_shading 1 @lighting_enable 1"
				}
			},
			{
				"box" : 				{
					"id" : "comment_model",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 460.0, 250.0, 200.0, 20.0 ],
					"text" : "3D face model with smooth shading"
				}
			},
			{
				"box" : 				{
					"id" : "model_position",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 290.0, 100.0, 22.0 ],
					"text" : "position 0. 0. -3."
				}
			},
			{
				"box" : 				{
					"id" : "model_scale",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 160.0, 290.0, 80.0, 22.0 ],
					"text" : "scale 1. 1. 1."
				}
			},
			{
				"box" : 				{
					"id" : "model_rotate_y",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 270.0, 290.0, 80.0, 22.0 ],
					"text" : "phasor~ 0.05"
				}
			},
			{
				"box" : 				{
					"id" : "rotate_scale",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 270.0, 320.0, 100.0, 22.0 ],
					"text" : "scale~ 0. 1. 0. 360."
				}
			},
			{
				"box" : 				{
					"id" : "rotate_sample",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 270.0, 350.0, 80.0, 22.0 ],
					"text" : "snapshot~ 30"
				}
			},
			{
				"box" : 				{
					"id" : "rotate_msg",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 270.0, 380.0, 120.0, 22.0 ],
					"text" : "prepend rotatexyz 0."
				}
			},
			{
				"box" : 				{
					"id" : "rotate_finish",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 270.0, 410.0, 60.0, 22.0 ],
					"text" : "append 0."
				}
			},
			{
				"box" : 				{
					"id" : "comment_section_shader",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 500.0, 200.0, 200.0, 20.0 ],
					"text" : "=== GLITCH SHADER SYSTEM ==="
				}
			},
			{
				"box" : 				{
					"id" : "jit_gl_shader",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 500.0, 250.0, 300.0, 22.0 ],
					"text" : "jit.gl.shader face_ctx @name glitch_shader @file glitch.jxs"
				}
			},
			{
				"box" : 				{
					"id" : "comment_shader",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 810.0, 250.0, 200.0, 20.0 ],
					"text" : "GLSL glitch effect shader"
				}
			},
			{
				"box" : 				{
					"id" : "shader_assign",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 500.0, 290.0, 150.0, 22.0 ],
					"text" : "shader glitch_shader"
				}
			},
			{
				"box" : 				{
					"id" : "glitch_amount_param",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 120.0, 150.0, 22.0 ],
					"text" : "prepend param glitch_amount"
				}
			},
			{
				"box" : 				{
					"id" : "time_counter",
					"maxclass" : "newobj",
					"numinlets" : 5,
					"numoutlets" : 4,
					"outlettype" : [ "int", "", "", "int" ],
					"patching_rect" : [ 600.0, 320.0, 100.0, 22.0 ],
					"text" : "counter"
				}
			},
			{
				"box" : 				{
					"id" : "time_scale",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 600.0, 350.0, 60.0, 22.0 ],
					"text" : "* 0.016"
				}
			},
			{
				"box" : 				{
					"id" : "time_param",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 600.0, 380.0, 100.0, 22.0 ],
					"text" : "prepend param time"
				}
			},
			{
				"box" : 				{
					"id" : "noise_seed",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 720.0, 320.0, 80.0, 22.0 ],
					"text" : "drunk 1000 50"
				}
			},
			{
				"box" : 				{
					"id" : "noise_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 720.0, 350.0, 100.0, 22.0 ],
					"text" : "scale 0 1000 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "noise_param",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 720.0, 380.0, 130.0, 22.0 ],
					"text" : "prepend param noise_seed"
				}
			},
			{
				"box" : 				{
					"id" : "chromatic_calc",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 450.0, 120.0, 22.0 ],
					"text" : "scale 0. 1. 0. 0.05"
				}
			},
			{
				"box" : 				{
					"id" : "chromatic_param",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 480.0, 180.0, 22.0 ],
					"text" : "prepend param chromatic_offset"
				}
			},
			{
				"box" : 				{
					"id" : "displacement_calc",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 250.0, 450.0, 100.0, 22.0 ],
					"text" : "scale 0. 1. 0. 0.3"
				}
			},
			{
				"box" : 				{
					"id" : "displacement_param",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 250.0, 480.0, 180.0, 22.0 ],
					"text" : "prepend param displacement_amount"
				}
			},
			{
				"box" : 				{
					"id" : "scanline_calc",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 450.0, 100.0, 22.0 ],
					"text" : "scale 0. 1. 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "scanline_param",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 480.0, 180.0, 22.0 ],
					"text" : "prepend param scanline_intensity"
				}
			},
			{
				"box" : 				{
					"id" : "comment_section_post",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 530.0, 200.0, 20.0 ],
					"text" : "=== POST PROCESSING ==="
				}
			},
			{
				"box" : 				{
					"id" : "jit_gl_node_capture",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_gl_texture", "" ],
					"patching_rect" : [ 50.0, 560.0, 250.0, 22.0 ],
					"text" : "jit.gl.node face_ctx @name render_node @capture 1"
				}
			},
			{
				"box" : 				{
					"id" : "jit_gl_slab_post",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_gl_texture", "" ],
					"patching_rect" : [ 50.0, 600.0, 300.0, 22.0 ],
					"text" : "jit.gl.slab face_ctx @file td.rota.jxs @inputs 1"
				}
			},
			{
				"box" : 				{
					"id" : "comment_slab",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 360.0, 600.0, 200.0, 20.0 ],
					"text" : "Post-processing rotation/scale"
				}
			},
			{
				"box" : 				{
					"id" : "jit_gl_videoplane",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_gl_texture", "" ],
					"patching_rect" : [ 50.0, 640.0, 300.0, 22.0 ],
					"text" : "jit.gl.videoplane face_ctx @transform_reset 2 @blend_enable 1"
				}
			},
			{
				"box" : 				{
					"id" : "comment_videoplane",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 360.0, 640.0, 200.0, 20.0 ],
					"text" : "Final output to screen"
				}
			},
			{
				"box" : 				{
					"id" : "jit_gl_light",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 500.0, 560.0, 300.0, 22.0 ],
					"text" : "jit.gl.light face_ctx @position 2. 2. 4. @diffuse 1. 0.95 0.9 1."
				}
			},
			{
				"box" : 				{
					"id" : "comment_light",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 810.0, 560.0, 150.0, 20.0 ],
					"text" : "Main light source"
				}
			},
			{
				"box" : 				{
					"id" : "jit_gl_light_fill",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 500.0, 600.0, 300.0, 22.0 ],
					"text" : "jit.gl.light face_ctx @position -1. -1. 2. @diffuse 0.3 0.4 0.5 1."
				}
			},
			{
				"box" : 				{
					"id" : "comment_light_fill",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 810.0, 600.0, 150.0, 20.0 ],
					"text" : "Fill light (cooler)"
				}
			},
			{
				"box" : 				{
					"id" : "fps_counter",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "" ],
					"patching_rect" : [ 850.0, 160.0, 50.0, 22.0 ],
					"text" : "jit.fpsgui"
				}
			},
			{
				"box" : 				{
					"comment" : "Rendered texture output",
					"id" : "outlet_texture",
					"index" : 1,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 50.0, 700.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Current FPS",
					"id" : "outlet_fps",
					"index" : 2,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 850.0, 700.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Debug: shader params",
					"id" : "outlet_debug",
					"index" : 3,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 950.0, 700.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "debug_pack",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 850.0, 650.0, 150.0, 22.0 ],
					"text" : "pack f f f f"
				}
			},
			{
				"box" : 				{
					"id" : "loadbang",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 1000.0, 80.0, 60.0, 22.0 ],
					"text" : "loadbang"
				}
			},
			{
				"box" : 				{
					"id" : "init_trigger",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "bang", "bang", "bang", "bang" ],
					"patching_rect" : [ 1000.0, 120.0, 80.0, 22.0 ],
					"text" : "t b b b b"
				}
			},
			{
				"box" : 				{
					"id" : "default_model",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1000.0, 160.0, 150.0, 22.0 ],
					"text" : "read face_default.obj"
				}
			}
		],
		"lines" : [
			{
				"patchline" : 				{
					"destination" : [ "glitch_intensity", 0 ],
					"source" : [ "inlet_arm_glitch", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "render_toggle", 0 ],
					"source" : [ "inlet_render_toggle", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "model_read", 0 ],
					"source" : [ "inlet_model_path", 0 ]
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
					"destination" : [ "fullscreen_msg", 0 ],
					"source" : [ "inlet_fullscreen", 0 ]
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
					"destination" : [ "render_metro", 0 ],
					"source" : [ "render_toggle", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_world", 0 ],
					"source" : [ "render_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "time_counter", 0 ],
					"source" : [ "render_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "noise_seed", 0 ],
					"source" : [ "render_metro", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "fps_counter", 0 ],
					"source" : [ "jit_world", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_world", 0 ],
					"source" : [ "fullscreen_msg", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_model", 0 ],
					"source" : [ "model_read", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "glitch_amount_param", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "chromatic_calc", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "displacement_calc", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "scanline_calc", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "debug_pack", 0 ],
					"source" : [ "glitch_intensity", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_shader", 0 ],
					"source" : [ "glitch_amount_param", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_model", 0 ],
					"source" : [ "model_position", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_model", 0 ],
					"source" : [ "model_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "rotate_scale", 0 ],
					"source" : [ "model_rotate_y", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "rotate_sample", 0 ],
					"source" : [ "rotate_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "rotate_msg", 0 ],
					"source" : [ "rotate_sample", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "rotate_finish", 0 ],
					"source" : [ "rotate_msg", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_model", 0 ],
					"source" : [ "rotate_finish", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_model", 0 ],
					"source" : [ "shader_assign", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "time_scale", 0 ],
					"source" : [ "time_counter", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "time_param", 0 ],
					"source" : [ "time_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_shader", 0 ],
					"source" : [ "time_param", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "noise_scale", 0 ],
					"source" : [ "noise_seed", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "noise_param", 0 ],
					"source" : [ "noise_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_shader", 0 ],
					"source" : [ "noise_param", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "chromatic_param", 0 ],
					"source" : [ "chromatic_calc", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_shader", 0 ],
					"source" : [ "chromatic_param", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "displacement_param", 0 ],
					"source" : [ "displacement_calc", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_shader", 0 ],
					"source" : [ "displacement_param", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "scanline_param", 0 ],
					"source" : [ "scanline_calc", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_shader", 0 ],
					"source" : [ "scanline_param", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_texture", 0 ],
					"source" : [ "jit_gl_videoplane", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_fps", 0 ],
					"source" : [ "fps_counter", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_debug", 0 ],
					"source" : [ "debug_pack", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "init_trigger", 0 ],
					"source" : [ "loadbang", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "default_model", 0 ],
					"source" : [ "init_trigger", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "model_position", 0 ],
					"source" : [ "init_trigger", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "model_scale", 0 ],
					"source" : [ "init_trigger", 2 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "shader_assign", 0 ],
					"source" : [ "init_trigger", 3 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_gl_model", 0 ],
					"source" : [ "default_model", 0 ]
				}
			}
		]
	}
}
