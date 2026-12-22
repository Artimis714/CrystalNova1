	object_const_def
	const SEAFOAM2_BOULDER1
	const SEAFOAM2_BOULDER2
	const SEAFOAM2_ARTICUNO
	const SEAFOAM2_BLUE_ORB
	const SEAFOAM2_BOARDER_PIERCE
	const SEAFOAM2_BOARDER_FLOYD
	const SEAFOAM2_SKIER_ROSALIE
	const SEAFOAM2_SKIER_VIOLET
	const SEAFOAM2_POKE_BALL1
	const SEAFOAM2_POKE_BALL2
	const SEAFOAM2_POKE_BALL3
	const SEAFOAM2_POKE_BALL4
	const SEAFOAM1_POKE_BALL4
	const SEAFOAM1_POKE_BALL5

SeafoamCaveB2_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SeafoamCaveB2CurrentCallback

SeafoamCaveB2CurrentCallback:
	checkevent EVENT_SEAFOAM2_BOULDER1
	iftrue .Current
	checkevent EVENT_SEAFOAM2_BOULDER2
	iftrue .Current

.Still:
	changeblock 12,  2, $44
	changeblock 14,  2, $44
	changeblock 16,  2, $44
	changeblock 22,  2, $44
	changeblock 24,  2, $44
	changeblock 26,  2, $44
	changeblock 14,  4, $44
	changeblock 16,  4, $44
	changeblock 22,  4, $44
	changeblock 24,  4, $44
	changeblock 14,  6, $44
	changeblock 16,  6, $44
	changeblock 18,  6, $44
	changeblock 20,  6, $44
	changeblock 22,  6, $44
	changeblock 24,  6, $44
	changeblock 18,  8, $44
	changeblock 20,  8, $44
	changeblock 18, 10, $44
	changeblock 20, 10, $44
	changeblock 18, 12, $44
	changeblock 20, 12, $44
	endcallback

.Current:
	changeblock 12,  2, $41
	changeblock 14,  2, $40
	changeblock 16,  2, $40
	changeblock 22,  2, $40
	changeblock 24,  2, $40
	changeblock 26,  2, $42
	changeblock 14,  4, $40
	changeblock 16,  4, $40
	changeblock 22,  4, $40
	changeblock 24,  4, $40
	changeblock 14,  6, $41
	changeblock 16,  6, $41
	changeblock 18,  6, $40
	changeblock 20,  6, $40
	changeblock 22,  6, $42
	changeblock 24,  6, $42
	changeblock 18,  8, $40
	changeblock 20,  8, $40
	changeblock 18, 10, $40
	changeblock 20, 10, $40
	changeblock 18, 12, $40
	changeblock 20, 12, $42
	endcallback

Seafoam2BoulderScript:
	jumptext BouderWedgedText

Seafoam2ArticunoScript: 
	opentext
	writetext SeafoamArticunoText
	cry ARTICUNO
	pause 15
	closetext
	setevent EVENT_SEAFOAM_ARTICUNO
	loadwildmon ARTICUNO, 40
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCESHINY
	startbattle
	clearevent EVENT_SEAFOAM_BLUE_ORB
	disappear SEAFOAM2_ARTICUNO
	appear SEAFOAM2_BLUE_ORB
	reloadmapafterbattle
	end

Seafoam2IceBeam:
	itemball TM_ICE_BEAM

Seafoam2MaxElixer:
	itemball MAX_ELIXER

Seafoam2Calcium:
	itemball CALCIUM

Seafoam2BigPearl:
	itemball BIG_PEARL

Seafoam1Pearl:
	itemball PEARL

Seafoam1Revive:
	itemball REVIVE

TrainerBoarderPierce:
	trainer BOARDER, PIERCE, EVENT_BEAT_BOARDER_PIERCE, BoarderPierceSeenText, BoarderPierceBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BoarderPierceAfterBattleText
	waitbutton
	closetext
	end

TrainerBoarderFloyd:
	trainer BOARDER, FLOYD, EVENT_BEAT_BOARDER_FLOYD, BoarderFloydSeenText, BoarderFloydBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BoarderFloydAfterBattleText
	waitbutton
	closetext
	end

TrainerSkierRosalie:
	trainer SKIER, ROSALIE, EVENT_BEAT_SKIER_ROSALIE, SkierRosalieSeenText, SkierRosalieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SkierRosalieAfterBattleText
	waitbutton
	closetext
	end

