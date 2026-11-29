#region Loss State

image_index = lose_state
if (lose_state) {
	lose_timer -= 1
	if (lose_timer <= 0) {
		lose_state = false
		restart()
	}
	
	return;
}

var _cannot_move = immobile || global.pause_menu.image_alpha > 0.2
if ((keyboard_check_pressed(ord("R")) || gamepad_button_check_pressed(0, gp_start)) && !_cannot_move) { restart(); return; }

#endregion Loss State

#region Controls

var gd = gravity_direction;

//down

	var _right = (gamepad_button_check(0, gp_padr) || keyboard_check(vk_right) || keyboard_check(ord("D")) || gamepad_axis_value(0, gp_axislh) > 0.1)
	var _left = (gamepad_button_check(0, gp_padl) || keyboard_check(vk_left) || keyboard_check(ord("A"))  || gamepad_axis_value(0, gp_axislh) < -0.1)
	var _lr = !_cannot_move? (_right - _left) : false
	var _down = (keyboard_check(vk_down) || keyboard_check(ord("S")) || gamepad_button_check(0, gp_padd) || gamepad_axis_value(0, gp_axislv) > 0.5) && !_cannot_move
	var _jump = (keyboard_check(vk_up) || keyboard_check(ord("W")) || keyboard_check(vk_space) || gamepad_button_check(0, gp_padu) || gamepad_button_check(0, gp_face1) || gamepad_axis_value(0, gp_axislv) < -0.5) && !_cannot_move

//left
if(abs(180-gd) <= 1.5 || abs(-180-gd) <= 1.5){
	_jump = (gamepad_button_check(0, gp_padr) || keyboard_check(vk_right) || keyboard_check(ord("D")) || gamepad_axis_value(0, gp_axislh) > 0.1)
	_down = (gamepad_button_check(0, gp_padl) || keyboard_check(vk_left) || keyboard_check(ord("A"))  || gamepad_axis_value(0, gp_axislh) < -0.1)
	_left = (keyboard_check(vk_down) || keyboard_check(ord("S")) || gamepad_button_check(0, gp_padd) || gamepad_axis_value(0, gp_axislv) > 0.5) && !_cannot_move
	_right = (keyboard_check(vk_up) || keyboard_check(ord("W")) || keyboard_check(vk_space) || gamepad_button_check(0, gp_padu) || gamepad_button_check(0, gp_face1) || gamepad_axis_value(0, gp_axislv) < -0.5) && !_cannot_move
	_lr = !_cannot_move ? (_right - _left) : false
}
//up
if(abs(90-gd) <= 1.5){
	_left = (gamepad_button_check(0, gp_padr) || keyboard_check(vk_right) || keyboard_check(ord("D")) || gamepad_axis_value(0, gp_axislh) > 0.1)
	_right = (gamepad_button_check(0, gp_padl) || keyboard_check(vk_left) || keyboard_check(ord("A"))  || gamepad_axis_value(0, gp_axislh) < -0.1)
	_jump = (keyboard_check(vk_down) || keyboard_check(ord("S")) || gamepad_button_check(0, gp_padd) || gamepad_axis_value(0, gp_axislv) > 0.5) && !_cannot_move
	_down = (keyboard_check(vk_up) || keyboard_check(ord("W")) || keyboard_check(vk_space) || gamepad_button_check(0, gp_padu) || gamepad_button_check(0, gp_face1) || gamepad_axis_value(0, gp_axislv) < -0.5) && !_cannot_move
	_lr = !_cannot_move? (_right - _left) : false
}
//right
if(abs(gd) <= 1.5){
	_down = (gamepad_button_check(0, gp_padr) || keyboard_check(vk_right) || keyboard_check(ord("D")) || gamepad_axis_value(0, gp_axislh) > 0.1)
	_jump = (gamepad_button_check(0, gp_padl) || keyboard_check(vk_left) || keyboard_check(ord("A"))  || gamepad_axis_value(0, gp_axislh) < -0.1)
	_right = (keyboard_check(vk_down) || keyboard_check(ord("S")) || gamepad_button_check(0, gp_padd) || gamepad_axis_value(0, gp_axislv) > 0.5) && !_cannot_move
	_left = (keyboard_check(vk_up) || keyboard_check(ord("W")) || keyboard_check(vk_space) || gamepad_button_check(0, gp_padu) || gamepad_button_check(0, gp_face1) || gamepad_axis_value(0, gp_axislv) < -0.5) && !_cannot_move
	_lr = !_cannot_move ? (_right - _left) : false
}


