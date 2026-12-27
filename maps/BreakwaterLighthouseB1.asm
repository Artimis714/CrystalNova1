	object_const_def
	const BWLHB1_PHOEBE
	const BWLHB1_NAOMI
	const BWLHB1_SIENNA
	const BWLHB1_DECLAN
	const BWLHBF1_POKE_BALL1
	const BWLHBF1_POKE_BALL2
	const BWLHBF1_POKE_BALL3

BreakwaterLighthouseB1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, BreakwaterHiddenPassCallback

BreakwaterHiddenPassCallback:
	checkevent EVENT_UNLOCKED_BREAKWATER_RUINS
	iftrue .DoorOpen
	changeblock 5, 9, $02
	endcallback

.DoorOpen
	changeblock 5, 9, $24
	endcallback

CreviceScript:
	opentext
	checkevent EVENT_UNLOCKED_BREAKWATER_RUINS
	iftrue .alreadyopen
	writetext ACreviceinTheRockText
	yesorno
	iffalse .End
	closetext
	showemote EMOTE_SHOCK, PLAYER, 20
	pause 20
	changeblock 5, 9, $24
	reloadmappart
	setevent EVENT_UNLOCKED_BREAKWATER_RUINS
	opentext 
	writetext CanProbsFitThrough
	waitbutton
	closetext
	end

.End
	writetext BetterNot
	waitbutton
	closetext
	end

.alreadyopen
	writetext AlreadyOpenText
	waitbutton
	closetext
	end

TrainerCooltrainerFPhoebe:
	trainer COOLTRAINERF, PHOEBE, EVENT_BEAT_COOLTRAINERF_PHOEBE, CooltrainerFPhoebeSeenText, CooltrainerFPhoebeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerFPhoebeAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerFNaomi:
	trainer COOLTRAINERF, NAOMI, EVENT_BEAT_COOLTRAINERF_NAOMI, CooltrainerFNaomiSeenText, CooltrainerFNaomiBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerFNaomiAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautySienna:
	trainer BEAUTY, SIENNA, EVENT_BEAT_BEAUTY_SIENNA, BeautySiennaSeenText, BeautySiennaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautySiennaAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerDeclan:
	trainer HIKER, DECLAN1, EVENT_BEAT_HIKER_DECLAN, HikerDeclanSeenText, HikerDeclanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerDeclanAfterBattleText
	waitbutton
	closetext
	end

BWLHBF1MaxRevive:
	itemball MAX_REVIVE

BWLHBF1PPUp:
	itemball PP_UP, 3

BWLHBF1Nugget:
	itemball NUGGET

BreakwaterLighthouseBF1HiddenBrickPiece1:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1

BreakwaterLighthouseBF1HiddenBrickPiece2:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2

BreakwaterLighthouseBF1HiddenBrickPiece3:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3

BreakwaterLighthouseBF1HiddenBrickPiece4:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4

BreakwaterLighthouseBF1HiddenBrickPiece5:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5

BreakwaterLighthouseBF1HiddenBrickPiece6:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6

BreakwaterLighthouseBF1HiddenBrickPiece7:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7

BreakwaterLighthouseBF1HiddenBrickPiece8:
	hiddenitem BRICK_PIECE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8

HikerDeclanSeenText:
	text "Heh! Made it all"
	line "the way down here?"

	para "This cave's no"
	line "place for weak"
	cont "Pokemon!"
	done

HikerDeclanBeatenText:
	text "Rock and stone!"
	line "You got me good!"
	done

HikerDeclanAfterBattleText:
	text "I've explored"
	line "many caves around"
	cont "Breakwater."

	para "This one's tough"
	line "to reach."

	para "It's a great place"
	line "to train without"
	cont "distractions!"
	done

BeautySiennaSeenText:
	text "Oh, how exciting!"

	para "I do hope you're"
	line "not expecting an"
	cont "easy victory."

	para "My Pokemon are"
	line "simply fabulous!"
	done

