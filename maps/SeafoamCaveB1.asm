	object_const_def
	const SEAFOAM1_BOULDER1
	const SEAFOAM1_BOULDER2
	const SEAFOAM1_BOARDER_ALVIN
	const SEAFOAM1_BOARDER_MARCUS
	const SEAFOAM1_SKIER_AMELIA
	const SEAFOAM1_SKIER_FELICIA
	const SEAFOAM1_POKE_BALL1
	const SEAFOAM1_POKE_BALL2
	const SEAFOAM1_POKE_BALL3

SeafoamCaveB1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_CMDQUEUE, SeafoamB1SetUpStoneTableCallback

SeafoamB1SetUpStoneTableCallback:
	writecmdqueue .CommandQueue
	endcallback

.CommandQueue:
	cmdqueue CMDQUEUE_STONETABLE, .StoneTable

.StoneTable:
	stonetable 6, SEAFOAM1_BOULDER1, .Boulder1
	stonetable 5, SEAFOAM1_BOULDER2, .Boulder2
	db -1 ; end

.Boulder1:
	disappear SEAFOAM1_BOULDER1
	clearevent EVENT_SEAFOAM2_BOULDER1
	sjump .FinishBoulder

.Boulder2:
	disappear SEAFOAM1_BOULDER2
	clearevent EVENT_SEAFOAM2_BOULDER2
	sjump .FinishBoulder

.FinishBoulder:
	pause 30
	scall .BoulderFallsThrough
	opentext
	writetext SeafoamBoulderFellThroughText
	waitbutton
	closetext
	end

.BoulderFallsThrough:
	playsound SFX_STRENGTH
	earthquake 80
	end

SeafoamB1FBoulder:
	jumpstd StrengthBoulderScript


Seafoam1IceBeam:
	itemball TM_HAIL

Seafoam1NeverMeltIce:
	itemball NEVERMELTICE

Seafoam1HyperPotion:
	itemball HYPER_POTION

TrainerBoarderAlvin:
	trainer BOARDER, ALVIN, EVENT_BEAT_BOARDER_ALVIN, BoarderAlvinSeenText, BoarderAlvinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BoarderAlvinAfterBattleText
	waitbutton
	closetext
	end

TrainerBoarderMarcus:
	trainer BOARDER, MARCUS, EVENT_BEAT_BOARDER_MARCUS, BoarderMarcusSeenText, BoarderMarcusBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BoarderMarcusAfterBattleText
	waitbutton
	closetext
	end

TrainerSkierAmelia:
	trainer SKIER, AMELIA, EVENT_BEAT_SKIER_AMELIA, SkierAmeliaSeenText, SkierAmeliaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SkierAmeliaAfterBattleText
	waitbutton
	closetext
	end

TrainerSkierFelicia:
	trainer SKIER, FELICIA, EVENT_BEAT_SKIER_FELICIA, SkierFeliciaSeenText, SkierFeliciaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SkierFeliciaAfterBattleText
	waitbutton
	closetext
	end

SeafoamBoulderFellThroughText:
	text "The boulder fell"
	line "through."
	done

SkierAmeliaSeenText:
	text "We had our"
	line "reasons, Johto."
	done

SkierAmeliaBeatenText:
	text "Perhaps not."
	line "Perhaps not."
	done

SkierAmeliaAfterBattleText:
	text "I thought we'd"
	line "bring peace."

	para "What a fool."
	line "What a fool."
	done

SkierFeliciaSeenText:
	text "Leave Lorelei"
	line "alone."
	done

SkierFeliciaBeatenText:
	text "She must not"
	line "be disturbed."
	done

SkierFeliciaAfterBattleText:
	text "She saved us."

	para "We won't leave"
	line "her behind."
	done

BoarderAlvinSeenText:
	text "Another Johto"
	line "trainer..."
	done

BoarderAlvinBeatenText:
	text "Still standing."
	line "I see."
	done

BoarderAlvinAfterBattleText:
	text "I saw Red fight."
	line "Just once."

	para "It was enough."
	line "Believe me."
	done

BoarderMarcusSeenText:
	text "You should turn"
	line "back, Johto."
	done

BoarderMarcusBeatenText:
	text "I was wrong."
	line "Perhaps."
	done

BoarderMarcusAfterBattleText:
	text "We thought we"
	line "were liberators."

	para "Funny, isn't it?"
	line "We were conquerors."
	done

SeafoamCaveB1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7, 17, SEAFOAM_CAVE_B2, 1
	warp_event 35,  7, SEAFOAM_CAVE_B2, 2
	warp_event  7,  8, SEAFOAM_CAVE_B2, 5
	warp_event 23,  3, SEAFOAM_CAVE_B2, 4
	warp_event 28,  9, SEAFOAM_CAVE_B2, 7
	warp_event 25, 10, SEAFOAM_CAVE_B2, 8
	warp_event 20, 14, SEAFOAM_CAVE_B2, 7
	warp_event 15, 21, SEAFOAM_CAVE_B2, 8
	warp_event 27, 21, SEAFOAM_CAVE_B2, 9
	warp_event 20,  6, SEAFOAM_CAVE_B2, 10
	warp_event 12, 25, ROUTE_19, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 26, 23, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, SeafoamB1FBoulder, EVENT_SEAFOAM1_BOULDER1
	object_event 33, 24, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, SeafoamB1FBoulder, EVENT_SEAFOAM1_BOULDER2
	object_event 32, 21, SPRITE_ROCKER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBoarderAlvin, -1
	object_event 12, 20, SPRITE_ROCKER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBoarderMarcus, -1
	object_event 17,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSkierAmelia, -1
	object_event  5, 16, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSkierFelicia, -1
	object_event 14, 18, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_ITEMBALL, 0, Seafoam1IceBeam, EVENT_ITEM_SEAFOAM1_1
	object_event 35, 10, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Seafoam1NeverMeltIce, EVENT_ITEM_SEAFOAM1_2
	object_event 11, 14, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Seafoam1HyperPotion, EVENT_ITEM_SEAFOAM1_3
