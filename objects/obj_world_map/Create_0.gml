depth -= 999
enabled = false;
enable_k = 0;

function get_spawn_coords_by_room(_room = room) {
	switch(_room) {
		//tutorial
		case rm_tut_bottom_left:        return [160, 448];
		//act1
		case rm_start:					return [160, 480];
		case rm_spring_intro:			return [128, 480];
		case rm_pushbox_intro:			return [928, 480];
		case rm_spring_boost:			return [736, 352];
		case rm_spikes:					return [256, 416];
		case rm_pushbox_fall:			return [512, 64];
		case rm_spring_box:				return [128, 480];
		case rm_climb:					return [640, 384];
		case rm_spring_hard:			return [128, 480];
		case rm_fall:					return [480, 64];
		case rm_fragile_blocks:			return [448, 0];
		case rm_doubledown:				return [448, 32];
		case rm_many_buttons:			return [864, 320];
		case rm_awkward:				return [576, 0];
		case rm_pushbox_and_fragile:	return [960, 288];
		case rm_tesseract_1:            return [960, 288];
		//act2
		case rm2_air_tricks:            return [1728, 1184];
		case rm2_camera_intro:          return [480, 480];
		case rm2_conveyor_final:        return [192, 1216];
		case rm2_go_zoom:               return [1760, 960];
		case rm2_gravity_intro:         return [1440, 1216];
		case rm2_gravity2:              return [768, 1056];
		case rm2_mp_1:                  return [160, 160];
		case rm2_mp_2:                  return [96, 1088];
		case rm2_mp_3:                  return [128, 1216];
		case rm2_puzzle_and_secret:     return [1440, 1056];
		case rm2_wall_launch:           return [2016, 512];
		//
		default:						return [160, 480];
	}
}

function get_room_thumb(_room = room) {
	switch(_room) {
		
		//rm0th Tutorial
		
		case rm_tut_top_left:			return rm0th_top_left;
		case rm_tut_top_right:			return rm0th_top_right;
		case rm_tut_bottom_left:		return rm0th_buttom_left;
		case rm_tut_bottom_right:		return rm0th_buttom_right;
		
		//rmth Act 1
		
		case rm_awkward:				return rmth_awkward;
		case rm_climb:					return rmth_climb;
		case rm_doubledown:				return rmth_doubledown;
		case rm_fall:					return rmth_fall;
		case rm_fragile_blocks:			return rmth_fragile_blocks;
		case rm_many_buttons:			return rmth_many_buttons;
		case rm_pushbox_and_fragile:	return rmth_pushbox_and_fragile;
		case rm_pushbox_fall:			return rmth_pushbox_fall;
		case rm_pushbox_intro:			return rmth_pushbox_intro;
		case rm_spikes:					return rmth_spikes;
		case rm_spring_boost:			return rmth_springboost;
		case rm_spring_box:				return rmth_spring_box;
		case rm_spring_hard:			return rmth_spring_hard;
		case rm_spring_intro:			return rmth_spring_intro;
		case rm_start:					return rmth_start;
		case rm_tesseract_1:			return rmth_tesseract_one;
		
		
		//rm2th Act 2
		
		case rm2_air_tricks:			return rm2th_air_tricks;
		case rm2_airlock:				return rm2th_airlock;
		case rm2_camera_intro:			return rm2th_camera_intro;
		case rm2_conveyor_final:		return rm2th_conveyor_final;
		case rm2_go_zoom:				return rm2th_go_zoom;
		case rm2_gravity_intro:			return rm2th_gravity_intro;
		case rm2_gravity2:				return rm2th_gravity_two;
		case rm2_mp_1:					return rm2th_mp_one;
		case rm2_mp_2:					return rm2th_mp_two;
		case rm2_mp_3:					return rm2th_mp_three;
		case rm2_puzzle_and_secret:		return rm2th_puzzle_and_secret;
		case rm2_wall_launch:			return rm2th_wall_launch;
		
		
		//old sprs
		////tutorial
		//case rm_tut_top_left:			return rmspr_tut_top_left_1;
		//case rm_tut_top_right:			return rmspr_tut_top_right_1;
		//case rm_tut_bottom_left:		return rmspr_tut_bottom_left_1;
		//case rm_tut_bottom_right:		return rmspr_tut_bottom_right_1;
		////act1
		//case rm_awkward:				return rmspr_awkward_1;
		//case rm_climb:					return rmspr_climb_1;
		//case rm_doubledown:				return rmspr_doubledown_1;
		//case rm_fall:					return rmspr_fall_1;
		//case rm_fragile_blocks:			return rmspr_fragile_blocks_1;
		//case rm_many_buttons:			return rmspr_many_buttons_1;
		//case rm_pushbox_and_fragile:	return rmspr_pushbox_and_fragile_1;
		//case rm_pushbox_fall:			return rmspr_pushbox_fall_1;
		//case rm_pushbox_intro:			return rmspr_pushbox_intro_1;
		//case rm_spikes:					return rmspr_spikes_1;
		//case rm_spring_boost:			return rmspr_spring_boost_1;
		//case rm_spring_box:				return rmspr_spring_box_1;
		//case rm_spring_hard:			return rmspr_spring_hard_unfairly_even_1;
		//case rm_spring_intro:			return rmspr_spring_intro_1;
		//case rm_start:					return rmspr_start_1;
		//case rm_tesseract_1:			return rmspr_tesseract_1_1;
		//
		default:						return -1;
	}
}


function draw_rectangle_thick_outline(x1, y1, x2, y2, thickness, outer = false) {
	if (outer) { x1 -= thickness; y1 -= thickness; x2 += thickness; y2 += thickness; }
	draw_rectangle(x1, y1, x1+thickness, y2, false);
	draw_rectangle(x1, y1, x2, y1+thickness, false);
	draw_rectangle(x2-thickness, y1, x2, y2, false);
	draw_rectangle(x1, y2-thickness, x2, y2, false);
}