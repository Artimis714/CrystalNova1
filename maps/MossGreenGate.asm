	object_const_def
	const MOSSGREEN_OFFICER

MossGreenGate_MapScripts:
	def_scene_scripts

	def_callbacks

MossGreenOfficerScript:
	checkitem KANTO_PAPERS
	iftrue .NoAlert
	setevent EVENT_MOSS_ALERT
	setevent EVENT_CITRINE_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_MOSS
	clearevent EVENT_BEAT_CITY_POLICE_CITRINE
	jumptextfaceplayer MossGreenBackupText

.NoAlert
	clearevent EVENT_MOSS_ALERT
	clearevent EVENT_CITRINE_ALERT
	setevent EVENT_BEAT_CITY_POLICE_MOSS
	setevent EVENT_BEAT_CITY_POLICE_CITRINE
	jumptextfaceplayer TryNotToBotherTheLocals


MossGreenBackupText:
	text "..."
	line "..."

	para "Another tourist"
	line "visiting from"
	cont "CITRINE."

	para "Let's see some ID"

	para "..."
	line "..."

	para "JOHTO! STOP RIGHT"
	line "THERE!"
	done

TryNotToBotherTheLocals:
	text "..."
	line "..."

	para "Just try not to"
	line "disturb the locals"

	para "folk around here"
	line "are sick of tour-"
	cont "ists!"
	done

MossGreenGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, MOSS_ISLE, 4
	warp_event  5,  0, MOSS_ISLE, 5
	warp_event  4,  7, GREEN_SEA, 3
	warp_event  5,  7, GREEN_SEA, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, MossGreenOfficerScript, -1