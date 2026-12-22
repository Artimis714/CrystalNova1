	object_const_def
	const TEMPEST2_KIT
	const TEMPEST2_TALIA
	const TEMPEST2_TARO
	const TISLECAVE2_POKE_BALL1
	const TISLECAVE2_POKE_BALL2
	const TISLECAVE2_POKE_BALL3

TempestIsleCave2_MapScripts:
	def_scene_scripts

	def_callbacks

TIsleCave2HyperPotion:
	itemball HYPER_POTION

TIsleCave2Calcium:
	itemball CALCIUM

TIsleCave2Ether:
	itemball ETHER

TrainerBugCatcherKit:
	trainer BUG_CATCHER, KIT, EVENT_BEAT_BUG_CATCHER_KIT, BugCatcherKitSeenText, BugCatcherKitBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BugCatcherKitAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerFTalia:
	trainer COOLTRAINERF, TALIA, EVENT_BEAT_COOLTRAINER_TALIA, CooltrainerFTaliaSeenText, CooltrainerFTaliaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerFTaliaAfterBattleText
	waitbutton
	closetext
	end

TrainerBlackbeltTaro:
	trainer BLACKBELT_T, TARO, EVENT_BEAT_BLACKBELT_TARO, BlackbeltTaroSeenText, BlackbeltTaroBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BlackbeltTaroAfterBattleText
	waitbutton
	closetext
	end

BlackbeltTaroSeenText:
	text "Hah! You look"
	line "like you've got"
	cont "some strength!"

	para "Let's test that!"
	done

BlackbeltTaroBeatenText:
	text "I need more"
	line "training!"
	done

BlackbeltTaroAfterBattleText:
	text "I thought I could"
	line "jump the gaps."

	para "Turns out the"
	line "pits are deeper"
	cont "than they look."

	para "I fell all the"
	line "way down here."

	para "Next time, I'll"
	line "watch my footing!"
	done

CooltrainerFTaliaSeenText:
	text "Finally! Someone"
	line "else down here!"

	para "I thought I'd be"
	line "stuck alone!"
	done

CooltrainerFTaliaBeatenText:
	text "Oh, come on!"
	done

CooltrainerFTaliaAfterBattleText:
	text "I was exploring"
	line "the upper caves."

	para "One wrong step,"
	line "and I dropped"
	cont "right into a pit."

	para "The current swept"
	line "me down here."

	para "I haven't found"
	line "a way back up."
	done

BugCatcherKitSeenText:
	text "Whoa! Watch out!"

	para "The water comes"
	line "rushing through"
	cont "here sometimes!"
	done

BugCatcherKitBeatenText:
	text "I slipped up!"
	done

BugCatcherKitAfterBattleText:
	text "I fell through a"
	line "hole up above."

	para "Next thing I knew,"
	line "I was in that"
	cont "waterfall!"

	para "My BUG POKEMON"
	line "seem to love it"
	cont "down here, though."
	done




TempestIsleCave2_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23, 47, TEMPEST_ISLE, 3
	warp_event 25,  5, TEMPEST_ISLE, 4
	warp_event 12, 37, TEMPEST_ISLE_CAVE1, 4
	warp_event 14, 12, TEMPEST_ISLE_CAVE3, 5
	warp_event 26,  3, TEMPEST_ISLE_CAVE4, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12, 45, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerBugCatcherKit, -1
	object_event 26, 44, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerCooltrainerFTalia, -1
	object_event 24,  4, SPRITE_BLACK_BELT, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerBlackbeltTaro, -1
	object_event  3, 39, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave2HyperPotion, EVENT_ITEM_TISLECAVE2_1
	object_event  2,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave2Calcium, EVENT_ITEM_TISLECAVE2_2
	object_event 27, 35, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave2Ether, EVENT_ITEM_TISLECAVE2_3
