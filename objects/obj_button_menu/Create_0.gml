image_speed = 0
depth = 10094
alarm[0] = 0.2*sec

function run_button_menu(_x = x) {
	if (alarm[0] > 0) { return; }
	if (_x > 690) {
		//room_goto(rm_controls)
		room_goto(rm_credits)
	} else {
		if (!global.game_ever_started) {
			with (obj_music_handler) { audio_stop_sound(song) }
			global.act = 0;
			global.actsaved = 0;
			global.game_ever_started = true
			global.checkpoint_id = -1;
			global.checkpoint_level_gravity = 270;
			with (obj_cubert) { gravity_direction = 270; immobile = false; visible = true }
			room_goto(rm_tut_top_left)
			checkpoint_reset_progress()
		} else {
			var c = instance_create_depth(x, y, depth, obj_cubert);
			c.immobile = false;
			c.apply_current_checkpoint();
		}
	}
}