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

BreakwaterCaveHiddenBrickPiece1:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1

BreakwaterCaveHiddenBrickPiece2:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2

BreakwaterCaveHiddenBrickPiece3:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3

BreakwaterCaveHiddenBrickPiece4:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4

BreakwaterCaveHiddenBrickPiece5:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5

BreakwaterCaveHiddenBrickPiece6:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6

BreakwaterCaveHiddenBrickPiece7:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7

BreakwaterCaveHiddenBrickPiece8:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8

TrainerArchaeologistCyrus:
	trainer ARCHAEOLOGIST, CYRUS, EVENT_BEAT_ARCHAEOLOGIST_CYRUS, ArchaeologistCyrusSeenText, ArchaeologistCyrusBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ArchaeologistCyrusAfterBattleText
	waitbutton
	closetext
	end

ArchaeologistCyrusSeenText:
	text "Careful where"
	line "you step!"

	para "I'm surveying"
	line "this cave for"
	cont "the government."

	para "If you're curious,"
	line "we can have"
	cont "a quick battle."
	done

ArchaeologistCyrusBeatenText:
	text "Fascinating!"

	para "A fine display"
	line "of skill."
	done

ArchaeologistCyrusAfterBattleText:
	text "I'm here on"
	line "CITRINE's behalf."

	para "We seek traces"
	line "of the TANOBY"
	cont "culture."

	para "These caves may"
	line "hold lost history."
	done

TrainerHikerFelipe:
	trainer HIKER, FELIPE, EVENT_BEAT_HIKER_FELIPE, HikerFelipeSeenText, HikerFelipeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerFelipeAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautyHazel:
	trainer BEAUTY, HAZEL, EVENT_BEAT_BEAUTY_HAZEL, BeautyHazelSeenText, BeautyHazelBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyHazelAfterBattleText
	waitbutton
	closetext
	end

BeautyHazelSeenText:
	text "Oh, hello!"

	para "Going to"
	line "BREAKWATER too?"

	para "I'm here to"
	line "challenge BLAINE!"
	done

BeautyHazelBeatenText:
	text "Oh dear!"

	para "I need more"
	line "practice!"
	done

BeautyHazelAfterBattleText:
	text "I've heard lots"
	line "about BLAINE."

	para "His MAGMAR saved"
	line "hundreds during"
	cont "eruption!"

	para "I want to make"
	line "a good impression."
	done

HikerFelipeSeenText:
	text "Hey there!"

	para "I'm headed to"
	line "BREAKWATER ISLE."

	para "Heard BLAINE's"
	line "Gym is a real"
	cont "scorcher!"
	done

HikerFelipeBeatenText:
	text "Hot stuff!"

	para "Your #MON"
	line "are strong!"
	done

HikerFelipeAfterBattleText:
	text "I'm hoping to"
	line "challenge BLAINE."

	para "He's no ordinary"
	line "Gym Leader."

	para "I'd better train"
	line "before I arrive!"
	done

BreakwaterCave1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 25, 25, SOUTHERN_SEA, 1
	warp_event  3, 25, BREAKWATER_ISLE, 1
	warp_event  2,  3, BREAKWATER_RUINS, 2

	def_coord_events
	coord_event 2, 3, SCENE_BREAKWATERCAVE_PIT, BreakwaterCavePitScript

	def_bg_events
	bg_event 21, 21, BGEVENT_ITEM, BreakwaterCaveHiddenBrickPiece1
	bg_event 24, 18, BGEVENT_ITEM, BreakwaterCaveHiddenBrickPiece2
	bg_event  3, 18, BGEVENT_ITEM, BreakwaterCaveHiddenBrickPiece3
	bg_event  2,  4, BGEVENT_ITEM, BreakwaterCaveHiddenBrickPiece4
	bg_event 21, 18, BGEVENT_ITEM, BreakwaterCaveHiddenBrickPiece5
	bg_event 15, 21, BGEVENT_ITEM, BreakwaterCaveHiddenBrickPiece6
	bg_event  5, 21, BGEVENT_ITEM, BreakwaterCaveHiddenBrickPiece7
	bg_event 11, 22, BGEVENT_ITEM, BreakwaterCaveHiddenBrickPiece8

	def_object_events
	object_event 21,  4, SPRITE_VET_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerArchaeologistCyrus, EVENT_NUGGET_BRIDGE_AWAY
	object_event 17, 24, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 4, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerHikerFelipe, -1
	object_event  6, 23, SPRITE_BEAUTY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 4, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 3, TrainerBeautyHazel, -1