#endregion

#region Movement

var groundCheck = checkGrounded(self, collisions, 5, gravity_direction);
var _grounded = !groundCheck.valid

runEventsAndGrounded(groundCheck.blockers)

#region Horizontal Movement
//down gravity_direction= 270
var move_dir = gravity_direction  + 90;
//left gravity_direction= 180



var move_x = dcos(move_dir);
var move_y = dsin(move_dir);




pos.x_speed += _lr * 0.75 * move_x;
pos.y_speed += _lr * 0.75 * move_y;




#endregion Horizontal Movement

#region Coyote Time

if (_grounded) { coyote_time = global.coyote_time }
else if (coyote_time > 0) { coyote_time-- }

#endregion Coyote Time

#region Gravity

runGravityEvents()

if (!_cannot_move) {
	var _r = _down ? 0.8 : 0.4;
	pos.x_speed += _r * dcos(gravity_direction)
	pos.y_speed -= _r * dsin(gravity_direction)
} else {
	pos.x_speed *= 0.8
	pos.y_speed *= 0.8
}

#endregion Gravity

#region Jumping

// Buffer
if (_jump) { jump_buffer = global.input_buffer_time }
else if (jump_buffer > 0) { jump_buffer-- }

// Cooldown
if (jump_cooldown > 0) { jump_cooldown-- }

if (pos.hit_left_conveyor + pos.hit_right_conveyor + pos.hit_up_conveyor + pos.hit_down_conveyor == 1) {
	conveyor_buffer = global.coyote_time
} else if (conveyor_buffer > 0) { conveyor_buffer-- }

// Jump
if (coyote_time > 0) {
	if (jump_buffer > 0 && jump_cooldown <= 0) {
		audio_play_sound(sfx_jump, 0, false, global.sfx_vol)
		pos.x_speed += (pos.x_speed+10) * dcos(gravity_direction+180)
		pos.y_speed -= (pos.y_speed+10) * dsin(gravity_direction+180)
		
		jump_cooldown = sec / 3
		coyote_time = 0
		jump_buffer = 0
		
		//Apply speed from conveyors
		if (conveyor_buffer > 0) {
			if (pos.hit_left_conveyor) pos.x_speed -= global.conveyor_speed
			if (pos.hit_right_conveyor) pos.x_speed += global.conveyor_speed
			// Reduce drag temporarily
			pos.x_drag = 0.95
			alarm[1] = sec/3
		}
	}
}

#endregion Jumping

var motion = pos.getMotion()
var _steps = max(4, ceil(max(abs(motion.x), abs(motion.y)) / 3)) // as cubert goes faster, more steps are applied
var movement = attemptMoveInSteps_2(self, collisions, motion.x, motion.y, 4, should_screenwrap(), should_screenwrap()&&!global.camera_3d_for_act3, _steps)

runBlockerEvents(movement.blockers)

// Don't reset speed when pushing a box
// "d" is a direction
for (var d = 0; d < 5; d++) {
	var set = movement.blockers[d]
	for (var i = 0; i < array_length(set); i++) {
		var obj = set[i]
		if (instance_exists(obj) && obj.object_index == obj_pushbox) {
			if (d == Direction.Left || d == Direction.Right) { movement.x = true }
			else if (d == Direction.Up || d == Direction.Down) { movement.y = true }
		}
	}
}

// Reset speed if blocked
if (!movement.x) { pos.x_speed = 0 }
if (!movement.y) { pos.y_speed = 0 }

// "Bouncy" landing vfx

