	object_const_def

Route19_MapScripts:
	def_scene_scripts

	def_callbacks


CarefulSwimmingSign:
	jumptext CarefulSwimmingSignText


CarefulSwimmingSignText:
	text "SEAFOAM ISLAND"
	done


Route19_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  8, 15, SEAFOAM_CAVE_B1, 11


	def_coord_events

	def_bg_events
	bg_event 10, 18, BGEVENT_READ, CarefulSwimmingSign

	def_object_events