BeautySiennaBeatenText:
	text "What a dreadful"
	line "surprise!"
	done

BeautySiennaAfterBattleText:
	text "That was quite"
	line "a battle indeed!"

	para "I spend hours"
	line "training my team."

	para "Looking good is"
	line "one thing, but"
	cont "winning battles"
	cont "is quite another!"
	done

CooltrainerFNaomiSeenText:
	text "I've trained hard"
	line "to reach this place."

	para "Can your team"
	line "keep up with mine?"
	done

CooltrainerFNaomiBeatenText:
	text "I misjudged your"
	line "strength. Well done!"
	done

CooltrainerFNaomiAfterBattleText:
	text "You understand"
	line "your Pokemon well."

	para "Raw strength"
	line "isn't everything."

	para "Knowing your team"
	line "and how to use it"
	cont "makes all the"
	cont "difference."
	done

CooltrainerFPhoebeSeenText:
	text "Not many trainers"
	line "make it this far"
	cont "down the lighthouse."

	para "I hope you're"
	line "ready for a real"
	cont "challenge!"
	done

CooltrainerFPhoebeBeatenText:
	text "You're stronger"
	line "than I expected!"
	done

CooltrainerFPhoebeAfterBattleText:
	text "I've been seeking"
	line "strong opponents."

	para "There's no point"
	line "in training if"
	cont "you never test"
	cont "your own limits."

	para "I'll have to work"
	line "even harder now."
	done

AlreadyOpenText:
	text "There's a crevice"
	line "between these"
	cont "rocks!"
	done

ACreviceinTheRockText:
	text "There's a narrow"
	line "crevice in the"
	cont "rock wall."

	para "It looks like"
	line "something might"
	cont "lie beyond it."

	para "Try squeezing"
	line "through?"
	done

CanProbsFitThrough:
	text "You manage to"
	line "widen the gap."

	para "You could probably"
	line "squeeze through"
	cont "now."
	done

BetterNot:
	text "Perhaps it's best"
	line "not to disturb"
	cont "the rock."
	done

BreakwaterLighthouseB1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 17, BREAKWATER_LIGHTHOUSEF1, 6
	warp_event  5,  9, BREAKWATER_RUINS, 1

	def_coord_events

	def_bg_events
	bg_event  5, 10, BGEVENT_READ, CreviceScript
	bg_event 12, 11, BGEVENT_ITEM, BreakwaterLighthouseBF1HiddenBrickPiece1
	bg_event 15,  7, BGEVENT_ITEM, BreakwaterLighthouseBF1HiddenBrickPiece2
	bg_event  9, 14, BGEVENT_ITEM, BreakwaterLighthouseBF1HiddenBrickPiece3
	bg_event  2,  8, BGEVENT_ITEM, BreakwaterLighthouseBF1HiddenBrickPiece4
	bg_event 11, 15, BGEVENT_ITEM, BreakwaterLighthouseBF1HiddenBrickPiece5
	bg_event 10,  6, BGEVENT_ITEM, BreakwaterLighthouseBF1HiddenBrickPiece6
	bg_event  5, 15, BGEVENT_ITEM, BreakwaterLighthouseBF1HiddenBrickPiece7
	bg_event 13,  2, BGEVENT_ITEM, BreakwaterLighthouseBF1HiddenBrickPiece8

	def_object_events
	object_event  9,  9, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerCooltrainerFPhoebe, -1
	object_event  6, 15, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerCooltrainerFNaomi, -1
	object_event 11,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerBeautySienna, -1
	object_event  8,  3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 4, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerHikerDeclan, -1
	object_event 14,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BWLHBF1MaxRevive, EVENT_ITEM_BWLH_BF1_1
	object_event  6,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BWLHBF1PPUp, EVENT_ITEM_BWLH_BF1_2
	object_event 18,  6, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BWLHBF1Nugget, EVENT_ITEM_BWLH_BF1_3
