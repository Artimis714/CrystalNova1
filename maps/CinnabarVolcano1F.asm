	object_const_def
	const VOLCANO1_ROCK1
	const VOLCANO1_B1
	const VOLCANO1_B2
	const VOLCANO1_F
	const VOLCANO1_C
	const VOLCANO1_V
	const VOLCANO1_POKE_BALL1
	const VOLCANO1_POKE_BALL2
	const VOLCANO1_POKE_BALL3
	const VOLCANO1_POKE_BALL4
	const VOLCANO1_POKE_BALL5

CinnabarVolcano1F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerVolcanoMartin:
	trainer BURGLAR, MARTIN1, EVENT_BEAT_BURGULAR_MARTIN, VolcanoMartinSeenText, VolcanoMartinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoMartinAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoLucas:
	trainer BURGLAR, LUCAS, EVENT_BEAT_BURGULAR_LUCAS, VolcanoLucasSeenText, VolcanoLucasBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoLucasAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoAl:
	trainer FIREBREATHER, AL1, EVENT_BEAT_FIREBREATHER_AL, VolcanoAlSeenText, VolcanoAlBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoAlAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoClara:
	trainer COOLTRAINERF, CLARA, EVENT_BEAT_COOLTRAINERF_CLARA, VolcanoClaraSeenText, VolcanoClaraBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoClaraAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoZelda:
	trainer VET_F, ZELDA, EVENT_BEAT_VETF_ZELDA, VolcanoZeldaSeenText, VolcanoZeldaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoZeldaAfterBattleText
	waitbutton
	closetext
	end

Volcano1HyperPotion:
	itemball HYPER_POTION

Volcano1FireStone:
	itemball FIRE_STONE

Volcano1XSpeed:
	itemball X_SPEED

Volcano1FullHeal:
	itemball FULL_HEAL

Volcano1HardStone:
	itemball HARD_STONE

VolcanoHiddenRock:
	jumpstd SmashRockScript

VolcanoMartinSeenText:
	text "Hey! Hands off"
	line "the good stuff!"

	para "I found it first."
	line "Find your own!"
	done

VolcanoMartinBeatenText:
	text "Well, that's"
	line "a rotten deal."
	done

VolcanoMartinAfterBattleText:
	text "There's plenty"
	line "of junk here."

	para "Most of it's"
	line "worthless now."

	para "But some things"
	line "survive anything."

	para "Old coins. Gems."
	line "Precious metals."

	para "Someone's loss"
	line "is my fortune!"
	done


VolcanoLucasSeenText:
	text "You heard about"
	line "the bird, right?"

	para "A great firebird"
	line "lives in here!"

	para "I'm going to"
	line "find it first!"
	done

VolcanoLucasBeatenText:
	text "Guess it found"
	line "you first."
	done

VolcanoLucasAfterBattleText:
	text "They say Moltres"
	line "appears here."

	para "I've spent days"
	line "looking for it."

	para "No luck yet."

	para "But imagine what"
	line "it'd fetch!"

	para "One glimpse is"
	line "all I need."
	done


VolcanoAlSeenText:
	text "Feel that heat?"

	para "Now THIS is"
	line "a proper place"
	cont "for a Fire type!"

	para "Let's turn it"
	line "up a notch!"
	done

VolcanoAlBeatenText:
	text "That's some"
	line "serious heat..."
	done

VolcanoAlAfterBattleText:
	text "I used to work"
	line "in a furnace."

	para "Couldn't stand"
	line "the quiet after."

	para "Here, there's"
	line "always a rumble."

	para "Makes it easier"
	line "to sleep at night."
	done


VolcanoClaraSeenText:
	text "Another dead end!"

	para "I've walked this"
	line "same path twice!"

	para "Maybe a battle"
	line "will clear my"
	cont "head."
	done

VolcanoClaraBeatenText:
	text "Well, that"
	line "cleared nothing."
	done

VolcanoClaraAfterBattleText:
	text "I'm mapping"
	line "this whole place."

	para "Every turn."
	line "Every passage."

	para "It's a maze"
	line "without a plan."

	para "Someone should"
	line "make a proper map."

	para "Might as well"
	line "be me."
	done


VolcanoZeldaSeenText:
	text "You shouldn't"
	line "be wandering"
	cont "down here."

	para "I know what"
	line "happened here."

	para "Show me what"
	line "you can do."
	done

VolcanoZeldaBeatenText:
	text "Still got some"
	line "fight in you."
	done

VolcanoZeldaAfterBattleText:
	text "My unit came"
	line "through here."

	para "We lost a girl"
	line "named Mara."

	para "She grew up"
	line "in Cinnabar."

	para "I promised I'd"
	line "bring her home."

	para "I never did."

	para "I still owe her"
	line "that much."
	done

CinnabarVolcano1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5, 13, CINNABAR_ISLAND, 2
	warp_event 21,  9, CINNABAR_VOLCANO_2F, 1
	warp_event 17, 33, CINNABAR_VOLCANO_2F, 2
	warp_event 29, 21, CINNABAR_VOLCANO_2F, 3
	warp_event  3,  3, MANSION_RUINS_1, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  3, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VolcanoHiddenRock, EVENT_CLEAR_VOLCANO_SMASH
	object_event 31, 31, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerVolcanoMartin, -1
	object_event 20, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerVolcanoLucas, -1
	object_event 22, 33, SPRITE_FIREBREATHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerVolcanoAl, -1
	object_event 11, 23, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 5, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerVolcanoClara, -1
	object_event  6, 37, SPRITE_VET_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerVolcanoZelda, -1
	object_event  6, 22, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano1HyperPotion, EVENT_ITEM_VOLCANO1_1
	object_event 30, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano1FireStone, EVENT_ITEM_VOLCANO1_2
	object_event 29, 23, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano1XSpeed, EVENT_ITEM_VOLCANO1_3
	object_event  8, 31, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano1FullHeal, EVENT_ITEM_VOLCANO1_4
	object_event 15, 27, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano1HardStone, EVENT_ITEM_VOLCANO1_5
