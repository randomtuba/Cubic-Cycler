// exit to previous room
if (global.act == 0) {
	room_goto(rm_mainmenu)
} else {
	checkpoint_read_file()
}