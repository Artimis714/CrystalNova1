	object_const_def

CeladonRocketHideout1_MapScripts:
	def_scene_scripts

	def_callbacks

; Map Scripts

CeladonRocketHideout1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17,  2, CELADON_ROCKET_HIDEOUT_2, 6
	warp_event 25, 26, CELADON_ROCKET_HIDEOUT_2, 7
	warp_event 17, 20, CELADON_ROCKET_HIDEOUT_2, 8
	warp_event 13,  0, CELADON_GAME_CORNER, 3

	def_coord_events

	def_bg_events

	def_object_events
