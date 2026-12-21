	object_const_def
	const MOSSWHISPER_OFFICER

MossWhisperGate_MapScripts:
	def_scene_scripts

	def_callbacks

MossWhisperGateOfficerScript:
	checkitem KANTO_PAPERS
	iftrue .NoAlert
	setevent EVENT_MOSS_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_MOSS
	jumptextfaceplayer WhisperGateArrestText

.NoAlert
	clearevent EVENT_MOSS_ALERT
	setevent EVENT_BEAT_CITY_POLICE_MOSS
	jumptextfaceplayer RestrictedAreaText

WhisperGateArrestText:
	text "STOP RIGHT THERE"
	line "I need to see some"
	cont "ID."

	para "..."
	line "..."

	para "This area is off"
	line "limits. I'm calling"
	cont "for backup."
	done

RestrictedAreaText:
	text "STOP RIGHT THERE"
	line "I need to see some"
	cont "ID."

	para "..."
	line "..."

	para "This area is off"
	line "limits."

	para "..."
	line "..."

	para "Since your papers"
	line "were signed by"

	para "CHAMPION LANCE"
	line "I guess you have"
	cont "access."
	done

MossWhisperGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  4, MOSS_ISLE, 6
	warp_event  0,  5, MOSS_ISLE, 7
	warp_event  9,  4, WHISPER_SEA, 1
	warp_event  9,  5, WHISPER_SEA, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, MossWhisperGateOfficerScript, -1