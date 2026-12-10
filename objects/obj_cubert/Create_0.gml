// main vars
depth = -999
pos = new Position(x, y, 0.90, 0.99, self)
global.checkpoint_level_gravity = 270;
rotation = 0;
x_scale = 0.5;
y_scale = 0.5;
collisions = []; update_collisions();
immobile = true
visible = false

// lose state
lose_state = false
lose_timer = 0

// quality of life vars
coyote_time = 0
jump_buffer = 0
jump_cooldown = 0
springyspring = 0
springxspring = 0
conveyor_buffer = 0

// Landing "bouncy" vfx
jump_k = 0;
jump_j_max = sec;
bounciness = 10;
was_grounded = false

function restart() {
	apply_current_checkpoint();
	
	/* show_debug_message("===== CUBERT DEATH =====");
	show_debug_message("X: " + string(x));
	show_debug_message("Y: " + string(y));
	show_debug_message("RESTART CALLED");
	show_debug_message("savefile = " + string(global.savefile));
	show_debug_message("checkpoint_id = " + string(global.checkpoint_id));
	show_debug_message("Room: " + string(global.checkpoint_room));
	show_debug_message("Level X: " + string(global.checkpoint_level_x));
	show_debug_message("Level Y: " + string(global.checkpoint_level_y));
	show_debug_message("Player X: " + string(global.checkpoint_x));
	show_debug_message("Player Y: " + string(global.checkpoint_y));
	show_debug_message("Gravity: " + string(global.checkpoint_level_gravity)); */
		
}

function apply_current_checkpoint(_force_og_position = false) {
	visible = true
	if (global.checkpoint_id == -1 || _force_og_position) {
		if (global.act == 1) {
			room_goto(rm_start)
			global.level_x = 2
			global.level_y = 1
			pos.setPos(64, 480)
			
		} else if (global.act == 2) {
			
			room_goto(rm2_camera_intro)
			global.level_x = 2
			global.level_y = 3
			pos.setPos(480, 480, false)
			
		} else {
			
			room_goto(rm_tut_top_left)
			global.level_x = 0
			global.level_y = 0
			pos.setPos(128, 480)
		}
	} else {
		if (global.actsaved != global.act) {
			global.act = global.actsaved
			actPlus()
		}
		
		room_goto(global.checkpoint_room)
		global.level_x = global.checkpoint_level_x
		global.level_y = global.checkpoint_level_y
		if(global.act == 2){
			pos.setPos(global.checkpoint_x, global.checkpoint_y,false);
		}
		else{
			pos.setPos(global.checkpoint_x, global.checkpoint_y)
			}
		gravity_direction = global.checkpoint_level_gravity;
		
	}
	pos.x_speed = 0
	pos.y_speed = 0
}

function set_default_checkpoint(_room = room) {
	global.checkpoint_id = "default"
	with (obj_world_map) {
		var _spawn = get_spawn_coords_by_room(_room)
		global.checkpoint_x = _spawn[0]
		global.checkpoint_y = _spawn[1]
	}
	global.checkpoint_room = _room
	global.checkpoint_level_x = global.level_x
	global.checkpoint_level_y = global.level_y
	global.checkpoint_level_gravity = image_angle - 90;
		
	checkpoint_write_file();
}

function update_collisions() {
	with (obj_global) { other.collisions = get_active_collisions() }
}

function room_index_bounded(_i = global.level_x, _j = global.level_y) {
	var _map = get_level_map();
	//return true
	return (_j >= 0) && (_j < array_length(_map)) &&
		(_i >= 0) && (_i < array_length(_map[0])) &&
		_map[_j][_i] != -1
}

function collision_snap(max_push = 24) {
	var _contact = checkValidMoveAllDirections(self, collisions, 0, 0)
	
	// checking edge cases (literally!)
	var _overlapping = !_contact.valid[Direction.None]
	var _blocked_somewhere = !_contact.valid[Direction.Up]
		|| !_contact.valid[Direction.Down]
		|| !_contact.valid[Direction.Left]
		|| !_contact.valid[Direction.Right]
		
	if (!_overlapping || _blocked_somewhere) { return }
	
	// don't activate when touching a conveyor
	if (pos.hit_left_conveyor || pos.hit_right_conveyor
	|| pos.hit_up_conveyor || pos.hit_down_conveyor
	|| conveyor_buffer > 0) { return }
	
	// push cubert out from the floor
	for (var _dist = 1; _dist <= max_push; _dist++) {
		// offsets based on gravity direction
		var _offset_x = -dcos(gravity_direction) * _dist
		var _offset_y = dsin(gravity_direction) * _dist
		
		if (checkValidMoveGM(self, collisions, _offset_x, _offset_y, Direction.None).valid) {
			pos.move(_offset_x, _offset_y, should_screenwrap())
			pos.x_speed = 0
			pos.y_speed = 0
			return
		}
	}
}