var room_ok = room != rm_mainmenu && room != rm_controls && room != rm_winscreen && room != rm_credits;
var _press = ((keyboard_check(vk_tab) || gamepad_button_check(0, gp_select)) && room_ok && !global.pause_menu.progress);
enabled = (enabled && (enable_k < 0.95 || _press)) || (_press && !enabled && enable_k < 0.35); //kind of withhold your command until it finishes moving
enable_k = lerp(enable_k, enabled, 0.2);

if (keyboard_check_pressed(vk_tab)) {
	audio_play_sound(sfx_map_open, 0, false, global.sfx_vol)
}

if (keyboard_check_released(vk_tab)) {
	audio_play_sound(sfx_map_close, 0, false, global.sfx_vol)
}

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _click = mouse_check_button_pressed(mb_left) || gamepad_button_check_pressed(0, gp_face1) || gamepad_button_value(0, gp_shoulderr) > 0.5 || gamepad_button_value(0, gp_shoulderrb) > 0.5;
if (gamepad_is_connected(0) && global.gamepad) {
	_mx = (global.cam_size[0])*(0.5+0.5*gamepad_axis_value(0, gp_axisrh))
	_my = (global.cam_size[1])*(0.5+0.5*gamepad_axis_value(0, gp_axisrv))
}

if (enable_k > 0) {
	//draw_set_alpha(0.7)
	//show_debug_message("DRAW EVENT: " + room_get_name(room));
	var _map = get_level_map();
	
	var gap = 100*global.cam_size[0]/global.cam_size[1];
	var ratio = global.cam_size[1]/global.cam_size[0];
	var w = 6;
	var _cx = global.cam_size[0]/2;
	var _cy = global.cam_size[1]/2;
	var _oi = array_length(_map[0])/2;
	var _oj = array_length(_map)/2;
	
	var _init_y = lerp(global.cam_size[1]+gap, _cy-_oj*gap*ratio, (enable_k<enabled)? enable_k : 2-enable_k);
	var _init_x = _cx-_oi*gap;
	var _y = _init_y ;
	for(var i = 0; i<array_length(_map[0]); i++){
		var _x = _init_x;
		for(var j = 0; j<array_length(_map); j++){
			
			var _level_beat = global.generators_destroyed_map[j][i];
			if(_map == global.act2_map){ _level_beat  = global.room_explored_map[j][i]; }
			
			var _is_current_level = (global.level_x == j && global.level_y == i);
			draw_set_color(_level_beat ? c_lime : c_red)
			if(_map != global.act2_map || _map == global.act2_map && get_level_map()[i][j] != -1) {
				draw_rectangle(_x,_y, _x + gap,_y +gap*ratio,false);
			}
			
			
			
			var _speci_room = get_level_map()[i][j];
			var _spr = get_room_thumb(_speci_room);
			if (_spr != -1) {
				if (!_level_beat && !_is_current_level) { _spr = rmsprquestion; }
				draw_sprite_stretched(_spr, 0, _x, _y, gap, gap*ratio);
				draw_rectangle_thick_outline(_x,_y, _x + gap, _y+gap*ratio, w/2);
			}
			
			if(_is_current_level){
				draw_set_color(c_blue);
				draw_rectangle_thick_outline(_x,_y, _x + gap, _y+gap*ratio, w);
			}
			
			var room_name = _map[i][j];
			var _tile_exists = (room_name != -1) && room_exists(room_name);
			var _is_hovering = _tile_exists && (_mx > _x && _mx < _x+gap && _my > _y && _my < _y+gap*ratio);
			if(_is_hovering){
				draw_set_color(c_black);
				draw_rectangle_thick_outline(_x,_y, _x + gap, _y +gap*ratio, w);
				var _is_clicked_with_permission = _click && (global.debug || (global.room_explored_map[j][i] && global.act == 2) || (global.generators_destroyed_map[j][i] && global.act < 2));
				if(_is_clicked_with_permission){
					global.level_y = i;
					global.level_x = j;
					global.buttons_pressed = []
					room_goto(room_name);
					var level_spawn = get_spawn_coords_by_room(room_name);
					
					with (obj_cubert) {
						pos.setPos(level_spawn[0], level_spawn[1], false);
						gravity_direction = 270
					}
				}
			}
			
			_x += gap;
		}
		_y += gap*ratio;
	}
	
	draw_set_color(c_dkgray);
	draw_rectangle_thick_outline(_init_x, _init_y, _init_x+2*((global.cam_size[0]/2)-_init_x), _y, w, true);
	draw_set_color(_click ? c_blue : c_black);
	draw_circle(_mx, _my, 6, false);
	draw_set_color(c_white);
	draw_circle(_mx, _my, 3, false);
	draw_set_color(c_white)
	draw_set_alpha(1)
	
	
}