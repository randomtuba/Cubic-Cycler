function actPlus(){
		global.actsaved = global.act
		
		// refresh map var and generators destroyed map
		_map = get_level_map();
		global.generators_destroyed_map = []
		for (var i=0; i<array_length(_map); i++) {
			array_push(global.generators_destroyed_map, []);
			for (var j=0; j<array_length(_map[0]); j++) {
				array_push(global.generators_destroyed_map[i], false);
			}
		}
		
		// set new checkpoint data and go to start room
		if (global.act == 3) {
			global.checkpoint_room = rm3_test
			global.checkpoint_level_x = 0
			global.checkpoint_level_y = 0
			global.level_x = 0
			global.level_y = 0
			
		} else if (global.act == 1) {
			global.checkpoint_room = rm_start
			global.checkpoint_level_x = 2
			global.checkpoint_level_y = 1
			global.checkpoint_x = 64
			global.checkpoint_y = 480
			
			global.level_x = 2
			global.level_y = 1
			room_goto(rm_start)
		} else if (global.act == 0) {
			global.checkpoint_room = rm_tut_top_left
			global.checkpoint_level_x = 0
			global.checkpoint_level_y = 0
			
			global.level_x = 0
			global.level_y = 0
			room_goto(rm_tut_top_left)
		} else {
			global.checkpoint_room = rm2_camera_intro
			global.checkpoint_level_x = 2
			global.checkpoint_level_y = 3
			global.checkpoint_x = 480
			global.checkpoint_y = 480
			
			global.level_x = 2
			global.level_y = 3
			room_goto(rm2_camera_intro)
		}
		global.actmax = max(global.actmax, global.act)
		
		// unfreeze cubert
		with (obj_cubert) { immobile = false }
		
		checkpoint_write_file()
}
