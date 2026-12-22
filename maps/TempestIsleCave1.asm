	object_const_def
	const TEMPEST1_BRAM
	const TEMPEST1_FERN
	const TISLECAVE1_POKE_BALL1
	const TISLECAVE1_POKE_BALL2
	const TISLECAVE1_POKE_BALL3
	const TISLECAVE1_POKE_BALL4

TempestIsleCave1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, TempestFlypointCallback

TempestFlypointCallback:
	setflag ENGINE_FLYPOINT_TEMPEST
	endcallback

TIsleCave1Revive:
	itemball REVIVE

TIsleCave1HardStone:
	itemball ETHER

TIsleCave1MaxRepel:
	itemball MAX_REPEL

TIsleCave1Iron:
	itemball IRON

TrainerHikerBram:
	trainer HIKER, BRAM, EVENT_BEAT_HIKER_BRAM, HikerBramSeenText, HikerBramBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerBramAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerFern:
	trainer PICNICKER, FERN, EVENT_BEAT_PICNICKER_FERN, PicnickerFernSeenText, PicnickerFernBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerFernAfterBattleText
	waitbutton
	closetext
	end

PicnickerFernSeenText:
	text "Isn't this place"
	line "beautiful?"

	para "All that green,"
	line "even underground!"
	done

PicnickerFernBeatenText:
	text "Oh, how annoying!"
	done

PicnickerFernAfterBattleText:
	text "I came here to"
	line "see the jungle."

	para "The plants here"
	line "are so strange."

	para "Some even seem"
	line "to thrive near"
	cont "electric currents!"
	done

HikerBramSeenText:
	text "Rough island,"
	line "isn't it?"

	para "These caves seem"
	line "easy enough."
	done

HikerBramBeatenText:
	text "Not bad, kid!"
	done

HikerBramAfterBattleText:
	text "Rain never seems"
	line "to stop here."

	para "The trails get"
	line "pretty slippery."

	para "Still, I reckon"
	line "there's plenty"
	cont "to explore."
	done

TempestIsleCave1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  3, THUNDER_SEA, 1
	warp_event  3, 29, TEMPEST_ISLE, 1
	warp_event  7,  9, TEMPEST_ISLE, 2
	warp_event  2, 21, TEMPEST_ISLE_CAVE2, 3
	warp_event 11, 25, TEMPEST_ISLE_CAVE3, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 15, 28, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 6, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerHikerBram, -1
	object_event  7, 20, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerPicnickerFern, -1
	object_event 14, 13, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave1Revive, EVENT_ITEM_TISLECAVE1_1
	object_event  4, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave1HardStone, EVENT_ITEM_TISLECAVE1_2
	object_event  2, 20, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave1MaxRepel, EVENT_ITEM_TISLECAVE1_3
	object_event 11, 20, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave1Iron, EVENT_ITEM_TISLECAVE1_4
