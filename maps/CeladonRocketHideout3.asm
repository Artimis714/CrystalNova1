	object_const_def

CeladonRocketHideout3_MapScripts:
	def_scene_scripts

	def_callbacks

; Map Scripts

CeladonRocketHideout3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17,  2, CELADON_ROCKET_HIDEOUT_2, 1
	warp_event 21,  6, CELADON_ROCKET_HIDEOUT_2, 2
	warp_event 15,  8, CELADON_ROCKET_HIDEOUT_2, 3
	warp_event  5, 19, CELADON_ROCKET_HIDEOUT_2, 4
	warp_event  1, 21, CELADON_ROCKET_HIDEOUT_2, 5

	def_coord_events

	def_bg_events

	def_object_events