TrainerSkierViolet:
	trainer SKIER, VIOLET, EVENT_BEAT_SKIER_VIOLET, SkierVioletSeenText, SkierVioletBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SkierVioletAfterBattleText
	waitbutton
	closetext
	end

SeafoamBlueOrbScript: 
	itemball ICE_ORB

SeafoamArticunoText:
	text "Ahh ho!"
	done

SkierVioletSeenText:
	text "The war is over."
	line "So they say."
	done

SkierVioletBeatenText:
	text "How fitting."
	line "Another defeat."
	done

SkierVioletAfterBattleText:
	text "Peace is just"
	line "another word"
	cont "for silence."

	para "Nobody speaks."
	line "Nobody remembers."
	done

SkierRosalieSeenText:
	text "You're from"
	line "Johto, aren't"
	cont "you?"
	done

SkierRosalieBeatenText:
	text "I'm sorry..."
	line "I really am."
	done

SkierRosalieAfterBattleText:
	text "I never wanted"
	line "any of this."

	para "Not really."
	line "I just followed."

	para "..."
	line "..."

	para "No, you're right"
	line "that's not good"
	cont "enough."
	done

BoarderPierceSeenText:
	text "Have we met"
	line "somewhere?"
	done

BoarderPierceBeatenText:
	text "Strange..."
	line "Very strange."
	done

BoarderPierceAfterBattleText:
	text "You look so"
	line "familiar..."

	para "Have we met?"

	para "..."
	line "..."

	para "Hmm... maybe you"
	line "just have one of"
	cont "those faces."
	done

BoarderFloydSeenText:
	text "Don't come any"
	line "closer."
	done

BoarderFloydBeatenText:
	text "Enough..."
	line "Please."
	done

BoarderFloydAfterBattleText:
	text "The snow was"
	line "red that day."

	para "I still see it."
	line "Every night."
	done

BouderWedgedText:
	text "The Boulder is"
	line "wedged against the"

	para "walls blocking the"
	line "current." 
	done

SeafoamCaveB2_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7, 17, SEAFOAM_CAVE_B1, 1
	warp_event 35, 21, SEAFOAM_CAVE_B1, 2
	warp_event 24,  3, SEAFOAM_CAVE_B1, 3
	warp_event 23,  5, SEAFOAM_CAVE_B1, 4
	warp_event 15,  3, SEAFOAM_CAVE_B1, 5
	warp_event 19,  7, SEAFOAM_CAVE_B1, 6
	warp_event 21, 12, SEAFOAM_CAVE_B1, 7
	warp_event 19, 12, SEAFOAM_CAVE_B1, 8
	warp_event 19,  9, SEAFOAM_CAVE_B1, 9
	warp_event 10,  4, SEAFOAM_CAVE_B1, 10
	warp_event 18, 23, SEAFOAM_CAVE_B3, 1
	warp_event 19, 23, SEAFOAM_CAVE_B3, 2
	warp_event 27, 11, SEAFOAM_CAVE_B3, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event 18, 14, SPRITE_BOULDER, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, Seafoam2BoulderScript, EVENT_SEAFOAM2_BOULDER1
	object_event 19, 14, SPRITE_BOULDER, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, Seafoam2BoulderScript, EVENT_SEAFOAM2_BOULDER2
	object_event 20,  3, SPRITE_ARTICUNO, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, Seafoam2ArticunoScript, EVENT_SEAFOAM_ARTICUNO
	object_event 20,  3, SPRITE_ORB, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_ITEMBALL, 0, SeafoamBlueOrbScript, EVENT_SEAFOAM_BLUE_ORB
	object_event  7, 15, SPRITE_ROCKER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBoarderPierce, -1
	object_event 25, 10, SPRITE_ROCKER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBoarderFloyd, -1
	object_event 33, 19, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSkierRosalie, -1
	object_event 11,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSkierViolet, -1
	object_event 22, 12, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_ITEMBALL, 0, Seafoam2IceBeam, EVENT_ITEM_SEAFOAM2_1
	object_event 35,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Seafoam2MaxElixer, EVENT_ITEM_SEAFOAM2_2
	object_event  2,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Seafoam2Calcium, EVENT_ITEM_SEAFOAM2_3
	object_event 16, 12, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Seafoam2BigPearl, EVENT_ITEM_SEAFOAM2_4
	object_event 27,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Seafoam1Pearl, EVENT_ITEM_SEAFOAM1_4
	object_event 24, 24, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Seafoam1Revive, EVENT_ITEM_SEAFOAM1_5
