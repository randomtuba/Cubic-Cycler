var _game_restart = keyboard_check_pressed(vk_f5);
if (global.debug && _game_restart) { game_restart(); }

//on mac, i can't use f11 for some reaoson
if (keyboard_check_pressed(vk_f11) || keyboard_check_pressed(vk_f4)) {
	if (window_get_fullscreen()) {
		window_set_fullscreen(false);
		window_set_size(1024, 640)
		window_center()
	} else {
		window_set_fullscreen(true);
		window_set_size(display_get_width(), display_get_height())
		window_center()
	}
}

	
// Disable generators quickly (DEBUG TOOL)
if (global.debug && keyboard_check_pressed(vk_backspace)){
	var status = global.generators_destroyed_map[global.level_x][global.level_y];
	with (obj_generator) { turn_off(!status); }
	global.generators_destroyed_map[global.level_x][global.level_y] = !status;
}

// Skip to credits, debug only ofc
if (global.debug && keyboard_check_pressed(ord("C"))) {
	with (obj_music_handler) game_done = true
	audio_stop_all()
	instance_destroy(obj_cubert)
	instance_destroy(obj_world_map)
	room_goto(rm_winscreen)
}


if (global.camera_follows_player_for_act2) {
	var a = 0.2;
	var do_lerp = !should_screenwrap() || global.pedestal_active;
	update_camera(global.cam_size, true, global.pedestal_active ? global.pedestal : noone, a*do_lerp, global.pedestal_active);
	//no interpolate during should_screenwrap means camera should stay still
}

// if (keyboard_check_pressed(vk_f3)) { global.debug = !global.debug; }
if (keyboard_check_pressed(ord("M")) || gamepad_button_check_pressed(0, gp_face4)) { global.minimap = !global.minimap; view_visible[6] = false; }
var _mass = gamepad_button_check_pressed(0, gp_padl) && gamepad_button_check_pressed(0, gp_padd) && gamepad_button_check_pressed(0, gp_face1) && gamepad_button_check_pressed(0, gp_face3)
if (global.debug && (keyboard_check_pressed(ord("P")) || _mass)) { global.camera_3d_for_act3 = ! global.camera_3d_for_act3; }
timer++;