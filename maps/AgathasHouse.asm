	object_const_def
	const AGATHAHOUSE_AGATHA
	const AGATHAHOUSE_GENGAR
	const AGATHAHOUSE_ARBOK

AgathasHouse_MapScripts:
	def_scene_scripts

	def_callbacks

MossAgathaScript:
	faceplayer
	opentext
	checkevent EVENT_VISTED_AGATHA
	iftrue .AlreadyVisted
	writetext AgathaIntroText
	waitbutton
	setevent EVENT_VISTED_AGATHA
	writetext AgathaWhatbringsYou
	waitbutton
	writetext ImRetiredAgathatText
	sjump .GengarWarp

.AlreadyVisted
	writetext AgathaWhatbringsYou
	waitbutton
	checkitem GS_BALL
	iftrue .GSScript
	writetext IsaidDontComeBackText
.GengarWarp
	waitbutton
	writetext AgathaGengarText
	waitbutton
	closetext
	cry GENGAR
	special FadeOutPalettes
	waitsfx
	warp MOSS_CAVE, 16, 24
	end

.GSScript
	writetext whatsthatitemtext
	waitbutton
	closetext
	playsound SFX_EXIT_BUILDING
	special FadeOutPalettes
	setevent EVENT_CAN_GIVE_GS_BALL_TO_KURT
	setevent EVENT_AGATHA_GS_BALL
	setevent EVENT_CAN_GIVE_GS_BALL_TO_KURT
	clearevent EVENT_KURTS_HOUSE_KURT_1
	clearevent EVENT_AGATHA_SILVER_POKECENTER
	disappear AGATHAHOUSE_AGATHA
	disappear AGATHAHOUSE_GENGAR
	disappear AGATHAHOUSE_ARBOK
	waitsfx
	reloadmap
	end

AgathaGengarScript:
	opentext
	writetext AgathaGengarText
	cry GENGAR
	setval GENGAR
	special ShowPokedexEntry
	closetext
	end

AgathaArbokScript:
	opentext
	writetext AgathaArbokText
	cry ARBOK
	setval ARBOK
	special ShowPokedexEntry
	closetext
	end

AgathaIntroText:
	text "Hm?"
	line "A visitor?"

	para "Don't get many"
	line "of those here."

	para "I'm Agatha."
	line "What do you want?"
	done

AgathaWhatbringsYou:
	text "Well?"
	line "Out with it."

	para "What brings you"
	line "all the way here?"

	para "..."
	line "..."
	done

ImRetiredAgathatText:
	text "No."

	para "I don't battle"
	line "anymore."

	para "Those days are"
	line "behind me."

	para "..."
	line "..."

	para "War, child. I've"
	line "seen enough."

	para "My #MON are"
	line "tired."

	para "..."
	line "..."

	para "Don't come back"
	line "without a reason."

	para "GENGAR, get rid of"
	line "our visitor."
	done


IsaidDontComeBackText:
	text "I said, don't come"
	line "back without a"
	cont "reason."

	para "GENGAR, see our"
	line "visitor out."
	done
	

whatsthatitemtext:
	text "Wait."

	para "Let me see that."

	para "Where did you"
	line "find this?"

	para "..."
	line "..."

	para "The Tanoby Ruins?"

	para "..."

	para "I was afraid of"
	line "that."

	para "Years ago, they"
	line "found something"
	cont "there."

	para "An AMARANTH RIB."

	para "It was used to"
	line "make something."

	para "Something that"
	line "should never"
	cont "have existed."

	para "I won't have"
	line "that happen again."

	para "Take it to Kurt."

	para "..."
	line "..."

	para "Yes, in AZALEA"
	line "are you not from"
	cont "JOHTO?"

	para "..."
	line "..."

	para "He just returned"
	line "to his workshop."

	para "Don't let anyone"
	line "else have it."

	para "I need to find"
	line "Red."

	para "There's no time"
	line "to waste."
	done

AgathaGengarText:
	text "Gar! Gengar!"
	done

AgathaArbokText:
	text "Char-boka!"
	done

AgathasHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, MOSS_FOREST, 2
	warp_event  4,  7, MOSS_FOREST, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  3, SPRITE_AGATHA, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, MossAgathaScript, EVENT_AGATHA_GS_BALL
	object_event  5,  1, SPRITE_GENGAR, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, AgathaGengarScript, EVENT_AGATHA_GS_BALL
	object_event  1,  3, SPRITE_ARBOK, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, AgathaArbokScript, EVENT_AGATHA_GS_BALL
