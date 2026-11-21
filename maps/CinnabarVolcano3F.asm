	object_const_def
	const VOLCANO3_B
	const VOLCANO3_F
	const VOLCANO3_C
	const VOLCANO3_V

CinnabarVolcano3F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerVolcanoQuincy:
	trainer BURGLAR, QUINCY, EVENT_BEAT_BURGULAR_QUINCY, VolcanoQuincySeenText, VolcanoQuincyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoQuincyAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoDan:
	trainer FIREBREATHER, DAN, EVENT_BEAT_FIREBREATHER_DAN, VolcanoDanSeenText, VolcanoDanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoDanAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoAbby:
	trainer COOLTRAINERF, ABBY, EVENT_BEAT_COOLTRAINERF_ABBY, VolcanoAbbySeenText, VolcanoAbbyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoAbbyAfterBattleText
	waitbutton
	closetext
	end


TrainerVolcanoLeona:
	trainer VET_F, LEONA, EVENT_BEAT_VETF_LEONA, VolcanoLeonaSeenText, VolcanoLeonaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VolcanoLeonaAfterBattleText
	waitbutton
	closetext
	end

VolcanoQuincySeenText:
	text "Not another"
	line "treasure hunter!"

	para "I've come too"
	line "far to share."

	para "Now, get lost!"
	done

VolcanoQuincyBeatenText:
	text "Damn it all!"
	done

VolcanoQuincyAfterBattleText:
	text "There's a vault"
	line "somewhere below."

	para "I heard it held"
	line "pre-war goods."

	para "The others gave"
	line "up searching."

	para "Not me."

	para "I've spent too"
	line "much time here"
	cont "to leave empty."
	done


VolcanoDanSeenText:
	text "Ha! Another"
	line "visitor!"

	para "Come on in!"

	para "There's nothing"
	line "left to lose!"
	done

VolcanoDanBeatenText:
	text "Well, that was"
	line "a good run!"
	done

VolcanoDanAfterBattleText:
	text "I used to have"
	line "a wife and kid."

	para "Lost them both"
	line "after the war."

	para "I don't have"
	line "much left now."

	para "So I thought"
	line "I'd try my luck"
	cont "somewhere wild."

	para "Could be worse."
	done


VolcanoAbbySeenText:
	text "I've come all"
	line "this way for"
	cont "one reason."

	para "I want to see"
	line "Moltres."

	para "Don't make me"
	line "wait any longer!"
	done

VolcanoAbbyBeatenText:
	text "So close..."
	done

VolcanoAbbyAfterBattleText:
	text "I've studied"
	line "every account."

	para "Moltres appears"
	line "when the flames"
	cont "grow brightest."

	para "I know it's"
	line "somewhere here."

	para "I won't leave"
	line "without seeing"
	cont "it for myself."
	done


VolcanoLeonaSeenText:
	text "This is as far"
	line "as I can go."

	para "I was hoping"
	line "to find answers."

	para "Perhaps you can"
	line "give me one."
	done

VolcanoLeonaBeatenText:
	text "I see. Thank you."
	done

VolcanoLeonaAfterBattleText:
	text "My unit was"
	line "ordered to leave."

	para "We left wounded"
	line "behind us."

	para "I heard some"
	line "were still alive."

	para "I came back"
	line "to find them."

	para "I know it's"
	line "too late."

	para "I had to try."
	done

CinnabarVolcano3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 35, 11, CINNABAR_VOLCANO_2F, 4
	warp_event  9, 11, CINNABAR_VOLCANO_2F, 5
	warp_event 22, 29, CINNABAR_VOLCANO_2F, 6
	warp_event 17, 19, CINNABAR_VOLCANO_SUMMIT, 1
	warp_event 14, 23, CINNABAR_VOLCANO_2F, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 35, 14, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerVolcanoQuincy, -1
	object_event 23,  5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 4, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerVolcanoDan, -1
	object_event 28, 29, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerVolcanoAbby, -1
	object_event  9, 17, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_TRAINER, 2, TrainerVolcanoLeona, -1
