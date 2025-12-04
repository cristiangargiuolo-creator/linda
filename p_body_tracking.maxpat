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
		"rect" : [ 100.0, 100.0, 1200.0, 800.0 ],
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
		"description" : "Body Tracking Module - Webcam-based body and arm tracking",
		"digest" : "Tracks body Z-axis movement and arm activity using cv.jit",
		"tags" : "tracking, cv.jit, body, movement",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [
			{
				"box" : 				{
					"comment" : "Toggle tracking on/off",
					"id" : "inlet_toggle",
					"index" : 1,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Calibrate (bang)",
					"id" : "inlet_calibrate",
					"index" : 2,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 150.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Sensitivity (0-1)",
					"id" : "inlet_sensitivity",
					"index" : 3,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 250.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Smoothing (0-1)",
					"id" : "inlet_smoothing",
					"index" : 4,
					"maxclass" : "inlet",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 350.0, 30.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "toggle_tracking",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 50.0, 70.0, 24.0, 24.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "qmetro_capture",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 50.0, 110.0, 80.0, 22.0 ],
					"text" : "qmetro 33"
				}
			},
			{
				"box" : 				{
					"id" : "jit_grab",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 50.0, 150.0, 150.0, 22.0 ],
					"text" : "jit.grab 640 480 @unique 1"
				}
			},
			{
				"box" : 				{
					"id" : "comment_webcam",
					"linecount" : 2,
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 210.0, 145.0, 150.0, 33.0 ],
					"text" : "Webcam capture\n640x480 @ 30fps"
				}
			},
			{
				"box" : 				{
					"id" : "jit_rgb2luma",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 50.0, 190.0, 100.0, 22.0 ],
					"text" : "jit.rgb2luma"
				}
			},
			{
				"box" : 				{
					"id" : "trigger_flow",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "jit_matrix", "jit_matrix", "jit_matrix" ],
					"patching_rect" : [ 50.0, 230.0, 200.0, 22.0 ],
					"text" : "t jit_matrix jit_matrix jit_matrix"
				}
			},
			{
				"box" : 				{
					"id" : "comment_section_body",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 30.0, 270.0, 180.0, 20.0 ],
					"text" : "=== BODY Z-AXIS TRACKING ==="
				}
			},
			{
				"box" : 				{
					"id" : "cv_jit_faces",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 50.0, 300.0, 120.0, 22.0 ],
					"text" : "cv.jit.faces"
				}
			},
			{
				"box" : 				{
					"id" : "comment_faces",
					"linecount" : 2,
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 180.0, 295.0, 200.0, 33.0 ],
					"text" : "Face detection for Z-axis estimation\n(face size = distance proxy)"
				}
			},
			{
				"box" : 				{
					"id" : "route_face_data",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 50.0, 340.0, 100.0, 22.0 ],
					"text" : "route face"
				}
			},
			{
				"box" : 				{
					"id" : "unpack_face",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "int", "int", "int", "int" ],
					"patching_rect" : [ 50.0, 380.0, 150.0, 22.0 ],
					"text" : "unpack i i i i"
				}
			},
			{
				"box" : 				{
					"id" : "comment_unpack",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 210.0, 380.0, 150.0, 20.0 ],
					"text" : "x, y, width, height"
				}
			},
			{
				"box" : 				{
					"id" : "face_width",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 130.0, 420.0, 40.0, 22.0 ],
					"text" : "+ 0"
				}
			},
			{
				"box" : 				{
					"id" : "face_height",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 180.0, 420.0, 40.0, 22.0 ],
					"text" : "+ 0"
				}
			},
			{
				"box" : 				{
					"id" : "face_size_calc",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 130.0, 460.0, 70.0, 22.0 ],
					"text" : "* 1."
				}
			},
			{
				"box" : 				{
					"id" : "face_size_sqrt",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 130.0, 490.0, 45.0, 22.0 ],
					"text" : "sqrt"
				}
			},
			{
				"box" : 				{
					"id" : "calibration_store",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "float", "bang" ],
					"patching_rect" : [ 150.0, 100.0, 100.0, 22.0 ],
					"text" : "float 150."
				}
			},
			{
				"box" : 				{
					"id" : "comment_calib",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 260.0, 100.0, 150.0, 20.0 ],
					"text" : "Calibrated face size ref"
				}
			},
			{
				"box" : 				{
					"id" : "z_ratio",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 130.0, 530.0, 50.0, 22.0 ],
					"text" : "!/ 150."
				}
			},
			{
				"box" : 				{
					"id" : "z_normalize",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 130.0, 560.0, 120.0, 22.0 ],
					"text" : "scale 0.5 2. 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "z_clip",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 130.0, 590.0, 70.0, 22.0 ],
					"text" : "clip 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "z_velocity_calc",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "float", "float" ],
					"patching_rect" : [ 130.0, 620.0, 80.0, 22.0 ],
					"text" : "delta"
				}
			},
			{
				"box" : 				{
					"id" : "z_velocity_abs",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 130.0, 650.0, 40.0, 22.0 ],
					"text" : "abs"
				}
			},
			{
				"box" : 				{
					"id" : "z_velocity_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 130.0, 680.0, 100.0, 22.0 ],
					"text" : "scale 0. 0.1 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "z_deadzone",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 130.0, 710.0, 120.0, 22.0 ],
					"text" : "expr if($f1<0.05\\,0\\,$f1)"
				}
			},
			{
				"box" : 				{
					"id" : "z_smooth",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "bang" ],
					"patching_rect" : [ 130.0, 740.0, 80.0, 22.0 ],
					"text" : "line~ 0. 50"
				}
			},
			{
				"box" : 				{
					"id" : "z_smooth_out",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 130.0, 770.0, 80.0, 22.0 ],
					"text" : "snapshot~ 30"
				}
			},
			{
				"box" : 				{
					"id" : "comment_section_arm",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 400.0, 270.0, 180.0, 20.0 ],
					"text" : "=== ARM MOVEMENT TRACKING ==="
				}
			},
			{
				"box" : 				{
					"id" : "jit_slide_ref",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 400.0, 300.0, 150.0, 22.0 ],
					"text" : "jit.slide @slide_up 5. @slide_down 5."
				}
			},
			{
				"box" : 				{
					"id" : "comment_slide",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 560.0, 300.0, 150.0, 20.0 ],
					"text" : "Temporal smoothing"
				}
			},
			{
				"box" : 				{
					"id" : "jit_op_diff",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 300.0, 340.0, 120.0, 22.0 ],
					"text" : "jit.op @op absdiff"
				}
			},
			{
				"box" : 				{
					"id" : "comment_diff",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 430.0, 340.0, 150.0, 20.0 ],
					"text" : "Frame difference"
				}
			},
			{
				"box" : 				{
					"id" : "jit_roi_left",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 300.0, 400.0, 200.0, 22.0 ],
					"text" : "jit.submatrix @dim 160 240 @offset 0 0"
				}
			},
			{
				"box" : 				{
					"id" : "comment_roi_left",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 510.0, 400.0, 100.0, 20.0 ],
					"text" : "Left arm ROI"
				}
			},
			{
				"box" : 				{
					"id" : "jit_roi_right",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "jit_matrix", "" ],
					"patching_rect" : [ 520.0, 400.0, 220.0, 22.0 ],
					"text" : "jit.submatrix @dim 160 240 @offset 480 0"
				}
			},
			{
				"box" : 				{
					"id" : "comment_roi_right",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 750.0, 400.0, 100.0, 20.0 ],
					"text" : "Right arm ROI"
				}
			},
			{
				"box" : 				{
					"id" : "jit_3m_left",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 300.0, 450.0, 80.0, 22.0 ],
					"text" : "jit.3m"
				}
			},
			{
				"box" : 				{
					"id" : "jit_3m_right",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 520.0, 450.0, 80.0, 22.0 ],
					"text" : "jit.3m"
				}
			},
			{
				"box" : 				{
					"id" : "unpack_left",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "float", "float", "float" ],
					"patching_rect" : [ 300.0, 490.0, 100.0, 22.0 ],
					"text" : "unpack f f f"
				}
			},
			{
				"box" : 				{
					"id" : "unpack_right",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "float", "float", "float" ],
					"patching_rect" : [ 520.0, 490.0, 100.0, 22.0 ],
					"text" : "unpack f f f"
				}
			},
			{
				"box" : 				{
					"id" : "arm_left_mean",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 350.0, 530.0, 50.0, 22.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "arm_right_mean",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 570.0, 530.0, 50.0, 22.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "arm_combine",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 400.0, 570.0, 100.0, 22.0 ],
					"text" : "maximum"
				}
			},
			{
				"box" : 				{
					"id" : "comment_combine",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 510.0, 570.0, 150.0, 20.0 ],
					"text" : "Combined arm activity"
				}
			},
			{
				"box" : 				{
					"id" : "arm_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 400.0, 610.0, 120.0, 22.0 ],
					"text" : "scale 0. 50. 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "arm_clip",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 400.0, 650.0, 70.0, 22.0 ],
					"text" : "clip 0. 1."
				}
			},
			{
				"box" : 				{
					"id" : "arm_deadzone",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 400.0, 690.0, 120.0, 22.0 ],
					"text" : "expr if($f1<0.08\\,0\\,$f1)"
				}
			},
			{
				"box" : 				{
					"id" : "arm_smooth",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "bang" ],
					"patching_rect" : [ 400.0, 730.0, 80.0, 22.0 ],
					"text" : "line~ 0. 80"
				}
			},
			{
				"box" : 				{
					"id" : "arm_smooth_out",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 400.0, 770.0, 80.0, 22.0 ],
					"text" : "snapshot~ 30"
				}
			},
			{
				"box" : 				{
					"id" : "sensitivity_mult_z",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 250.0, 680.0, 50.0, 22.0 ],
					"text" : "* 1."
				}
			},
			{
				"box" : 				{
					"id" : "sensitivity_mult_arm",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 530.0, 690.0, 50.0, 22.0 ],
					"text" : "* 1."
				}
			},
			{
				"box" : 				{
					"id" : "smoothing_line_z",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 350.0, 100.0, 100.0, 22.0 ],
					"text" : "pack f 50"
				}
			},
			{
				"box" : 				{
					"id" : "smoothing_scale",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 350.0, 70.0, 100.0, 22.0 ],
					"text" : "scale 0. 1. 10 200"
				}
			},
			{
				"box" : 				{
					"comment" : "Z-axis velocity (0-1) for audio glitch",
					"id" : "outlet_z_velocity",
					"index" : 1,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 130.0, 830.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Arm activity (0-1) for video glitch",
					"id" : "outlet_arm_activity",
					"index" : 2,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 400.0, 830.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Debug: raw tracking matrix",
					"id" : "outlet_debug_matrix",
					"index" : 3,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 700.0, 830.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"comment" : "Debug: tracking values (list)",
					"id" : "outlet_debug_values",
					"index" : 4,
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 800.0, 830.0, 30.0, 30.0 ]
				}
			},
			{
				"box" : 				{
					"id" : "debug_pack",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 700.0, 780.0, 150.0, 22.0 ],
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
					"patching_rect" : [ 900.0, 50.0, 60.0, 22.0 ],
					"text" : "loadbang"
				}
			},
			{
				"box" : 				{
					"id" : "default_init",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 900.0, 90.0, 150.0, 22.0 ],
					"text" : "open"
				}
			},
			{
				"box" : 				{
					"id" : "no_face_default",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 370.0, 100.0, 22.0 ],
					"text" : "if $i1 == 0 then 150 150 100 100"
				}
			}
		],
		"lines" : [
			{
				"patchline" : 				{
					"destination" : [ "toggle_tracking", 0 ],
					"source" : [ "inlet_toggle", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "calibration_store", 0 ],
					"source" : [ "inlet_calibrate", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "smoothing_scale", 0 ],
					"source" : [ "inlet_smoothing", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "qmetro_capture", 0 ],
					"source" : [ "toggle_tracking", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_grab", 0 ],
					"source" : [ "qmetro_capture", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_rgb2luma", 0 ],
					"source" : [ "jit_grab", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "trigger_flow", 0 ],
					"source" : [ "jit_rgb2luma", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "cv_jit_faces", 0 ],
					"source" : [ "trigger_flow", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_op_diff", 0 ],
					"source" : [ "trigger_flow", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_slide_ref", 0 ],
					"source" : [ "trigger_flow", 2 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_debug_matrix", 0 ],
					"source" : [ "trigger_flow", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "route_face_data", 0 ],
					"source" : [ "cv_jit_faces", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "unpack_face", 0 ],
					"source" : [ "route_face_data", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "face_width", 0 ],
					"source" : [ "unpack_face", 2 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "face_height", 0 ],
					"source" : [ "unpack_face", 3 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "face_size_calc", 0 ],
					"source" : [ "face_width", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "face_size_calc", 1 ],
					"source" : [ "face_height", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "face_size_sqrt", 0 ],
					"source" : [ "face_size_calc", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_ratio", 0 ],
					"source" : [ "face_size_sqrt", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "calibration_store", 1 ],
					"source" : [ "face_size_sqrt", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_ratio", 1 ],
					"source" : [ "calibration_store", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_normalize", 0 ],
					"source" : [ "z_ratio", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_clip", 0 ],
					"source" : [ "z_normalize", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_velocity_calc", 0 ],
					"source" : [ "z_clip", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_velocity_abs", 0 ],
					"source" : [ "z_velocity_calc", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_velocity_scale", 0 ],
					"source" : [ "z_velocity_abs", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_deadzone", 0 ],
					"source" : [ "z_velocity_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_smooth", 0 ],
					"source" : [ "z_deadzone", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "z_smooth_out", 0 ],
					"source" : [ "z_smooth", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_z_velocity", 0 ],
					"source" : [ "z_smooth_out", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_op_diff", 1 ],
					"source" : [ "jit_slide_ref", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_roi_left", 0 ],
					"source" : [ "jit_op_diff", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_roi_right", 0 ],
					"source" : [ "jit_op_diff", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_3m_left", 0 ],
					"source" : [ "jit_roi_left", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_3m_right", 0 ],
					"source" : [ "jit_roi_right", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "unpack_left", 0 ],
					"source" : [ "jit_3m_left", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "unpack_right", 0 ],
					"source" : [ "jit_3m_right", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_left_mean", 0 ],
					"source" : [ "unpack_left", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_right_mean", 0 ],
					"source" : [ "unpack_right", 1 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_combine", 0 ],
					"source" : [ "arm_left_mean", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_combine", 1 ],
					"source" : [ "arm_right_mean", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_scale", 0 ],
					"source" : [ "arm_combine", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_clip", 0 ],
					"source" : [ "arm_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_deadzone", 0 ],
					"source" : [ "arm_clip", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_smooth", 0 ],
					"source" : [ "arm_deadzone", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "arm_smooth_out", 0 ],
					"source" : [ "arm_smooth", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_arm_activity", 0 ],
					"source" : [ "arm_smooth_out", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "smoothing_line_z", 0 ],
					"source" : [ "smoothing_scale", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "debug_pack", 0 ],
					"source" : [ "z_smooth_out", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "debug_pack", 1 ],
					"source" : [ "arm_smooth_out", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "outlet_debug_values", 0 ],
					"source" : [ "debug_pack", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "default_init", 0 ],
					"source" : [ "loadbang", 0 ]
				}
			},
			{
				"patchline" : 				{
					"destination" : [ "jit_grab", 0 ],
					"source" : [ "default_init", 0 ]
				}
			}
		]
	}
}
