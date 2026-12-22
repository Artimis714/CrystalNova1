	object_const_def
	const TEMPEST3_ORIN
	const TEMPEST3_JETT
	const TEMPEST3_ELARA
	const TEMPEST3_MARA
	const TEMPEST3_IONE
	const TEMPEST3_PETRA
	const TISLECAVE3_POKE_BALL1
	const TISLECAVE3_POKE_BALL2
	const TISLECAVE3_POKE_BALL3
	const TISLECAVE3_POKE_BALL4
	const TISLECAVE3_POKE_BALL5
	const TISLECAVE3_POKE_BALL6

TempestIsleCave3_MapScripts:
	def_scene_scripts

	def_callbacks

TIsleCave3MaxPotion:
	itemball MAX_POTION

TIsleCave3PPUp:
	itemball PP_UP

TIsleCave3Thunderstone:
	itemball THUNDERSTONE

TIsleCave3Protein:
	itemball PROTEIN

TIsleCave3MaxEther:
	itemball MAX_ETHER

TIsleCave3Nugget:
	itemball NUGGET

TrainerArchaeologistPetra:
	trainer ARCHAEOLOGIST, PETRA, EVENT_BEAT_ARCHAEOLOGIST_PETRA, ArchaeologistPetraSeenText, ArchaeologistPetraBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ArchaeologistPetraAfterBattleText
	waitbutton
	closetext
	end

TrainerMediumIone:
	trainer MEDIUM, IONE, EVENT_BEAT_MEDIUM_IONE, MediumIoneSeenText, MediumIoneBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumIoneAfterBattleText
	waitbutton
	closetext
	end

TrainerVetfMara:
	trainer VET_F, MARA, EVENT_BEAT_VET_MARA, VetfMaraSeenText, VetfMaraBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VetfMaraAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerFElara:
	trainer COOLTRAINERF, ELARA, EVENT_BEAT_COOLTRAINER_ELARA, CooltrainerFElaraSeenText, CooltrainerFElaraBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerFElaraAfterBattleText
	waitbutton
	closetext
	end

TrainerGuitaristJett:
	trainer GUITARIST, JETT, EVENT_BEAT_GUITARIST_JETT, GuitaristJettSeenText, GuitaristJettBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GuitaristJettAfterBattleText
	waitbutton
	closetext
	end

TrainerScientistOrin:
	trainer SCIENTIST, ORIN, EVENT_BEAT_SCIENTIST_ORIN, ScientistOrinSeenText, ScientistOrinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ScientistOrinAfterBattleText
	waitbutton
	closetext
	end

ScientistOrinSeenText:
	text "Remarkable!"

	para "The electrical"
	line "activity here"
	cont "is incredible!"

	para "Now, leave me to"
	line "my research!"
	done

ScientistOrinBeatenText:
	text "Fascinating!"
	done

ScientistOrinAfterBattleText:
	text "The island's"
	line "electrical fields"
	cont "are extraordinary."

	para "I suspect the"
	line "weather plays a"
	cont "major role."

	para "Some readings"
	line "are strongest"
	cont "near the pits."

	para "I wonder if the"
	line "Zapdos rumours"
	cont "have any truth."
	done

GuitaristJettSeenText:
	text "This place has"
	line "some serious"
	cont "atmosphere!"

	para "Let's rock!"
	done

GuitaristJettBeatenText:
	text "That was a"
	line "bad note!"
	done

GuitaristJettAfterBattleText:
	text "I've been walking"
	line "this maze for"
	cont "what feels like"
	cont "forever."

	para "Every path looks"
	line "the same."

	para "And those pits!"

	para "I swear this"
	line "place is designed"
	cont "to drive people"
	cont "crazy!"
	done

CooltrainerFElaraSeenText:
	text "Another challenger?"

	para "I've had enough"
	line "of this maze."

	para "At least a battle"
	line "is something"
	cont "different!"
	done

CooltrainerFElaraBeatenText:
	text "Unbelievable!"
	done

