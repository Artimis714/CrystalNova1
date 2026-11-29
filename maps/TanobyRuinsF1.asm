	object_const_def

TanobyRuinsF1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, TanobyFlypointCallback

TanobyFlypointCallback:
	setflag ENGINE_FLYPOINT_TANOBY
	endcallback

TanobyRuinsF1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  1, 38, WHISPER_SEA, 3
	warp_event  1,  2, TANOBY_RUINS_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
