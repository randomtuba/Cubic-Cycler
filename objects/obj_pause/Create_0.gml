progress_k = 0;
progress = 0;
hover_k = 0;

innerText = "";
innerSpr = -1; //overrides menu spr
image_index_value = 0; //for main pause menu

value = 0.8;
value_setter = function(){
	global.music_vol = value;
	with (obj_music_handler) { audio_sound_gain(song, global.music_vol, 100); }
} //to be modified in instance creation (or not)
pause_menu_func = function(_hover, _click){return;} //to be modified in instance creation (or not)

image_xscale_start = image_xscale;
image_yscale_start = image_yscale;


//functions in question
function pause_menu_hidespr(_hover, _click){ image_alpha = 0; }

function pause_menu_detect_input_mode(_hover, _click){
	image_alpha = 0;
	if (global.gamepad) {
		//innerText = "GAMEPAD";
		innerSpr = controller_xboxone;
	} else {
		innerSpr = keyboard_outline;
		//innerText = "KEYBOARD & MOUSE";
	}
};
function puase_menu_controls_hover(_hover, _click) {
	sprite_index = spr_menubacking_NOT;
	if (_hover && instance_exists(global.pause_menu)) {
		global.pause_menu.alarm[0] = 5;
		global.pause_menu.image_index_value = value;
	}
}
function pause_menu_credits(_hover, _click){
	if (room != rm_credits) {
		if (_click && _hover) {
			with (obj_cubert) { instance_destroy() }
			room_goto(rm_credits);
		}
		innerText = "Credits";
	} else {
		if (_click && _hover) {
			with (obj_button_back) { press(); }
		}
		innerText = "Return";
	}
}
function pause_menu_go_to_menu(_hover, _click){
	if (room != rm_credits && room != rm_mainmenu) {
		if (_click && _hover) {
			with (obj_cubert) { instance_destroy(); }
			room_goto(rm_mainmenu);
		}
		innerSpr = -1;
	} else { innerSpr = -2; }
}
function pause_menu_teleport_act(_hover, _click) {
	var not_ok_room = room == rm_mainmenu || room == rm_controls || room == rm_credits;
	if (value <= global.actmax && !not_ok_room) {
		if (_click && _hover) {
			global.act = value;
			actPlus();
			with (obj_cubert) { apply_current_checkpoint(true); }
		}
		innerSpr = -1;
	} else { innerSpr = -2; }
}
function pause_menu_savefile(_hover, _click) {
	var _exists = file_exists(game_save_id + "checkpoint" + string(value) + ".json");
	
	//override click cuz NO continuous input allowed
	_click = mouse_check_button_pressed(mb_left) || gamepad_button_check_pressed(0, gp_face1);
	if (global.savefile == value) {
		innerText = _exists ? "LOAD" : "EMPTY";
		image_index = 3+_hover;
	} else {
		innerText = _exists ? "SAVE " + string(value) : "NEW " + string(value);
		image_index = 2*_hover;
	}
	
	if (_click && _hover) {
		if (global.savefile != value) { global.savefile = value; }
		else {
			var _success = checkpoint_read_file();
			if (_success) {
				if (room == rm_controls) {
					with (obj_music_handler) { audio_stop_sound(song) }
				}
				with(obj_cubert) { immobile = false; apply_current_checkpoint(); }
				checkpoint_restore_progress()
			}
		}
	}
}
function pause_menu_slider_func(_hover, _click) {
	if (abs(1-progress_k) > 0.025) { return; }

	var _mx = device_mouse_x_to_gui(0);
	var _my = device_mouse_y_to_gui(0);

	if (gamepad_is_connected(0) && global.gamepad) {
		_mx = (global.cam_size[0])*(0.5+0.5*gamepad_axis_value(0, gp_axisrh))
		_my = (global.cam_size[1])*(0.5+0.5*gamepad_axis_value(0, gp_axisrv))
	}

	//override click cuz this takes continuous input
	_click = mouse_check_button(mb_left) || gamepad_button_check(0, gp_face1) || gamepad_button_value(0, gp_shoulderr) > 0.5 || gamepad_button_value(0, gp_shoulderrb) > 0.5;
	value = clamp(value, 0, 1);
	if (_click && _hover) {
		var p = (_mx - (bbox_left+8)) / (bbox_right-bbox_left-16)
		value = lerp(value, p, 0.5);
		value_setter();
	}
	
	draw_set_color(_hover ? (_click ? c_blue : c_aqua) : c_lime);
	draw_set_alpha(image_alpha);
	
	var _w = (bbox_right-8)-(bbox_left+8);
	draw_rectangle(bbox_left+8, bbox_top+8, bbox_left+8 + _w*value, bbox_bottom-8, false);
	draw_sprite_ext(sprite_index, 1, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
	
	draw_set_color(c_white);
	draw_set_alpha(1);
	
}

function pause_menu_fullscreen(_hover, _click) {
	if (!_click || !_hover) return;
	
	if (window_get_fullscreen()) {
		window_set_fullscreen(false);
		window_set_size(1024, 640)
		window_center()
		return
	} else {
		window_set_fullscreen(true);
		window_set_size(display_get_width(), display_get_height())
		window_center()
		return
	}
}

function pause_menu_speedrun(_hover, _click) {
	if (!_click || !_hover) return;
	
	global.speedrunStarted = !global.speedrunStarted
}