var _would_grounded = !movement.y*abs(dsin(gravity_direction)) + !movement.x*abs(dcos(gravity_direction))
if (_would_grounded && !was_grounded) { jump_k = jump_j_max }
was_grounded = _would_grounded
// collision_snap()

#endregion Movement

#region Room Changing

// Horizontal
var _map = get_level_map();
if (x > room_width) {
    if (!should_screenwrap()) {
        global.level_x++
		if (global.level_x >= array_length(_map[global.level_y])) global.level_x = 0
		if (room_index_bounded(global.level_x, global.level_y)) {
			global.buttons_pressed = []
			room_goto(_map[global.level_y][global.level_x])
			pos.setPos(pos.point.getX() - room_width, pos.point.getY(), false)
			if (global.act > 0) set_default_checkpoint(_map[global.level_y][global.level_x])
		} else { global.level_x--; }
    }
}
else if (x < 0) {
    if (!should_screenwrap()) {
        global.level_x--
		if (global.level_x < 0) global.level_x = array_length(_map[global.level_y]) - 1
		if (room_index_bounded(global.level_x, global.level_y)) {
			global.buttons_pressed = []
			room_goto(_map[global.level_y][global.level_x])
			pos.setPos(pos.point.getX() + room_width, pos.point.getY(), false)
			if (global.act > 0) set_default_checkpoint(_map[global.level_y][global.level_x])
		} else { global.level_x++; }
    }
}

// Vertical
if (y > room_height) {
    if (!should_screenwrap()) {
        global.level_y++
		if (global.level_y >= array_length(_map)) {
			if (room == rm2_airlock) {
				audio_stop_all()
				audio_play_sound(sfx_unknown, 100, true, global.music_vol)
				room_goto(rm_unknown)
			} else {
				global.level_y = 0
			}
		}
		if (room_index_bounded(global.level_x, global.level_y)) {
			global.buttons_pressed = []
			room_goto(_map[global.level_y][global.level_x])
			pos.setPos(pos.point.getX(), pos.point.getY() - room_height, false)
			if (global.act > 0) set_default_checkpoint(_map[global.level_y][global.level_x])
		} else { global.level_y--; }
    }
}
else if (y < 0) {
    if (!should_screenwrap()) {
        global.level_y--
		if (global.level_y < 0) global.level_y = array_length(_map) - 1
		if (room_index_bounded(global.level_x, global.level_y)) {
			global.buttons_pressed = []
			room_goto(_map[global.level_y][global.level_x])
			pos.setPos(pos.point.getX(), pos.point.getY() + room_height, false)
			if (global.act > 0) set_default_checkpoint(_map[global.level_y][global.level_x])
		} else { global.level_y++; }
    }
}

#endregion Room Changing

global.default_x = x
global.default_y = y


if (global.debug && keyboard_check_pressed(ord("Q")) && string_starts_with(room_get_name(room), "rm3")) {
	pos.move(0, -(2*keyboard_check(vk_shift)-1)*global.cam_size[1], false);
	if (y > room_height) { pos.move(0, -room_height, false); } 
	if (y < 0) { pos.move(0, +room_height, false); } 
}

if (global.debug && mouse_check_button(mb_right)) { 
	pos.setPos(mouse_x, mouse_y)
	pos.x_speed = 0
	pos.y_speed = 0
}

if (global.debug && (mouse_check_button(mb_middle) || keyboard_check(ord("G")))) {
	var _ang_seg = 90-60*keyboard_check(vk_lshift);
	gravity_direction = _ang_seg*floor((point_direction(x, y, mouse_x, mouse_y)+_ang_seg/2)/_ang_seg)
}

if (abs(180-gd) <= 1.5 || abs(-180-gd) <= 1.5 || abs(gd) <= 1.5) {
	if (pos.y_speed != 0) { image_xscale = sign(pos.y_speed) * (gravity_direction == 0 ? -1 : 1); }
} else {
	if (pos.x_speed != 0) { image_xscale = sign(pos.x_speed) * (gravity_direction == 90 ? -1 : 1); }
}
x_scale = lerp(x_scale, image_xscale, 0.9)