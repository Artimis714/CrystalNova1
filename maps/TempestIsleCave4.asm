	object_const_def
	const TEMPEST4_NESSA
	const TEMPEST4_SABLE
	const TEMPEST4_GARRICK
	const TEMPEST4_DORIAN
	const TISLECAVE4_POKE_BALL1
	const TISLECAVE4_POKE_BALL2
	const TISLECAVE4_POKE_BALL3
	const TISLECAVE4_POKE_BALL4

TempestIsleCave4_MapScripts:
	def_scene_scripts

	def_callbacks

TIsleCave4ZapCannon:
	itemball TM_ZAP_CANNON

TIsleCave4MaxPotion:
	itemball MAX_POTION

TIsleCave4PPUp:
	itemball PP_UP

TIsleCave4MaxRevive:
	itemball MAX_REVIVE

TrainerVetmDorian:
	trainer VET_M, DORIAN, EVENT_BEAT_VET_DORIAN, VetmDorianSeenText, VetmDorianBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VetmDorianAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerGarrick:
	trainer HIKER, GARRICK, EVENT_BEAT_HIKER_GARRICK, HikerGarrickSeenText, HikerGarrickBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerGarrickAfterBattleText
	waitbutton
	closetext
	end

TrainerVetfSable:
	trainer VET_F, SABLE, EVENT_BEAT_VET_SABLE, VetfSableSeenText, VetfSableBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VetfSableAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerFNessa:
	trainer COOLTRAINERF, NESSA, EVENT_BEAT_COOLTRAINER_NESSA, CooltrainerFNessaSeenText, CooltrainerFNessaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerFNessaAfterBattleText
	waitbutton
	closetext
	end

CooltrainerFNessaSeenText:
	text "You made it here?"

	para "Then you're either"
	line "very skilled..."

	para "Or very lucky!"
	done

CooltrainerFNessaBeatenText:
	text "I can't believe"
	line "that happened!"
	done

VetfSableSeenText:
	text "You've come a"
	line "long way."

	para "Let's see if you"
	line "can go further."
	done

VetfSableBeatenText:
	text "Well fought!"
	done

VetfSableAfterBattleText:
	text "I've explored"
	line "many dangerous"
	cont "places in my time."

	para "This island is"
	line "something else."

	para "I've heard people"
	line "claim that GREEN"
	cont "was seen here."

	para "I wouldn't mind"
	line "meeting someone"
	cont "of that calibre."

	para "First, though,"
	line "I'd like to find"
	cont "the exit!"
	done

HikerGarrickSeenText:
	text "You've reached"
	line "the deepest cave!"

	para "Don't celebrate"
	line "just yet!"
	done

HikerGarrickBeatenText:
	text "I lost my footing!"
	done

HikerGarrickAfterBattleText:
	text "I thought I had"
	line "this maze figured"
	cont "out."

	para "I marked the"
	line "walls and tracked"
	cont "every turn."

	para "Then I found my"
	line "own markings on"
	cont "the wrong side"
	cont "of a pit!"

	para "How does that"
	line "even happen?"

	para "I'm starting to"
	line "hate this place."
	done

VetmDorianSeenText:
	text "Not many make it"
	line "this far."

	para "I won't make it"
	line "easy for you."
	done

VetmDorianBeatenText:
	text "Excellent battle!"
	done

VetmDorianAfterBattleText:
	text "I've heard the"
	line "stories about"
	cont "ZAPDOS."

	para "A legendary bird"
	line "that commands"
	cont "the storms."

	para "Some say it nests"
	line "somewhere on"
	cont "this island."

	para "I've searched"
	line "these caves for"
	cont "days, but found"
	cont "no trace of it."

	para "Perhaps the bird"
	line "doesn't want to"
	cont "be found."

	para "Still, I won't"
	line "give up just yet."
	done

CooltrainerFNessaAfterBattleText:
	text "I thought the"
	line "worst was behind"
	cont "me when I cleared"
	cont "the last maze."

	para "Then I found"
	line "another one!"

	para "The paths here"
	line "are even worse."

	para "I've fallen into"
	line "the same pit"
	cont "twice now."

	para "I might just stay"
	line "here until someone"
	cont "finds a way out."
	done

TempestIsleCave4_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 27, 27, TEMPEST_ISLE, 8
	warp_event  3, 27, TEMPEST_ISLE, 9
	warp_event 26, 15, TEMPEST_ISLE_CAVE2, 4
	warp_event 26,  9, TEMPEST_ISLE_CAVE2, 4
	warp_event 26,  3, TEMPEST_ISLE_CAVE2, 4
	warp_event  6,  9, TEMPEST_ISLE_CAVE2, 4
	warp_event  2, 21, TEMPEST_ISLE_CAVE2, 4
	warp_event  3, 19, TEMPEST_ISLE_CAVE2, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  7, 11, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerCooltrainerFNessa, -1
	object_event 14, 13, SPRITE_VET_F, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 6, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 4, TrainerVetfSable, -1
	object_event 17, 20, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerHikerGarrick, -1
	object_event  3, 11, SPRITE_VET_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerVetmDorian, -1
	object_event 23, 19, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_ITEMBALL, 0, TIsleCave4ZapCannon, EVENT_ITEM_TISLECAVE4_1
	object_event 21,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave4MaxPotion, EVENT_ITEM_TISLECAVE4_2
	object_event 10, 12, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave4PPUp, EVENT_ITEM_TISLECAVE4_3
	object_event 20, 10, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave4MaxRevive, EVENT_ITEM_TISLECAVE4_4