CooltrainerFElaraAfterBattleText:
	text "I've been here"
	line "for hours."

	para "I found what"
	line "looked like the"
	cont "right path."

	para "Then the floor"
	line "gave way beneath"
	cont "my feet!"

	para "I barely escaped"
	line "the waterfall"
	cont "the last time."
	done

VetfMaraSeenText:
	text "Don't get careless."

	para "I've seen plenty"
	line "of trainers fall"
	cont "for these traps."
	done

VetfMaraBeatenText:
	text "A fine battle."
	done

VetfMaraAfterBattleText:
	text "I've travelled"
	line "across the SEVII"
	cont "ISLANDS."

	para "This cave system"
	line "is among the"
	cont "worst I've seen."

	para "The paths twist"
	line "back on themselves."

	para "And the pits are"
	line "far too easy to"
	cont "mistake for safe"
	cont "ground."

	para "Take your time."
	done

MediumIoneSeenText:
	text "The spirits here"
	line "are restless."

	para "This island holds"
	line "many secrets."
	done

MediumIoneBeatenText:
	text "I see..."
	done

MediumIoneAfterBattleText:
	text "There is a strange"
	line "presence above."

	para "I have heard"
	line "whispers of a"
	cont "great bird."

	para "They say it rides"
	line "the storms."

	para "Perhaps it is"
	line "only a legend."

	para "But this island"
	line "feels different."
	done

ArchaeologistPetraSeenText:
	text "These caves may"
	line "be older than"
	cont "the settlements."

	para "I won't let you"
	line "interrupt my work!"
	done

ArchaeologistPetraBeatenText:
	text "A setback..."
	done

ArchaeologistPetraAfterBattleText:
	text "I've found traces"
	line "of old carvings."

	para "Some depict a"
	line "bird surrounded"
	cont "by lightning."

	para "Others show a"
	line "leaf-like symbol."

	para "I suspect these"
	line "caves were once"
	cont "important to the"
	cont "island's people."

	para "I need more time"
	line "to investigate."
	done

TempestIsleCave3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 41, 41, TEMPEST_ISLE, 5
	warp_event 21, 41, TEMPEST_ISLE, 6
	warp_event  3, 41, TEMPEST_ISLE, 7
	warp_event 32, 27, TEMPEST_ISLE_CAVE1, 5
	warp_event 28, 37, TEMPEST_ISLE_CAVE2, 4
	warp_event 14, 37, TEMPEST_ISLE_CAVE2, 4
	warp_event 10, 31, TEMPEST_ISLE_CAVE2, 4
	warp_event  2, 31, TEMPEST_ISLE_CAVE2, 4
	warp_event 14, 21, TEMPEST_ISLE_CAVE2, 4
	warp_event 26,  5, TEMPEST_ISLE_CAVE2, 4
	warp_event 28,  3, TEMPEST_ISLE_CAVE2, 4
	warp_event 40,  9, TEMPEST_ISLE_CAVE2, 4
	warp_event  2, 37, TEMPEST_ISLE_CAVE2, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 21,  6, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 3, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 3, TrainerScientistOrin, -1
	object_event  4,  4, SPRITE_ROCKER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 2, TrainerGuitaristJett, -1
	object_event  8, 35, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerCooltrainerFElara, -1
	object_event 39, 24, SPRITE_VET_F, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 5, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerVetfMara, -1
	object_event 32, 11, SPRITE_GRANNY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 2, TrainerMediumIone, -1
	object_event 21, 18, SPRITE_VET_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerArchaeologistPetra, -1
	object_event  5, 30, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave3MaxPotion, EVENT_ITEM_TISLECAVE3_1
	object_event 27,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave3PPUp, EVENT_ITEM_TISLECAVE3_2
	object_event 15, 36, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave3Thunderstone, EVENT_ITEM_TISLECAVE3_3
	object_event 29,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave3Protein, EVENT_ITEM_TISLECAVE3_4
	object_event 37,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave3MaxEther, EVENT_ITEM_TISLECAVE3_5
	object_event 14, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TIsleCave3Nugget, EVENT_ITEM_TISLECAVE3_6
