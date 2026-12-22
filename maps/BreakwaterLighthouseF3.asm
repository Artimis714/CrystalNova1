	object_const_def
	const BWLH3_ANIKA
	const BWLH3_CHLOE
	const BWLH3_SASHA
	const BWLH3_POPPY
	const BWLH3_IMELDA
	const BWLHF3_POKE_BALL1

BreakwaterLighthouseF3_MapScripts:
	def_scene_scripts

	def_callbacks

BWLHF3Carbos:
	itemball CARBOS

TrainerVetFAnika:
	trainer VET_F, ANIKA, EVENT_BEAT_LASS_ELLEN, VetFAnikaSeenText, VetFAnikaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VetFAnikaAfterBattleText
	waitbutton
	closetext
	end

TrainerPokefanFChloe:
	trainer POKEFANF, CHLOE, EVENT_BEAT_SUPER_NERD_PAT, PokefanFChloeSeenText, PokefanFChloeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokefanFChloeAfterBattleText
	waitbutton
	closetext
	end

TrainerMediumSasha:
	trainer MEDIUM, SASHA, EVENT_BEAT_MEDIUM_SASHA, MediumSashaSeenText, MediumSashaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumSashaAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerPoppy:
	trainer PICNICKER, POPPY, EVENT_BEAT_PICNICKER_POPPY, PicnickerPoppySeenText, PicnickerPoppyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerPoppyAfterBattleText
	waitbutton
	closetext
	end

TrainerTeacherImelda:
	trainer TEACHER, IMELDA, EVENT_BEAT_TEACHER_IMELDA, TeacherImeldaSeenText, TeacherImeldaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TeacherImeldaAfterBattleText
	waitbutton
	closetext
	end

TeacherImeldaSeenText:
	text "A battle can be"
	line "a wonderful way"
	cont "to learn."

	para "Shall we begin"
	line "our lesson?"
	done

TeacherImeldaBeatenText:
	text "Well played!"

	para "I'll have to"
	line "revise my notes."
	done

TeacherImeldaAfterBattleText:
	text "An interesting"
	line "battle indeed."

	para "Every opponent"
	line "has something"
	cont "to teach us."

	para "Remember, a good"
	line "trainer never"
	cont "stops learning!"
	done

PicnickerPoppySeenText:
	text "What a lovely day!"

	para "I've been hiking"
	line "all over the isle."

	para "A battle sounds"
	line "like a nice break!"
	done

PicnickerPoppyBeatenText:
	text "Aw! That was a"
	line "fun little battle!"
	done

PicnickerPoppyAfterBattleText:
	text "I love exploring"
	line "this island."

	para "There's always"
	line "somewhere new to"
	cont "visit and someone"
	cont "new to challenge."

	para "I wonder where"
	line "I'll go next?"
	done

MediumSashaSeenText:
	text "Can you feel it?"

	para "The spirits here"
	line "are restless."

	para "Perhaps they wish"
	line "to see a battle."
	done

MediumSashaBeatenText:
	text "The spirits have"
	line "fallen silent..."
	done

MediumSashaAfterBattleText:
	text "Hehehe..."

	para "Even the strongest"
	line "spirits must learn"
	cont "from defeat."

	para "My Pokemon and I"
	line "will return here"
	cont "to grow stronger."

	para "Perhaps next time"
	line "the spirits will"
	cont "favour me."
	done

PokefanFChloeSeenText:
	text "Oh, hello there!"

	para "I just adore my"
	line "Pokemon!"

	para "Would you like"
	line "to meet them?"
	done

PokefanFChloeBeatenText:
	text "Oh my! You're"
	line "quite talented!"
	done

PokefanFChloeAfterBattleText:
	text "Aren't they all"
	line "wonderful?"

	para "I know some people"
	line "only care about"
	cont "winning battles."

	para "But I think the"
	line "bond with your"
	cont "Pokemon matters"
	cont "just as much!"
	done

VetFAnikaSeenText:
	text "A good trainer"
	line "knows when to"
	cont "push their team."

	para "Let's see how"
	line "strong yours is!"
	done

VetFAnikaBeatenText:
	text "I suppose I need"
	line "to train harder!"
	done

VetFAnikaAfterBattleText:
	text "I work with"
	line "Pokemon every day."

	para "Keeping them"
	line "healthy is just"
	cont "as important as"
	cont "making them strong."

	para "Don't forget to"
	line "look after yours!"
	done

BreakwaterLighthouseF3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3, 13, BREAKWATER_LIGHTHOUSEF2, 4
	warp_event  7,  3, BREAKWATER_LIGHTHOUSEF2, 5
	warp_event  9, 11, BREAKWATER_LIGHTHOUSEF2, 6
	warp_event 13,  3, BREAKWATER_LIGHTHOUSEF4, 1
	warp_event  3,  5, BREAKWATER_LIGHTHOUSEF4, 2
	warp_event 11,  9, BREAKWATER_LIGHTHOUSEF4, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event 12,  4, SPRITE_VET_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 2, TrainerVetFAnika, -1
	object_event 16, 10, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WANDER, 1, 4, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerPokefanFChloe, -1
	object_event  5,  4, SPRITE_GRANNY, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 4, TrainerMediumSasha, -1
	object_event 10, 16, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 3, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerPicnickerPoppy, -1
	object_event  5, 14, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerTeacherImelda, -1
	object_event 13, 13, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BWLHF3Carbos, EVENT_ITEM_BWLH_F3_1
