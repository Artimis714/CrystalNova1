	object_const_def
	const SOUTHERNSEA_SWIMMERM1
	const SOUTHERNSEA_SWIMMERM2
	const SOUTHERNSEA_SWIMMERF1

SouthernSea_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerSwimmermDarius:
	trainer SWIMMERM, DARIUS, EVENT_BEAT_SWIMMER_DARIUS, SwimmermDariusSeenText, SwimmermDariusBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermDariusAfterBattleText
	waitbutton
	closetext
	end


TrainerSwimmermMason:
	trainer SWIMMERM, MASON, EVENT_BEAT_SWIMMER_MASON, SwimmermMasonSeenText, SwimmermMasonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermMasonAfterBattleText
	waitbutton
	closetext
	end


TrainerSwimmerfBriar:
	trainer SWIMMERF, BRIAR, EVENT_BEAT_SWIMMER_BRIAR, SwimmerfBriarSeenText, SwimmerfBriarBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfBriarAfterBattleText
	waitbutton
	closetext
	end

SwimmermDariusSeenText:
	text "You heading to"
	line "CINNABAR, too?"

	para "I hear the ruins"
	line "still hold secrets."
	done

SwimmermDariusBeatenText:
	text "Guess I'll leave"
	line "the exploring to"
	cont "you..."
	done

SwimmermDariusAfterBattleText:
	text "I wasn't here"
	line "during the blast."

	para "But my grandfather"
	line "was. He never spoke"

	para "of what happened"
	line "to the people left"
	cont "behind."
	done

SwimmermMasonSeenText:
	text "The sea feels"
	line "colder on the way"
	cont "back, somehow."
	done

SwimmermMasonBeatenText:
	text "I can't go back..."
	done

SwimmermMasonAfterBattleText:
	text "I lived on CINNA-"
	line "BAR before the war."

	para "My family stayed"
	line "when I left."

	para "BREAKWATER is home"
	line "now. But sometimes"
	cont "I still swim back."
	done

SwimmerfBriarSeenText:
	text "Heading south?"

	para "Those currents"
	line "don't forgive"
	cont "mistakes."
	done

SwimmerfBriarBeatenText:
	text "Lost my rhythm..."
	done

SwimmerfBriarAfterBattleText:
	text "I'm bound for"
	line "TEMPEST ISLE."

	para "The currents have"
	line "swallowed stronger"
	cont "swimmers than me."

	para "Still, there's"
	line "nothing for me"
	cont "back on CINNABAR."
	done

SouthernSea_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  8, 11, BREAKWATER_CAVE_1, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 18, 11, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermDarius, -1
	object_event 33,  5, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 3, TrainerSwimmermMason, -1
	object_event 46, 11, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfBriar, -1
