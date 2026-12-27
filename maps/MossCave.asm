	object_const_def
	const MOSSCAVE_IVOR
	const MOSSCAVE_LANDOR

MossCave_MapScripts:
	def_scene_scripts
	scene_script MossCavePitScene, SCENE_MOSSCAVE_PIT
	scene_script MossCaveNoopScene, SCENE_MOSSCAVE_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, MossCavePitCallback

MossCavePitScene:
	end

MossCaveNoopScene:
	end

MossCavePitCallback:
	checkevent EVENT_MOSS_CAVE_PIT
	iffalse .Done
	changeblock 26, 3, $60
.Done:
	endcallback

MossCavePitScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 20
	pause 10
	earthquake 30
	pause 10
	changeblock 26, 3, $60
	reloadmappart
	setevent EVENT_MOSS_CAVE_PIT
	setscene SCENE_MOSSCAVE_NOOP
	warpcheck
	end

TrainerArchaeologistIvor:
	trainer ARCHAEOLOGIST, IVOR, EVENT_BEAT_ARCHAEOLOGIST_IVOR, ArchaeologistIvorSeenText, ArchaeologistIvorBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ArchaeologistIvorAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerLandon:
	trainer HIKER, LANDON, EVENT_BEAT_HIKER_LANDON, HikerLandonSeenText, HikerLandonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerLandonAfterBattleText
	waitbutton
	closetext
	end

MossCaveHiddenBrickPiece1:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1

MossCaveHiddenBrickPiece2:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2

MossCaveHiddenBrickPiece3:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3

MossCaveHiddenBrickPiece4:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4

MossCaveHiddenBrickPiece5:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5

MossCaveHiddenBrickPiece6:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6

MossCaveHiddenBrickPiece7:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7

MossCaveHiddenBrickPiece8:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8

ArchaeologistIvorSeenText:
	text "This cave may"
	line "hide ancient"
	cont "ruins. I'm here"
	cont "to find out."
	done

ArchaeologistIvorBeatenText:
	text "A setback for"
	line "my survey."
	done

ArchaeologistIvorAfterBattleText:
	text "I worked at the"
	line "Tanoby Ruins."

	para "I found something"
	line "there that changed"
	cont "how I see the past."

	para "I won't say what."
	line "Some things are"
	cont "best left buried."

	para "The Mayor of"
	line "Citrine City funds"
	cont "my survey here."

	para "He wants to know"
	line "if Moss Cave hides"
	cont "traces of ruins."
	done

HikerLandonSeenText:
	text "You're not Agatha!"
	line "I've searched this"
	cont "cave for her."
	cont "Where is she?"
	done

HikerLandonBeatenText:
	text "Still no Agatha!"
	line "What a waste!"
	done

HikerLandonAfterBattleText:
	text "I heard Agatha,"
	line "the former Elite"
	cont "Four member, was"
	cont "somewhere on"
	cont "Moss Isle."

	para "I've searched this"
	line "whole cave, but"
	cont "she's nowhere"
	cont "to be found."

	para "What's she doing,"
	line "making me chase"
	cont "her all over"
	cont "this island?"
	done

MossCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23, 27, MOSS_ISLE, 3
	warp_event 26,  3, MOSS_CAVE_RUINS, 1
	warp_event 14, 15, MOSS_CAVE_RUINS, 2
	warp_event 15, 15, MOSS_CAVE_RUINS, 3

	def_coord_events
	coord_event 26, 3, SCENE_MOSSCAVE_PIT, MossCavePitScript

	def_bg_events
	bg_event  7, 22, BGEVENT_ITEM, MossCaveHiddenBrickPiece1
	bg_event  2, 20, BGEVENT_ITEM, MossCaveHiddenBrickPiece2
	bg_event 15, 24, BGEVENT_ITEM, MossCaveHiddenBrickPiece3
	bg_event  2,  2, BGEVENT_ITEM, MossCaveHiddenBrickPiece4
	bg_event 16,  2, BGEVENT_ITEM, MossCaveHiddenBrickPiece5
	bg_event 27, 21, BGEVENT_ITEM, MossCaveHiddenBrickPiece6
	bg_event 21, 23, BGEVENT_ITEM, MossCaveHiddenBrickPiece7
	bg_event  4, 27, BGEVENT_ITEM, MossCaveHiddenBrickPiece8

	def_object_events
	object_event 16,  4, SPRITE_VET_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerArchaeologistIvor, EVENT_NUGGET_BRIDGE_AWAY
	object_event  9, 27, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerHikerLandon, -1
