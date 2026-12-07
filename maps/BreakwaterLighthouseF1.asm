	object_const_def
	const BWLH1_TEST


BreakwaterLighthouseF1_MapScripts:
	def_scene_scripts

	def_callbacks

TestRocket:
	trainer JESSIEJAMES, JESSIEJAMES1, EVENT_BEAT_ARCHAEOLOGIST_CYRUS, TestSeen, TestBeaten, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TestAfter
	waitbutton
	closetext
	end

TestSeen: 
	text "Prepare for trouble!"
	done

TestBeaten: 
	text "Blasting off again!"
	done

TestAfter: 
	text "Devastation!"
	done

BreakwaterLighthouseF1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  8, 17, BREAKWATER_ISLE, 5
	warp_event  9, 17, BREAKWATER_ISLE, 5
	warp_event 17, 11, BREAKWATER_LIGHTHOUSEF2, 1
	warp_event  5,  5, BREAKWATER_LIGHTHOUSEF2, 2
	warp_event 11,  9, BREAKWATER_LIGHTHOUSEF2, 3
	warp_event  9, 11, BREAKWATER_LIGHTHOUSEB1, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 15, SPRITE_JESSIE, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 4, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TestRocket, -1
