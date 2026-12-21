	object_const_def

BreakwaterLighthouseObservationDeck_MapScripts:
	def_scene_scripts

	def_callbacks

; Map Scripts

BreakwaterLighthouseObservationDeck_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17,  3, PALLET_TOWN, 4
	warp_event 13, 13, ROUTE_21, 1

	def_coord_events

	def_bg_events

	def_object_events
