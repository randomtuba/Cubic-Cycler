if (!array_contains(global.tesseracts[1], false) && image_index != 1) {
	image_index = 1
	with (obj_music_handler) game_done = true
	audio_stop_all()
	audio_play_sound(sfx_buzzer_ding, 0, false, global.sfx_vol)
}