	object_const_def
	const THUNDER_SEA_POKE_BALL1

ThunderSea_MapScripts:
	def_scene_scripts

	def_callbacks

ThunderSeaThunderPunch:
	itemball TM_THUNDERPUNCH

TempestIsleSign:
	jumptext TempestIsleSignText

TempestIsleSignText:
	text "Tempest Isle"
	done


ThunderSea_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 12, 45, TEMPEST_ISLE_CAVE1, 1

	def_coord_events

	def_bg_events
	bg_event  8, 44, BGEVENT_READ, TempestIsleSign

	def_object_events
	object_event  9, 47, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_ITEMBALL, 0, ThunderSeaThunderPunch, EVENT_ITEM_THUNDER_SEA
