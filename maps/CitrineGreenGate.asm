	object_const_def
	const CITRINEGREEN_OFFICER

CitrineGreenGate_MapScripts:
	def_scene_scripts

	def_callbacks

CitrineGreenGateOfficerScript:
	checkitem KANTO_PAPERS
	iftrue .NoAlert
	setevent EVENT_MOSS_ALERT
	setevent EVENT_CITRINE_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_MOSS
	clearevent EVENT_BEAT_CITY_POLICE_CITRINE
	jumptextfaceplayer CitrineGreenBackupText

.NoAlert
	clearevent EVENT_MOSS_ALERT
	clearevent EVENT_CITRINE_ALERT
	setevent EVENT_BEAT_CITY_POLICE_MOSS
	setevent EVENT_BEAT_CITY_POLICE_CITRINE
	jumptextfaceplayer WhyHeadingOutThere

CitrineGreenBackupText:
	text "..."
	line "..."

	para "Let's see some ID"
	line "kid."

	para "..."
	line "..."

	para "I lost my brother"
	line "in CINNABAR."

	para "I'm calling for"
	line "backup."
	done

WhyHeadingOutThere:
	text "..."
	line "..."

	para "What the hell do"
	line "you want to do out"
	cont "there?"
	done

CitrineGreenGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  4, CITRINE_CITY, 4
	warp_event  0,  5, CITRINE_CITY, 5
	warp_event  9,  4, GREEN_SEA, 1
	warp_event  9,  5, GREEN_SEA, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, CitrineGreenGateOfficerScript, -1