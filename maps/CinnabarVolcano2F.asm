	object_const_def
	const VOLCANO2_B
	const VOLCANO2_F
	const VOLCANO2_C
	const VOLCANO2_V
	const VOLCANO2_POKE_BALL1
	const VOLCANO2_POKE_BALL2
	const VOLCANO2_POKE_BALL3
	const VOLCANO2_POKE_BALL4
	const VOLCANO2_POKE_BALL5

CinnabarVolcano2F_MapScripts:
	def_scene_scripts

	def_callbacks

Volcano2MaxPotion:
	itemball MAX_POTION

Volcano2Nugget:
	itemball NUGGET

Volcano2Protein:
	itemball PROTEIN

Volcano2Elixer:
	itemball ELIXER

Volcano2Charcoal:
	itemball CHARCOAL

TrainerVolcanoFelix:
	trainer BURGLAR, FELIX, EVENT_BEAT_BURGULAR_FELIX, VolcanoFelixSeenText, VolcanoFelixBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoFelixAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoCane:
	trainer FIREBREATHER, CANE, EVENT_BEAT_FIREBREATHER_CANE, VolcanoCaneSeenText, VolcanoCaneBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoCaneAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoBianca:
	trainer COOLTRAINERF, BIANCA, EVENT_BEAT_COOLTRAINERF_BIANCA, VolcanoBiancaSeenText, VolcanoBiancaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoBiancaAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoYvett:
	trainer VET_F, YVETT, EVENT_BEAT_VETF_YVETT, VolcanoYvettSeenText, VolcanoYvettBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoYvettAfterBattleText
	waitbutton
	closetext
	end

VolcanoFelixSeenText:
	text "Looking for"
	line "something?"

	para "I'm looking for"
	line "the truth."

	para "But I won't let"
	line "you get in my"
	cont "way."
	done

VolcanoFelixBeatenText:
	text "Hmph. Not bad."
	done

VolcanoFelixAfterBattleText:
	text "They call this"
	line "a war crime."

	para "A terrible"
	line "accident."

	para "But I found"
	line "records here."

	para "Some orders"
	line "were issued"
	cont "before it fell."

	para "I think someone"
	line "wanted Cinnabar"
	cont "destroyed."

	para "The truth was"
	line "buried here."
	done


VolcanoCaneSeenText:
	text "How far does"
	line "this place go?"

	para "I've been lost"
	line "for hours now!"

	para "Fine! Let's"
	line "settle this!"
	done

VolcanoCaneBeatenText:
	text "Oh, come on!"
	done

VolcanoCaneAfterBattleText:
	text "I came here"
	line "for the heat."

	para "Thought it'd be"
	line "a great place"
	cont "to train."

	para "Didn't count on"
	line "all these turns."

	para "I'm starting to"
	line "hate this place."
	done


VolcanoBiancaSeenText:
	text "Careful where"
	line "you step."

	para "Some of these"
	line "rocks are all"
	cont "that's left."

	para "Now, let's see"
	line "how you battle."
	done

VolcanoBiancaBeatenText:
	text "You have my"
	line "respect."
	done

VolcanoBiancaAfterBattleText:
	text "My grandmother"
	line "was from Kanto."

	para "She spoke of"
	line "Cinnabar often."

	para "I never knew"
	line "the island."

	para "But she kept"
	line "a photograph."

	para "I wanted to see"
	line "where she grew up."

	para "I wish I'd come"
	line "before the war."
	done


VolcanoYvettSeenText:
	text "Stop a moment."

	para "I need to ask"
	line "you something."

	para "Have you seen"
	line "any old tags"
	cont "or badges here?"
	done

VolcanoYvettBeatenText:
	text "Another dead"
	line "end, then."
	done

VolcanoYvettAfterBattleText:
	text "My brother wore"
	line "a silver tag."

	para "He was stationed"
	line "near Cinnabar."

	para "I was told"
	line "he died here."

	para "They sent me"
	line "his uniform."

	para "But not his tag."

	para "I just want"
	line "to find it."
	done

CinnabarVolcano2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 31, 15, CINNABAR_VOLCANO_1F, 2
	warp_event  9, 33, CINNABAR_VOLCANO_1F, 3
	warp_event 31, 31, CINNABAR_VOLCANO_1F, 4
	warp_event 33,  5, CINNABAR_VOLCANO_3F, 1
	warp_event  7,  7, CINNABAR_VOLCANO_3F, 2
	warp_event 19, 29, CINNABAR_VOLCANO_3F, 3
	warp_event 19, 17, CINNABAR_VOLCANO_3F, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 22, 31, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerVolcanoFelix, -1
	object_event  8, 26, SPRITE_FIREBREATHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerVolcanoCane, -1
	object_event 33, 25, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 4, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerVolcanoBianca, -1
	object_event 22, 16, SPRITE_VET_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerVolcanoYvett, -1
	object_event 22,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano2MaxPotion, EVENT_ITEM_VOLCANO2_1
	object_event 28, 12, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano2Nugget, EVENT_ITEM_VOLCANO2_2
	object_event 15, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano2Protein, EVENT_ITEM_VOLCANO2_3
	object_event  4, 24, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano2Elixer, EVENT_ITEM_VOLCANO2_4
	object_event 28, 37, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano2Charcoal, EVENT_ITEM_VOLCANO2_5
