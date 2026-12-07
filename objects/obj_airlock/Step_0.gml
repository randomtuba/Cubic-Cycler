if (place_meeting(x, y, obj_cubert) && !array_contains(global.tesseracts[1], false) && image_index < 15) {
	with (obj_cubert) { immobile = true }
	if (!audio_is_playing(sfx_airlock_open)) {
		audio_play_sound(sfx_airlock_open, 0, false, global.sfx_vol)
	}
	image_index++
} else if (image_index == 15) {
	audio_stop_all()
	instance_destroy(obj_cubert)
	instance_destroy(obj_world_map)
	room_goto(rm_winscreen)
}