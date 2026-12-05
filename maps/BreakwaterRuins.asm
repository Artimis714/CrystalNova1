	object_const_def

BreakwaterRuins_MapScripts:
	def_scene_scripts

	def_callbacks

; Map Scripts

BreakwaterRuins_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2, 11, BREAKWATER_LIGHTHOUSEB1, 2
	warp_event 40,  3, BREAKWATER_CAVE_1, 3

	def_coord_events

	def_bg_events

	def_object_events
