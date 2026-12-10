#region Macros

#macro sec game_get_speed(gamespeed_fps)

#macro COLLISION_UPDATE_LISTENERS [obj_cubert, obj_pushbox, obj_moving_platform]
#macro FREELY_MOVABLE_OBJECTS [obj_cubert, obj_pushbox]
#macro HAVE_CONTACT_BEHAVIOUR [obj_spring, obj_button, obj_button_cubert, obj_checkpoint, obj_generator, obj_spikes, obj_spikeball, obj_spike_low]
#macro HAVE_GROUNDED_BEHAVIOUR [obj_conveyor, obj_moving_platform]
#macro HAVE_BLOCKER_BEHAVIOUR [obj_pushbox, obj_block_fragile, obj_conveyor]

#endregion Macros

font_enable_effects(MainFont, true, {
    outlineEnable: true,
    outlineDistance: 2,
    outlineColour: make_colour_rgb(85, 85, 85),
    outlineAlpha: 1
});

font_enable_effects(BigFont, true, {
    outlineEnable: true,
    outlineDistance: 2,
    outlineColour: make_colour_rgb(85, 85, 85),
    outlineAlpha: 1
});

randomize()

if (instance_number(obj_global) > 1) { instance_destroy(); return; }

depth += 100;
timer = 0;

#region Variables

global.debug = false;
global.minimap = false;
global.gamepad = false;

global.pause_menu = instance_nearest(x, y, obj_pause);
global.map_holder_pausemenu_obj = noone;
global.music_vol = 0.8; //0 to 1
global.sfx_vol = 0.8;

global.camera_follows_player_for_act2 = false;
global.cam_size = [1024, 640];
global.pedestal = noone;
global.camera_3d_for_act3 = false;
global.camera_3d_progress = 0;
global.camera_3d_cubert_depth = 0;
global.camera_3d_cubert_depth_k = 0;
camera_3d_progress_prev = 0;
camera_3d_depth_ratio = 0.5;

global.use_background = true
global.background_scale = 2

// stores the position of the player
global.default_x = 0
global.default_y = 0

// platformer physics quality of life
global.coyote_time = 5
global.input_buffer_time = 5

// Conveyors and Tractor Beams
global.conveyor_speed = 5
global.tractor_strength = 0.5

// stores the map layout and current room
global.level_x = 0
global.level_y = 0

// is screen wrap active for act 2?
global.pedestal_active = true

global.tutorial_map = [
	[rm_tut_top_left, rm_tut_top_right],
	[rm_tut_bottom_left, rm_tut_bottom_right],
]

global.act1_map = [
	[rm_tesseract_1, rm_pushbox_and_fragile, rm_many_buttons, rm_spikes],
	[rm_spring_boost, rm_pushbox_intro, rm_start, rm_spring_intro],
	[rm_climb, rm_pushbox_fall, rm_spring_box, rm_spring_hard],
	[rm_fall, rm_fragile_blocks, rm_doubledown, rm_awkward],
]

global.act2_map = [
	[-1, -1, rm2_air_tricks, -1, -1],
	[-1, rm2_puzzle_and_secret, rm2_gravity2, -1, -1],
	[rm2_conveyor_final, -1, rm2_gravity_intro, -1, rm2_mp_3],
	[rm2_wall_launch, rm2_go_zoom, rm2_camera_intro, rm2_mp_1, rm2_mp_2],
	[-1, -1, rm2_airlock, -1, -1],
]

global.act3_map = [
	[rm3_test, rm3_test_2],
]

// stores current act
global.act = 0
global.actmax = 0
global.game_ever_started = false
global.actsaved = 0
global.savefile = 1

global.generators_destroyed_map = []
global.room_explored_map = []
global.buttons_pressed = []
global.tesseracts = [[],[false,false,false,false]] // 0 is for collected tesseracts, 1 is for placed tesseracts

//fill it with falses at the start of the game
var _map = get_level_map();
for (var i=0; i<array_length(_map); i++) {
	array_push(global.generators_destroyed_map, []);
	for (var j=0; j<array_length(_map[0]); j++) {
		array_push(global.generators_destroyed_map[i], false);
	}
}
var _map2 = global.act2_map;
for (var i=0; i<array_length(_map2); i++) {
	array_push(global.room_explored_map, []);
	for (var j=0; j<array_length(_map2[0]); j++) {
		array_push(global.room_explored_map[i], false);
	}
}

global.kleinbottles_collected = []

// stores checkpoint data
if (!checkpoint_read_file()) {
    global.checkpoint_id = -1
	global.checkpoint_x = room_width/2
	global.checkpoint_y = room_height/2
	global.checkpoint_room = rm_tut_top_left
	global.checkpoint_level_x = 0
	global.checkpoint_level_y = 0
	global.checkpoint_level_gravity = 270
}
checkpoint_restore_progress()



#endregion Variables

#region Enums

enum MovingPlatformType {
	Bounce,
	Stationary
}

enum Direction {
	Up,
	Down,
	Left,
	Right,
	None,
	Yolo
}

enum ConveyorVisualType {
	Center,
	End_Right,
	End_Left,
	Center_Covered,
	End_Right_Covered_Out,
	End_Right_Covered_Down,
	End_Left_Covered_Out,
	End_Left_Covered_Down
}

#endregion Enums

#region Functions

