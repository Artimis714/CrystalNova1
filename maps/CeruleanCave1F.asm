	object_const_def
	const CERULEANCAVE1_GARETH
	const CERULEANCAVE1_MALCOM
	const CERULEANCAVE1_EDWIN
	const CERULEANCAVE1_CELESTE
	const CERULEANCAVE1_SYLVIA
	const CERULEANCAVE1_POKE_BALL1
	const CERULEANCAVE1_POKE_BALL2
	const CERULEANCAVE1_POKE_BALL3
	const CERULEANCAVE1_POKE_BALL4
	const CERULEANCAVE1_POKE_BALL5

CeruleanCave1F_MapScripts:
	def_scene_scripts

	def_callbacks

CeruleanCave1HyperPotion:
	itemball HYPER_POTION

CeruleanCave1DuskBall:
	itemball DUSK_BALL

CeruleanCave1Calcium:
	itemball CALCIUM

CeruleanCave1MaxRepel:
	itemball MAX_REPEL

CeruleanCave1Revive:
	itemball REVIVE

TrainerVetmGareth:
	trainer VET_M, GARETH, EVENT_BEAT_VET_GARETH, VetmGarethSeenText, VetmGarethBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VetmGarethAfterBattleText
	waitbutton
	closetext
	end

TrainerPokemaniacMalcolm:
	trainer POKEMANIAC, MALCOM, EVENT_BEAT_POKEMANIAC_MALCOM, PokemaniacMalcolmSeenText, PokemaniacMalcolmBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokemaniacMalcolmAfterBattleText
	waitbutton
	closetext
	end

TrainerScientistEdwin:
	trainer SCIENTIST, EDWIN, EVENT_BEAT_SCIENTIST_EDWIN, ScientistEdwinSeenText, ScientistEdwinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ScientistEdwinAfterBattleText
	waitbutton
	closetext
	end

TrainerVetfCeleste:
	trainer VET_F, CELESTE, EVENT_BEAT_VET_CELESTE, VetfCelesteSeenText, VetfCelesteBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VetfCelesteAfterBattleText
	waitbutton
	closetext
	end

TrainerMediumSylvia:
	trainer MEDIUM, SYLVIA, EVENT_BEAT_MEDIUM_SYLVIA, MediumSylviaSeenText, MediumSylviaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumSylviaAfterBattleText
	waitbutton
	closetext
	end

VetmGarethSeenText:
	text "Stop there, JOHTO!"
	line "Red's beast is"
	cont "somewhere below."
	done

VetmGarethBeatenText:
	text "I misjudged you."
	done

VetmGarethAfterBattleText:
	text "I knew RED in"
	line "the war. He never"
	cont "spoke of this den."

	para "His beast was"
	line "more than a tale."

	para "Some say it came"
	line "here when he left."

	para "I came to learn."
	done


PokemaniacMalcolmSeenText:
	text "A JOHTO trainer?"
	line "In this cave?"
	done

PokemaniacMalcolmBeatenText:
	text "Not bad at all."
	done

PokemaniacMalcolmAfterBattleText:
	text "My brother fell"
	line "near the border."

	para "I train each day."
	line "Not for glory."

	para "Strong Pokémon"
	line "keep you alive."

	para "You may be from"
	line "JOHTO, but you"
	cont "have some skill."
	done


ScientistEdwinSeenText:
	text "Your League claim"
	line "needs proof."
	done

ScientistEdwinBeatenText:
	text "Fascinating!"
	done

ScientistEdwinAfterBattleText:
	text "I studied war"
	line "injuries for years."

	para "JOHTO's tactics"
	line "cost lives here."

	para "You may be strong."
	line "Still, I won't"
	cont "trust that badge."

	para "The cave holds"
	line "many secrets."
	done


VetfCelesteSeenText:
	text "I lost kin in war."
	line "Do not ask where."
	done

VetfCelesteBeatenText:
	text "I failed again..."
	done

VetfCelesteAfterBattleText:
	text "My sister served"
	line "near the front."

	para "She is still gone."

	para "JOHTO took her."
	line "That grief stays."

	para "I came here to"
	line "forget the past."

	para "But war follows"
	line "us everywhere."
	done


MediumSylviaSeenText:
	text "The cave remembers"
	line "every fallen soul."
	done

MediumSylviaBeatenText:
	text "They fell silent."
	done

MediumSylviaAfterBattleText:
	text "I hear the lost."
	line "Some wore red."

	para "Some wore blue."

	para "War left ghosts."
	line "They linger here."

	para "Let them rest here."
	line "Do not disturb"
	cont "their peace."
	done

CeruleanCave1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 29, 25, CERULEAN_CITY, 7
	warp_event 33,  5, CERULEAN_CAVE_2F, 1
	warp_event 25,  7, CERULEAN_CAVE_2F, 2
	warp_event  7,  5, CERULEAN_CAVE_2F, 3
	warp_event  5,  7, CERULEAN_CAVE_2F, 4
	warp_event 21, 15, CERULEAN_CAVE_2F, 5
	warp_event 29, 13, CERULEAN_CAVE_2F, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6, 15, SPRITE_VET_M, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerVetmGareth, -1
	object_event 26, 17, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 7, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerPokemaniacMalcolm, -1
	object_event  5,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 3, TrainerScientistEdwin, -1
	object_event 19, 20, SPRITE_VET_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 3, TrainerVetfCeleste, -1
	object_event 20, 23, SPRITE_GRANNY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerMediumSylvia, -1
	object_event 17, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave1HyperPotion, EVENT_ITEM_CERULEANCAVE1_1
	object_event  6, 25, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave1DuskBall, EVENT_ITEM_CERULEANCAVE1_2
	object_event  9,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave1Calcium, EVENT_ITEM_CERULEANCAVE1_3
	object_event 31,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave1MaxRepel, EVENT_ITEM_CERULEANCAVE1_4
	object_event 12, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave1Revive, EVENT_ITEM_CERULEANCAVE1_5
