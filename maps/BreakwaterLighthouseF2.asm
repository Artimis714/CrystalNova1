	object_const_def
	const ROUTE25_POKE_BALL
	const BWLH2_MILO
	const BWLH2_OSCAR
	const BWLH2_REMY
	const BWLH2_WYATT
	const BWLH2_FELIX
	const BWLHF2_POKE_BALL1
	const BWLHF2_POKE_BALL2

BreakwaterLighthouseF2_MapScripts:
	def_scene_scripts

	def_callbacks

Route25HiddenPotion:
	hiddenitem MAX_REVIVE, EVENT_ROUTE_25_HIDDEN_POTION

Route25Protein:
	itemball PROTEIN

BWLHF2HyperPotion:
	itemball HYPER_POTION

BWLHF2FullHeal:
	itemball FULL_HEAL

TrainerBirdKeeperMilo:
	trainer BIRD_KEEPER, MILO, EVENT_BEAT_CAMPER_LLOYD, BirdKeeperMiloSeenText, BirdKeeperMiloBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperMiloAfterBattleText
	waitbutton
	closetext
	end

TrainerPokemaniacOscar:
	trainer POKEMANIAC, OSCAR, EVENT_BEAT_SCHOOLBOY_DUDLEY, PokemaniacOscarSeenText, PokemaniacOscarBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokemaniacOscarAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainermRemy:
	trainer COOLTRAINERM, REMY, EVENT_BEAT_SCHOOLBOY_JOE, CooltrainermRemySeenText, CooltrainermRemyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermRemyAfterBattleText
	waitbutton
	closetext
	end

TrainerGentlemanWyatt:
	trainer GENTLEMAN, WYATT, EVENT_BEAT_LASS_LAURA, GentlemanWyattSeenText, GentlemanWyattBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GentlemanWyattAfterBattleText
	waitbutton
	closetext
	end

TrainerGuitaristFelix:
	trainer GUITARIST, FELIX1, EVENT_BEAT_LASS_SHANNON, GuitaristFelixSeenText, GuitaristFelixBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GuitaristFelixAfterBattleText
	waitbutton
	closetext
	end

GuitaristFelixSeenText:
	text "Hey! Hear that?"

	para "That's the sound"
	line "of my team getting"
	cont "ready to rock!"
	done

GuitaristFelixBeatenText:
	text "Whoa! You really"
	line "shook the place!"
	done

GuitaristFelixAfterBattleText:
	text "Nothing beats a"
	line "good battle!"

	para "My Pokemon and"
	line "I train together"
	cont "every day."

	para "One day, we'll"
	line "be the loudest"
	cont "team around!"
	done

GentlemanWyattSeenText:
	text "Good day to you!"

	para "Might I interest"
	line "you in a friendly"
	cont "Pokemon battle?"
	done

GentlemanWyattBeatenText:
	text "A most impressive"
	line "performance!"
	done

GentlemanWyattAfterBattleText:
	text "A fine battle!"

	para "I've always found"
	line "that one learns"
	cont "more from defeat"
	cont "than victory."

	para "I shall endeavour"
	line "to improve my"
	cont "team accordingly."
	done

CooltrainermRemySeenText:
	text "I'm from Citrine."

	para "I came all this"
	line "way to find some"
	cont "real competition."

	para "Don't disappoint!"
	done

CooltrainermRemyBeatenText:
	text "Well, that's one"
	line "for your record."
	done

CooltrainermRemyAfterBattleText:
	text "Citrine has plenty"
	line "of strong trainers."

	para "But you don't get"
	line "better by staying"
	cont "in one place."

	para "I'll take what"
	line "I've learned here"
	cont "back home."
	done

PokemaniacOscarSeenText:
	text "Oh! A challenger!"

	para "I've been waiting"
	line "for someone to"
	cont "test my team!"
	done

PokemaniacOscarBeatenText:
	text "What a collection"
	line "of strong moves!"
	done

PokemaniacOscarAfterBattleText:
	text "I spend ages"
	line "raising my team."

	para "Every Pokemon"
	line "has something"
	cont "special about it."

	para "I won't stop"
	line "training until"
	cont "they're the best!"
	done

BirdKeeperMiloSeenText:
	text "The higher you"
	line "climb, the closer"
	cont "you get to the sky!"

	para "My birds love"
	line "this place."
	done

BirdKeeperMiloBeatenText:
	text "Guess I still"
	line "have room to soar!"
	done

BirdKeeperMiloAfterBattleText:
	text "I come here often"
	line "to train my birds."

	para "The winds around"
	line "this lighthouse"
	cont "are wonderful."

	para "We'll both be"
	line "stronger next"
	cont "time!"
	done

BreakwaterLighthouseF2_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17, 11, BREAKWATER_LIGHTHOUSEF1, 3
	warp_event  5,  5, BREAKWATER_LIGHTHOUSEF1, 4
	warp_event 11,  9, BREAKWATER_LIGHTHOUSEF1, 5
	warp_event  3, 13, BREAKWATER_LIGHTHOUSEF3, 1
	warp_event  7,  3, BREAKWATER_LIGHTHOUSEF3, 2
	warp_event  9, 11, BREAKWATER_LIGHTHOUSEF3, 3

	def_coord_events

	def_bg_events
	bg_event 15,  2, BGEVENT_ITEM, Route25HiddenPotion

	def_object_events
	object_event  9,  9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route25Protein, EVENT_ROUTE_25_PROTEIN
	object_event  5, 13, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperMilo, -1
	object_event  9, 16, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 4, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerPokemaniacOscar, -1
	object_event  4,  4, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerCooltrainermRemy, -1
	object_event 16,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WANDER, 1, 2, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerGentlemanWyatt, -1
	object_event 14,  9, SPRITE_ROCKER, SPRITEMOVEDATA_WALK_UP_DOWN, 5, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 3, TrainerGuitaristFelix, -1
	object_event 15, 16, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BWLHF2HyperPotion, EVENT_ITEM_BWLH_F2_1
	object_event  7,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BWLHF2FullHeal, EVENT_ITEM_BWLH_F2_2
