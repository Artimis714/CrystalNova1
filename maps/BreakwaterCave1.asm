	object_const_def

BreakwaterCave1_MapScripts:
	def_scene_scripts
	scene_script BreakwaterCavePitScene, SCENE_BREAKWATERCAVE_PIT
	scene_script BreakwaterCaveNoopScene, SCENE_BREAKWATERCAVE_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, BreakwaterCavePitCallback

BreakwaterCavePitScene:
	end

BreakwaterCaveNoopScene:
	end

BreakwaterCavePitCallback: 
	checkevent EVENT_UNLOCKED_BREAKWATER_RUINS
	iffalse .Done
	changeblock 2, 3, $60
	endcallback
.Done
	changeblock 2, 3, $03
	endcallback

BreakwaterCavePitScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 20
	pause 10
	earthquake 30
	pause 10
	changeblock 2, 3, $60
	reloadmappart
	setevent EVENT_UNLOCKED_BREAKWATER_RUINS
	setscene SCENE_BREAKWATERCAVE_NOOP
	warpcheck
	end


BreakwaterCave1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 25, 25, SOUTHERN_SEA, 1
	warp_event  3, 25, BREAKWATER_ISLE, 1
	warp_event  2,  3, BREAKWATER_RUINS, 2

	def_coord_events
	coord_event 2, 3, SCENE_BREAKWATERCAVE_PIT, BreakwaterCavePitScript

	def_bg_events

	def_object_events
