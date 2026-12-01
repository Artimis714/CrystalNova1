	object_const_def

UnionRiver_MapScripts:
	def_scene_scripts

	def_callbacks

; Map Scripts

UnionRiver_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  4, GOLDENROD_ARCHIVES_BF2, 2
	warp_event 63,  6, UNION_CAVE_B2F, 2
	warp_event 63,  7, UNION_CAVE_B2F, 3

	def_coord_events

	def_bg_events

	def_object_events
