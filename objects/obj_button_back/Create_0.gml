function press() {
	if (!global.game_ever_started) {
		room_goto(rm_mainmenu)
	} else {
		//checkpoint_read_file()
		var c = instance_create_depth(x, y, depth, obj_cubert);
		c.apply_current_checkpoint();
		c.immobile = false;
	}

}