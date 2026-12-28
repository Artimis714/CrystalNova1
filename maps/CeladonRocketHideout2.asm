	object_const_def

CeladonRocketHideout2_MapScripts:
	def_scene_scripts

	def_callbacks

; Map Scripts

CeladonRocketHideout2_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 14,  1, CELADON_ROCKET_HIDEOUT_3, 1
	warp_event 17,  6, CELADON_ROCKET_HIDEOUT_3, 2
	warp_event 13,  8, CELADON_ROCKET_HIDEOUT_3, 3
	warp_event  7, 16, CELADON_ROCKET_HIDEOUT_3, 4
	warp_event  3, 16, CELADON_ROCKET_HIDEOUT_3, 5
	warp_event 11,  2, CELADON_ROCKET_HIDEOUT_1, 1
	warp_event 17, 16, CELADON_ROCKET_HIDEOUT_1, 2
	warp_event  7, 12, CELADON_ROCKET_HIDEOUT_1, 3

	def_coord_events

	def_bg_events

	def_object_events
