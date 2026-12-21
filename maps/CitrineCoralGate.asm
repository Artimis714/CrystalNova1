	object_const_def
	const CITRINECORAL_OFFICER

CitrineCoralGate_MapScripts:
	def_scene_scripts

	def_callbacks

CitrineCoralGateOfficerScript:
	checkitem KANTO_PAPERS
	iftrue .NoAlert
	setevent EVENT_CINNABAR_ALERT
	setevent EVENT_CITRINE_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_CINNABAR
	clearevent EVENT_BEAT_CITY_POLICE_CITRINE
	jumptextfaceplayer CitrineCoralBackupText

.NoAlert
	clearevent EVENT_CINNABAR_ALERT
	clearevent EVENT_CITRINE_ALERT
	setevent EVENT_BEAT_CITY_POLICE_MOSS
	setevent EVENT_BEAT_CITY_POLICE_CINNABAR
	jumptextfaceplayer WelcometoCitrineText

CitrineCoralBackupText:
	text "..."
	line "..."

	para "I need to see"
	line "some ID."

	para "..."
	line "..."

	para "Sorry, kid."
	line "I have to call"
	cont "this one in."
	done

WelcometoCitrineText:
	text "..."
	line "..."

	para "Really, that's"
	line "quite the journey."

	para "Well, enjoy your"
	line "time in CITRINE."

	para "try not to get"
	line "into trouble."
	done

CitrineCoralGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  4, CORAL_SEA, 1
	warp_event  0,  5, CORAL_SEA, 2
	warp_event  9,  4, CITRINE_CITY, 2
	warp_event  9,  5, CITRINE_CITY, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, CitrineCoralGateOfficerScript, -1