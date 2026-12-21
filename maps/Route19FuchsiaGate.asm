	object_const_def
	const ROUTE19FUCHSIAGATE_OFFICER

Route19FuchsiaGate_MapScripts:
	def_scene_scripts

	def_callbacks

Route19FuchsiaGateOfficerScript:
	checkitem KANTO_PAPERS
	iftrue .NoFight
	setevent EVENT_MOSS_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_MOSS
	jumptextfaceplayer CallingforBackupText

.NoFight
	clearevent EVENT_MOSS_ALERT
	setevent EVENT_BEAT_CITY_POLICE_MOSS
	jumptextfaceplayer BeSafeinMossForestText

CallingforBackupText:
	text "..."
	line "..."

	para "MOSS is a small"
	line "community."

	para "You're not from"
	line "around here."
	cont "Show me your ID."

	para "..."
	line "..."

	para "FROM JOHTO!"

	para "I'm Calling for"
	line "backup!"
	done


BeSafeinMossForestText:
	text "..."
	line "..."

	para "MOSS FOREST is"
	line "rarely visited."

	para "Are you here be-"
	line "cause of the"
	cont "rumors?"

	para "..."
	line "..."

	para "Yes, I've heard"
	line "AGATHA might be"
	cont "in the forest."

	para "Never, seen her"
	line "myself."

	para "Be careful in"
	line "there kid!"
	done

Route19FuchsiaGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, MOSS_FOREST, 1
	warp_event  5,  0, MOSS_FOREST, 1
	warp_event  4,  7, MOSS_ISLE, 1
	warp_event  5,  7, MOSS_ISLE, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, Route19FuchsiaGateOfficerScript, -1
