	object_const_def
	const GREEN_SEA_POKE_BALL1

GreenSea_MapScripts:
	def_scene_scripts

	def_callbacks

GreenSeaMysticWater:
	itemball MYSTIC_WATER

TrainerSwimmermAdam:
	trainer SWIMMERM, ADAM, EVENT_BEAT_SWIMMER_ADAM, SwimmermAdamSeenText, SwimmermAdamBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermAdamAfterBattleText
	waitbutton
	closetext
	end


TrainerSwimmerfLydia:
	trainer SWIMMERF, LYDIA, EVENT_BEAT_SWIMMER_LYDIA, SwimmerfLydiaSeenText, SwimmerfLydiaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfLydiaAfterBattleText
	waitbutton
	closetext
	end


TrainerSwimmerfMargot:
	trainer SWIMMERF, MARGOT, EVENT_BEAT_SWIMMER_MARGOT, SwimmerfMargotSeenText, SwimmerfMargotBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfMargotAfterBattleText
	waitbutton
	closetext
	end

SwimmermAdamSeenText:
	text "You heading to"
	line "MOSS ISLE?"

	para "I'm looking for"
	line "someone special!"
	done

SwimmermAdamBeatenText:
	text "Not my finest"
	line "performance..."
	done

SwimmermAdamAfterBattleText:
	text "They say AGATHA"
	line "was last seen on"
	cont "MOSS ISLE."

	para "A former ELITE"
	line "FOUR member!"

	para "Imagine facing"
	line "someone like her!"
	done

SwimmerfLydiaSeenText:
	text "Heard the TANOBY"
	line "rumours? I came"
	cont "to investigate."
	done

SwimmerfLydiaBeatenText:
	text "No discoveries"
	line "this time..."
	done

SwimmerfLydiaAfterBattleText:
	text "I searched MOSS"
	line "FOREST and CAVE."

	para "Not a trace of"
	line "TANOBY culture."

	para "Perhaps the ruins"
	line "are just a story."
	done

SwimmerfMargotSeenText:
	text "What a dull day"
	line "trip that was!"

	para "I want CITRINE"
	line "CITY again."
	done

SwimmerfMargotBeatenText:
	text "How terribly"
	line "inconvenient!"
	done

SwimmerfMargotAfterBattleText:
	text "MOSS ISLE was"
	line "rather dull."

	para "A sleepy village"
	line "and gloomy woods."

	para "Not quite the"
	line "holiday I wanted!"
	done

GreenSea_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  6, 14, CITRINE_GREEN_GATE, 3
	warp_event  6, 15, CITRINE_GREEN_GATE, 4
	warp_event 47,  5, MOSS_GREEN_GATE, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event 36,  8, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermAdam, -1
	object_event 31, 13, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfLydia, -1
	object_event 18, 11, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfMargot, -1
	object_event 43,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, GreenSeaMysticWater, EVENT_ITEM_GREEN_SEA
