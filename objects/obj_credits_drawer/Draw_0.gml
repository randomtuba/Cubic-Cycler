var _timer = credits_timer / sec
if (all_at_once_mode) {
	
	var h = 3; var g = 17; var p = 20;
	draw_set_font(BigFont)
	draw_set_halign(fa_center)
	draw_text(3*room_width/8, h, "Project Lead");
	draw_set_font(MainFont)
	draw_text(5*room_width/8, h+0.5*g, "randomtuba"); h += 2.5*g;
	draw_set_font(BigFont)
	draw_text(room_width / 2, h, "Programmers"); h += g;
	draw_set_font(MainFont)
	draw_set_halign(fa_left)
	draw_text(p, h, "randomtuba"); h += g;
	draw_text(p, h, "Nebby"); h += g;
	draw_text(p, h, "Aroaxer"); h += g;
	draw_text(p, h, "zachmuffin123"); h += g;
	draw_text(p, h, "tldoggie"); h += g;
	draw_text(p, h, "yiran"); h += g;
	draw_text(p, h, "ThePokemonkey123"); h += g;
	h -= 7*g;
	draw_set_halign(fa_right)
	draw_text(room_width - p, h, "General"); h += g;
	draw_text(room_width - p, h, "Physics, Controls, Viewports, Menus"); h += g;
	draw_text(room_width - p, h, "Mechanics, Custom Collision"); h += g;
	draw_text(room_width - p, h, "World Map"); h += g;
	draw_text(room_width - p, h, "General"); h += g;
	draw_text(room_width - p, h, "Save Files"); h += g;
	draw_text(room_width - p, h, "Tesseract Animation") h += g;;
	draw_set_font(BigFont)
	draw_set_halign(fa_center)
	draw_text(room_width / 2, h, "Artists"); h += g;
	draw_set_font(MainFont)
	draw_set_halign(fa_left)
	draw_text(p, h, "Aroaxer"); h += g;
	draw_text(p, h, "randomtuba"); h += g;
	draw_text(p, h, "Nebby"); h += g;
	draw_text(p, h, "mwzngd"); h += g;
	h -= 4*g;
	draw_set_halign(fa_right)
	draw_text(room_width - p, h, "Lead Artist"); h += g;
	draw_text(room_width - p, h, "Old Sprites, Klein Bottle, Airlock"); h += g;
	draw_text(room_width - p, h, "Various"); h += g;
	draw_text(room_width - p, h, "Old Conveyor"); h += g;
	draw_set_font(BigFont)
	draw_set_halign(fa_center)
	draw_text(room_width / 2, h, "Sound Designers"); h += g;
	draw_set_font(MainFont)
	draw_set_halign(fa_left)
	draw_text(p, h, "spinningtrain"); h += g;
	draw_text(p, h, "zachmuffin123"); h += g;
	draw_text(p, h, "Enixma"); h += g;
	draw_text(p, h, "yiran"); h += g;
	draw_text(p, h, "randomtuba"); h += g;
	draw_text(p, h, "freesound.org"); h += g;
	h -= 6*g;
	draw_set_halign(fa_right)
	draw_text(room_width - p, h, "Music"); h += g;
	draw_text(room_width - p, h, "Music, SFX"); h += g;
	draw_text(room_width - p, h, "Music"); h += g;
	draw_text(room_width - p, h, "Pedestal Click SFX"); h += g;
	draw_text(room_width - p, h, "Lose SFX"); h += g;
	draw_set_font(BigFont)
	draw_set_halign(fa_center)
	draw_text(room_width / 2, h, "Level Designers"); h += g;
	draw_set_font(MainFont)
	draw_set_halign(fa_left)
	draw_text(p, h, "randomtuba"); h += g;
	draw_text(p, h, "tldoggie"); h += g;
	draw_text(p, h, "zachmuffin123"); h += g;
	draw_text(p, h, "yiran"); h += g;
	h -= 4*g;
	draw_set_halign(fa_right)
	draw_text(room_width - p, h, "12 rooms"); h += g;
	draw_text(room_width - p, h, "9.5 rooms"); h += g;
	draw_text(room_width - p, h, "8 rooms"); h += g;
	draw_text(room_width - p, h, "2.5 rooms"); h += g;
	draw_set_font(BigFont)
	draw_set_halign(fa_center)
	draw_text(room_width / 2, h, "Special Thanks"); h += g;
	draw_set_font(MainFont)
	draw_set_halign(fa_left)
	draw_text(p, h, "Rayan"); h += g;
	draw_text(p, h, "Matthew"); h += g;
	draw_text(p, h, "Splattercup"); h += g;
	draw_text(p, h, "MinusTheOlas"); h += g;
	draw_text(p, h, "RedBoi"); h += g;
	draw_text(p, h, "Schleiden"); h += g;
	draw_text(p, h, "Various Playtesters"); h += g;
	h -= 7*g;
	draw_set_halign(fa_right)
	draw_text(room_width - p, h, "Project Lead Manager"); h += g;
	draw_text(room_width - p, h, "Wings of the Tempest Lead"); h += g;
	draw_text(room_width - p, h, "Web of Lies Co-Lead"); h += g;
	draw_text(room_width - p, h, "Original Cubic Cycler"); h += g;
	draw_text(room_width - p, h, "Original Cubic Cycler"); h += g;
	draw_text(room_width - p, h, "Original Cubic Cycler"); h += g;
	draw_text(room_width - p, h, "Feedback and Suggestions"); h += g;
	draw_set_font(BigFont)
	draw_set_halign(fa_center)
	draw_set_valign(fa_center)
	h += g;
	draw_text(room_width / 2, h, "Thanks for playing!");
	
} else {
	if (_timer >= 8 && _timer < 13) {
		draw_set_font(BigFont)
		draw_set_halign(fa_center)
		draw_text(room_width / 2, 200, "Project Lead")
		draw_set_font(MainFont)
		draw_text(room_width / 2, 300, "randomtuba")
	}
	if (_timer >= 13 && _timer < 19) {
		draw_set_font(BigFont)
		draw_set_halign(fa_center)
		draw_text(room_width / 2, 100, "Programmers")
		draw_set_font(MainFont)
		draw_set_halign(fa_left)
		draw_text(10, 150, "randomtuba")
		draw_text(10, 180, "Nebby")
		draw_text(10, 210, "Aroaxer")
		draw_text(10, 240, "zachmuffin123")
		draw_text(10, 270, "tldoggie")
		draw_text(10, 300, "yiran")
		draw_text(10, 330, "ThePokemonkey123")
		draw_set_halign(fa_right)
		draw_text(room_width - 10, 150, "General")
		draw_text(room_width - 10, 180, "Physics, Controls, Viewports, Menus")
		draw_text(room_width - 10, 210, "Mechanics, Custom Collision")
		draw_text(room_width - 10, 240, "World Map")
		draw_text(room_width - 10, 270, "General")
		draw_text(room_width - 10, 300, "Save Files")
		draw_text(room_width - 10, 330, "Tesseract Animation")
	}
	if (_timer >= 19 && _timer < 25) {
		draw_set_font(BigFont)
		draw_set_halign(fa_center)
		draw_text(room_width / 2, 100, "Artists")
		draw_set_font(MainFont)
		draw_set_halign(fa_left)
		draw_text(10, 150, "Aroaxer")
		draw_text(10, 180, "randomtuba")
		draw_text(10, 210, "Nebby")
		draw_text(10, 240, "mwzngd")
		draw_set_halign(fa_right)
		draw_text(room_width - 10, 150, "Lead Artist")
		draw_text(room_width - 10, 180, "Old Sprites, Klein Bottle, Airlock")
		draw_text(room_width - 10, 210, "Various")
		draw_text(room_width - 10, 240, "Old Conveyor")
	}
	if (_timer >= 25 && _timer < 31) {
		draw_set_font(BigFont)
		draw_set_halign(fa_center)
		draw_text(room_width / 2, 100, "Sound Designers")
		draw_set_font(MainFont)
		draw_set_halign(fa_left)
		draw_text(10, 150, "spinningtrain")
		draw_text(10, 180, "zachmuffin123")
		draw_text(10, 210, "Enixma")
		draw_text(10, 240, "yiran")
		draw_text(10, 270, "randomtuba")
		draw_text(10, 300, "freesound.org")
		draw_set_halign(fa_right)
		draw_text(room_width - 10, 150, "Music")
		draw_text(room_width - 10, 180, "Music, SFX")
		draw_text(room_width - 10, 210, "Music")
		draw_text(room_width - 10, 240, "Pedestal Click SFX")
		draw_text(room_width - 10, 270, "Lose SFX")
	}
	if (_timer >= 31 && _timer < 37) {
		draw_set_font(BigFont)
		draw_set_halign(fa_center)
		draw_text(room_width / 2, 100, "Level Designers")
		draw_set_font(MainFont)
		draw_set_halign(fa_left)
		draw_text(10, 150, "randomtuba")
		draw_text(10, 180, "tldoggie")
		draw_text(10, 210, "zachmuffin123")
		draw_text(10, 240, "yiran")
		draw_set_halign(fa_right)
		draw_text(room_width - 10, 150, "12 rooms")
		draw_text(room_width - 10, 180, "9.5 rooms")
		draw_text(room_width - 10, 210, "8 rooms")
		draw_text(room_width - 10, 240, "2.5 rooms")
	}
	if (_timer >= 37 && _timer < 43) {
		draw_set_font(BigFont)
		draw_set_halign(fa_center)
		draw_text(room_width / 2, 100, "Special Thanks")
		draw_set_font(MainFont)
		draw_set_halign(fa_left)
		draw_text(10, 150, "Rayan")
		draw_text(10, 180, "Matthew")
		draw_text(10, 210, "Splattercup")
		draw_text(10, 240, "MinusTheOlas")
		draw_text(10, 270, "RedBoi")
		draw_text(10, 300, "Schleiden")
		draw_text(10, 330, "Various Playtesters")
		draw_set_halign(fa_right)
		draw_text(room_width - 10, 150, "Project Lead Manager")
		draw_text(room_width - 10, 180, "Wings of the Tempest Lead")
		draw_text(room_width - 10, 210, "Web of Lies Co-Lead")
		draw_text(room_width - 10, 240, "Original Cubic Cycler")
		draw_text(room_width - 10, 270, "Original Cubic Cycler")
		draw_text(room_width - 10, 300, "Original Cubic Cycler")
		draw_text(room_width - 10, 330, "Feedback and Suggestions")
	}
	if (_timer >= 43 && _timer < 49) {
		draw_set_font(BigFont)
		draw_set_halign(fa_center)
		draw_set_valign(fa_center)
		draw_text(room_width / 2, room_height / 2, "Thank you so much for playing!")
	}
}