	object_const_def
	const CERULEANCAVE2_TOBIAS
	const CERULEANCAVE2_ADRIAN
	const CERULEANCAVE2_DAPHNE
	const CERULEANCAVE2_FIONA
	const CERULEANCAVE2_JOCELYN
	const CERULEANCAVE2_POKE_BALL1
	const CERULEANCAVE2_POKE_BALL2
	const CERULEANCAVE2_POKE_BALL3
	const CERULEANCAVE2_POKE_BALL4
	const CERULEANCAVE2_POKE_BALL5
	const CERULEANCAVE2_POKE_BALL6
	const CERULEANCAVE2_POKE_BALL7

CeruleanCave2F_MapScripts:
	def_scene_scripts

	def_callbacks

CeruleanCave2MaxPotion:
	itemball MAX_POTION

CeruleanCave2PPUp:
	itemball PP_UP

CeruleanCave2Nugget:
	itemball NUGGET

CeruleanCave2XSpecial:
	itemball X_SPECIAL

CeruleanCave2DuskBall:
	itemball DUSK_BALL

CeruleanCave2Iron:
	itemball IRON

CeruleanCave2ShadowBall:
	itemball TM_SHADOW_BALL

TrainerVetmTobias:
	trainer VET_M, TOBIAS, EVENT_BEAT_VET_TOBIAS, VetmTobiasSeenText, VetmTobiasBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VetmTobiasAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainermAdrian:
	trainer COOLTRAINERM, ADRIAN, EVENT_BEAT_COOLTRAINER_ADRIAN, CooltrainermAdrianSeenText, CooltrainermAdrianBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermAdrianAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfDaphne:
	trainer COOLTRAINERF, DAPHNE, EVENT_BEAT_COOLTRAINER_DAPHNE, CooltrainerfDaphneSeenText, CooltrainerfDaphneBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfDaphneAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerFiona:
	trainer PICNICKER, FIONA, EVENT_BEAT_PICNICKER_FIONA, PicnickerFionaSeenText, PicnickerFionaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerFionaAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautyJocelyn:
	trainer BEAUTY, JOCELYN, EVENT_BEAT_BEAUTY_JOCELYN, BeautyJocelynSeenText, BeautyJocelynBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyJocelynAfterBattleText
	waitbutton
	closetext
	end

VetmTobiasSeenText:
	text "I tracked RED."
	line "His beast came"
	cont "through this cave."
	done

VetmTobiasBeatenText:
	text "You bested me..."
	done

VetmTobiasAfterBattleText:
	text "My squad was lost"
	line "when Johto pushed"
	cont "north."

	para "RED gave no orders"
	line "for what followed."

	para "I have spent years"
	line "searching for him."

	para "Now I seek proof"
	line "that his beast"
	cont "is here."
	done


CooltrainermAdrianSeenText:
	text "League champion?"
	line "Prove it to me."
	done

CooltrainermAdrianBeatenText:
	text "I stand corrected."
	done

CooltrainermAdrianAfterBattleText:
	text "I lost friends"
	line "to the long war."

	para "I don't care if"
	line "you won the League."

	para "A title means"
	line "nothing to me."

	para "Train hard."
	line "Stay alive."
	done


CooltrainerfDaphneSeenText:
	text "JOHTO took enough."
	line "I won't yield."
	done

CooltrainerfDaphneBeatenText:
	text "This isn't over."
	done

CooltrainerfDaphneAfterBattleText:
	text "My home was burned"
	line "by men in uniform."

	para "I don't care whose"
	line "flag they carried."

	para "Your badge won't"
	line "earn my trust."

	para "Only time can"
	line "change that."
	done


PicnickerFionaSeenText:
	text "War took my home."
	line "I won't praise you."
	done

PicnickerFionaBeatenText:
	text "I need more work."
	done

PicnickerFionaAfterBattleText:
	text "I came here to"
	line "be strong enough"

	para "to guard my home."

	para "I used to think"
	line "this was all fun."

	para "Not after the war."

	para "Do not mistake"
	line "kindness as trust."
	done


BeautyJocelynSeenText:
	text "From JOHTO, then?"
	line "How bold of you."
	done

BeautyJocelynBeatenText:
	text "How humiliating!"
	done

BeautyJocelynAfterBattleText:
	text "I lost my love"
	line "to the border war."

	para "Beauty is a mask."
	line "Pain stays below."

	para "I came here to"
	line "become stronger."

	para "Perhaps you did"
	line "the same."
	done

CeruleanCave2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 35,  7, CERULEAN_CAVE_1F, 2
	warp_event 27, 11, CERULEAN_CAVE_1F, 3
	warp_event 13,  5, CERULEAN_CAVE_1F, 4
	warp_event  5,  7, CERULEAN_CAVE_1F, 5
	warp_event  7, 15, CERULEAN_CAVE_1F, 6
	warp_event 23, 13, CERULEAN_CAVE_1F, 7
	warp_event 19,  7, CERULEAN_CAVE_3F, 1
	warp_event 13, 19, CERULEAN_CAVE_3F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12,  7, SPRITE_VET_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerVetmTobias, -1
	object_event 25,  8, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerCooltrainermAdrian, -1
	object_event 11, 19, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerCooltrainerfDaphne, -1
	object_event 22, 15, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerPicnickerFiona, -1
	object_event 27, 13, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 1, TrainerBeautyJocelyn, -1
	object_event  4,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave2MaxPotion, EVENT_ITEM_CERULEANCAVE2_1
	object_event 14, 16, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave2PPUp, EVENT_ITEM_CERULEANCAVE2_2
	object_event  4, 10, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave2Nugget, EVENT_ITEM_CERULEANCAVE2_3
	object_event 28, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave2XSpecial, EVENT_ITEM_CERULEANCAVE2_4
	object_event 22,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave2DuskBall, EVENT_ITEM_CERULEANCAVE2_5
	object_event 31, 12, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave2Iron, EVENT_ITEM_CERULEANCAVE2_6
	object_event 30,  9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave2ShadowBall, EVENT_ITEM_CERULEANCAVE2_7
