	object_const_def
	const HYPERBEAM_CAVERN_POKE_BALL1
	const HYPERBEAM_CAVERN_POKE_BALL2
	const HYPERBEAM_CAVERN_POKE_BALL3
	const HYPERBEAM_CAVERN_POKE_BALL4
	const HYPERBEAM_CAVERN_POKE_BALL5
	const HYPERBEAM_CAVERN_POKE_BALL6
	const HYPERBEAM_CAVERN_POKE_BALL7
	const HYPERBEAM_CAVERN_VET

Route26Cave_MapScripts:
	def_scene_scripts

	def_callbacks

HyperBeamTrainerRiker:
	trainer VET_M, RIKER, EVENT_BEAT_VET_M_RIKER, VetMRikerSeenText, VetMRikerBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VetMRikerAfterBattleText
	waitbutton
	closetext
	end

HyperBeamCavernMaxRevive:
	itemball MAX_REVIVE

HyperBeamCavernPPUp:
	itemball PP_UP

HyperBeamCavernBigNugget:
	itemball NUGGET

HyperBeamCavernMaxPotion:
	itemball MAX_POTION

HyperBeamCavernCalcium:
	itemball CALCIUM

HyperBeamCavernDuskBall:
	itemball DUSK_BALL

HyperBeamCavernNugget:
	itemball PROTEIN

HyperBeamCavernHiddenHyperBeam:
	hiddenitem TM_HYPER_BEAM, EVENT_HIDDENITEM_HYPERBEAM_CAVERN_1

HyperBeamCavernHiddenEther:
	hiddenitem ETHER, EVENT_HIDDENITEM_HYPERBEAM_CAVERN_2

HyperBeamCavernHiddenStarPiece:
	hiddenitem BIG_NUGGET, EVENT_HIDDENITEM_HYPERBEAM_CAVERN_3

VetMRikerSeenText:
	text "This place was"
	line "carved out in"
	cont "the war."
	done

VetMRikerBeatenText:
	text "Well, that's just"
	line "fantastic..."
	done

VetMRikerAfterBattleText:
	text "..."
	line "..."

	para "Yeah... HYPER BEAM"
	line "CAVERN."

	para "During the war, my"
	line "regiment had to"

	para "camp here in the"
	line "old DMZ. It was"

	para "winter, and we"
	line "needed shelter."

	para "Our captain was"
	line "LANCE. Yes, that"
	cont "LANCE."

	para "..."
	line "..."

	para "If you've met him"
	line "then this won't"
	cont "surprise you."

	para "To protect all of"
	line "us, he had his"

	para "DRAGONITE use"
	line "HYPER BEAM to"

	para "carve a cave into"
	line "the hillside."

	para "..."
	line "..."

	para "No, I was on leave"
	line "when our unit went"
	cont "to GOLDENROD."

	para "Most of my friends"
	line "didn't come back."

	para "..."
	line "..."

	para "Kid, nothing is"
	line "ever that simple."
	done

Route26Cave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5, 27, ROUTE_26, 4

	def_coord_events

	def_bg_events
	bg_event 15, 12, BGEVENT_ITEM, HyperBeamCavernHiddenHyperBeam
	bg_event 14, 22, BGEVENT_ITEM, HyperBeamCavernHiddenEther
	bg_event  2,  4, BGEVENT_ITEM, HyperBeamCavernHiddenStarPiece

	def_object_events
	object_event  2, 12, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, HyperBeamCavernMaxRevive, EVENT_ITEM_HYPERBEAM_CAVERN_1
	object_event 25,  7, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, HyperBeamCavernPPUp, EVENT_ITEM_HYPERBEAM_CAVERN_2
	object_event 20,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, HyperBeamCavernBigNugget, EVENT_ITEM_HYPERBEAM_CAVERN_3
	object_event 27, 24, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, HyperBeamCavernMaxPotion, EVENT_ITEM_HYPERBEAM_CAVERN_4
	object_event 25, 20, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, HyperBeamCavernCalcium, EVENT_ITEM_HYPERBEAM_CAVERN_5
	object_event 25, 13, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, HyperBeamCavernDuskBall, EVENT_ITEM_HYPERBEAM_CAVERN_6
	object_event  6, 18, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, HyperBeamCavernNugget, EVENT_ITEM_HYPERBEAM_CAVERN_7
	object_event 12, 19, SPRITE_VET_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 4, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, HyperBeamTrainerRiker, -1