function update_camera_3d() {
	var depth_count_3d = floor(room_height / global.cam_size[1]); //1, 2, 3, ...
	var y_increase_due_depth = 32*camera_3d_depth_ratio;
	var p = round(global.camera_3d_progress*4)/4;
	
	//var view_vertical_off = global.cam_size[1] + 8*floor(depth_count_3d*y_increase_due_depth*p/8)
	window_set_size(global.cam_size[0], global.cam_size[1] + p*depth_count_3d*y_increase_due_depth);//+ 8*floor((depth_count_3d-1)*y_increase_due_depth*p/8)
		
	view_enabled = true;
	
	for (var i=depth_count_3d; i<=7; i++) { view_visible[i] = false; }
	for (var i=0; i<depth_count_3d; i++) {
		camera_set_view_pos(view_camera[i], 0, i*global.cam_size[1]);
		camera_set_view_size(view_camera[i], global.cam_size[0], global.cam_size[1]);
		view_visible[i] = true;
		view_xport[i] = 0;
		view_yport[i] = //p*i*y_increase_due_depth;//4 * 8 * floor (i * y_increase_due_depth * p / 8);
		
		view_wport[i] = global.cam_size[0];
		view_hport[i] = window_get_height()//global.cam_size[1]// + i*p*y_increase_due_depth;
	}
				
	with (obj_pushbox) { wraps = am_i_in_view_x(x); }
	with (obj_checkpoint) { wraps = am_i_in_view_x(x); }
	with (obj_generator) { wraps = am_i_in_view_x(x); }
		
	//set this as whichever one cubert is in (instant)
	//if (!instant_interpolate_collision) {
	//	camera_set_view_pos(view_camera[7], x_off, y_off);
	//	camera_set_view_size(view_camera[7], camera_size[0], camera_size[1]);
	//}
}

function update_camera(camera_size = [1024, 640], follow_allowed = false, follow_object = noone, follow_interpolate = 1, instant_interpolate_collision = false) {
	//camera_size[] is how much the camera can see of the room, regardless of room size
	//x_off and y_off are target positions for camera
	view_enabled = true;
	view_visible[0] = true;
	view_visible[7] = false;
	
	var x_off = 0;
	var y_off = 0;
	if (follow_allowed) {
		if (!instance_exists(follow_object)) { follow_object = instance_nearest(x, y, obj_cubert); }
		if (instance_exists(follow_object)) {
			var _x = follow_object.x;
			var _y = follow_object.y;
			if (follow_object.object_index == obj_pedestal) {
				_x = follow_object.camera_x_coord_left;
				_y = follow_object.camera_y_coord_top;
			}
			x_off = clamp(_x - camera_size[0]/2, 0, room_width - camera_size[0]);
			y_off = clamp(_y - camera_size[1]/2, 0, room_height - camera_size[1]);
			
			if (instant_interpolate_collision) {
				camera_set_view_pos(view_camera[7], x_off, y_off);
				camera_set_view_size(view_camera[7], camera_size[0], camera_size[1]);
				
				with (obj_pushbox) { wraps = am_i_in_view(x, y, x_off, y_off); }
				with (obj_checkpoint) { wraps = am_i_in_view(x, y, x_off, y_off); }
				with (obj_generator) { wraps = am_i_in_view(x, y, x_off, y_off); }
			}
			//testing checkpoint fixes
			if (follow_interpolate > 0) {
				x_off = lerp(camera_get_view_x(view_camera[0]), x_off, follow_interpolate);
				y_off = lerp(camera_get_view_y(view_camera[0]), y_off, follow_interpolate);
			}
		}
	}
	
	camera_set_view_pos(view_camera[0], x_off, y_off);
	camera_set_view_size(view_camera[0], camera_size[0], camera_size[1]);
	if (!instant_interpolate_collision) {
		camera_set_view_pos(view_camera[7], x_off, y_off);
		camera_set_view_size(view_camera[7], camera_size[0], camera_size[1]);
	}
	view_xport[0] = 0;
	view_yport[0] = 0;
	view_wport[0] = camera_size[0];
	view_hport[0] = camera_size[1];
	
	view_xport[7] = 0;
	view_yport[7] = 0;
	view_wport[7] = camera_size[0];
	view_hport[7] = camera_size[1];
	
	//commented so now we only use camera0
	//if (!follow_allowed) {
	//	var c=0;
	//	for (var i=-1; i<2; i++) {
	//		for (var j=-1; j<2; j++) {
	//			if ((i!=0 && j!=0) || (i==0 && j==0)) { continue; }
	//			c++;
	//			view_visible[c] = true;
	//			camera_set_view_pos(view_camera[c], x_off + i*camera_size[0], y_off + j*camera_size[1]);
	//			camera_set_view_size(view_camera[c], camera_size[0], camera_size[1]);
	//			view_wport[c] = camera_size[0];
	//			view_hport[c] = camera_size[1];
	//			view_xport[c] = 0;
	//			view_yport[c] = 0;
	//		}
	//	}
	//} else {
	//	for (var c=2; c<9; c++) { view_visible[c] = false; }
		
	//}
}



function send_collision_updates() {
	for (i = 0; i < array_length(COLLISION_UPDATE_LISTENERS); i++) {
		with (COLLISION_UPDATE_LISTENERS[i]) {
			update_collisions()
		}
	}
}

function get_active_collisions(include_cubert = false) {
	// Always active
	var collisions = [
		layer_tilemap_get_id("Tiles_1"),
		obj_block_fragile,
		obj_pushbox,
		obj_conveyor,
		obj_moving_platform
	];
	with obj_switch_block {
		if is_on { array_push(collisions, self) }
	}
	with obj_generator_number_switch {
		if is_on { array_push(collisions, self) }
	}
	if (include_cubert) {
		with obj_cubert { array_push(collisions, self) }
	}
	
	return collisions
}

#endregion Functions
