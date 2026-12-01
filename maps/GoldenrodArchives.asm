	object_const_def
	const GoldenrodArchives_GHOST_KIKYO
	const GoldenrodArchives_GHOST_VERONICA
	const GoldenrodArchives_GHOST_ERICK
	const GoldenrodArchives_GHOST_ANDY
	const GoldenrodArchives_GHOST_TYLER


GoldenrodArchives_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerKimonoGirlKikyoGhost:
	trainer KIMONO_GIRL, KIKYO, EVENT_BEAT_KIMONO_GIRL_KIKYO, KimonoGirlKikyoGhostSeenText, KimonoGirlKikyoGhostBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlKikyoGhostAfterBattleText
	setevent EVENT_GHOST_KIKYO
	waitbutton
	closetext
	end

TrainerBeautyVeronicaGhost:
	trainer BEAUTY, VERONICA, EVENT_BEAT_BEAUTY_VERONICA, BeautyVeronicaGhostSeenText, BeautyVeronicaGhostBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyVeronicaGhostAfterBattleText
	setevent EVENT_GHOST_VERONICA
	waitbutton
	closetext
	end

TrainerCooltrainermErickGhostGhost:
	trainer COOLTRAINERM, ERICK, EVENT_BEAT_COOLTRAINERM_ERICK, CooltrainermErickGhostGhostSeenText, CooltrainermErickGhostGhostBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermErickGhostGhostAfterBattleText
	setevent EVENT_GHOST_ERICK
	waitbutton
	closetext
	end

TrainerCooltrainermAndyGhostGhost:
	trainer COOLTRAINERM, ANDY, EVENT_BEAT_COOLTRAINERM_ANDY, CooltrainermAndyGhostGhostSeenText, CooltrainermAndyGhostGhostBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermAndyGhostGhostAfterBattleText
	setevent EVENT_GHOST_ANDY
	waitbutton
	closetext
	end

TrainerCooltrainermTylerGhostGhost:
	trainer COOLTRAINERM, TYLER, EVENT_BEAT_COOLTRAINERM_TYLER, CooltrainermTylerGhostGhostSeenText, CooltrainermTylerGhostGhostBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermTylerGhostGhostAfterBattleText
	setevent EVENT_GHOST_TYLER
	waitbutton
	closetext
	end

CooltrainermTylerGhostGhostSeenText:
	text "After all these"
	line "years. It's finally"
	cont "come to this."

	para "RED's Army."
	line "Blood for blood."

	para "When will it stop?"
	done

CooltrainermTylerGhostGhostBeatenText:
	text "My death will be"
	line "worthwhile, if my"

	para "son can know a"
	line "world without war."
	done

CooltrainermTylerGhostGhostAfterBattleText:
	text "My father was a"
	line "young man, when"
	cont "the war began."

	para "He watched them"
	line "burn the BRASS"
	cont "TOWER."

	para "I wanted to be"
	line "a healer."

	para "Ashes to ashes."
	line "It's the only world"
	cont "I've ever known."

	para "It's the world I"
	line "brought my son"
	cont "into."

	para "It was bad enough"
	line "that my wife died"
	
	para "due to complic-"
	line "ations with the"
	cont "birth."

	para "I want my son to"
	line "know more than"

	para "the violence and"
	line "anger of the war."

	para "Please tell him"
	line "I love him."
	done

CooltrainermAndyGhostGhostSeenText:
	text "JACKSON! Hurry!"
	line "The window is low"
	cont "enough!"

	para "You can jump."
	line "get out son!"

	para "Save yourself!"
	done

CooltrainermAndyGhostGhostBeatenText:
	text "He escaped. I knew"
	line "He escaped."

	para "Thank you FOREST"
	line "PROTECTOR for"
	cont "watching over my"
	cont "boy!"
	done

CooltrainermAndyGhostGhostAfterBattleText:
	text "If you meet our"
	line "boy, tell him we're"
	cont "so proud of him."

	para "Such a resourceful"
	line "kid."

	para "His Mom and I, we"
	line "did some terrible"
	cont "things in the war."

	para "We only want"
	line "better for him."

	para "Rather than a path"
	line "of vengeance."

	para "But we know our"
	line "boy please talk"
	cont "to him."

	para "Tell him not to"
	line "make our mistakes!"
	done


CooltrainermErickGhostGhostSeenText:
	text "NO! Please! I don't"
	line "want to die!"
	done

CooltrainermErickGhostGhostBeatenText:
	text "No.. No.. Forest"
	line "Protector, save me"
	cont "Please!"
	done

CooltrainermErickGhostGhostAfterBattleText:
	text "My... my family."
	line "I have a little"
	cont "sister, and a"
	cont "father."

	para "Do you know if..."
	line "they survived the"
	cont "war?"

	para "Please tell them"
	line "I was brave."

	para "I won't be able to"
	line "rest, if they know"
	cont "I was a coward."

	para "If they're still"
	line "alive, you might"

	para "find them in my"
	line "uncle's old house"
	cont "in OLIVINE."

	para "please. Tell them"
	line "I did my best."

	para "Tell them, I love"
	cont "them."
	done

BeautyVeronicaGhostSeenText:
	text "JACKSON! Where is"
	cont "JACKSON!?"
	done

BeautyVeronicaGhostBeatenText:
	text "Did he get out?"
	line "Please, Forest"
	cont "Protector!"

	para "Tell me he got"
	line "out!"
	done

BeautyVeronicaGhostAfterBattleText:
	text "Our JACKSON is a"
	line "smart boy. If he"

	para "got out, he would"
	line "have gone to stay"

	para "with my sister, in"
	line "VIOLET CITY."

	para "She'd make sure he"
	line "kept up with his"
	cont "schooling."

	para "If you see our"
	line "JACKSON, tell him"

	para "that Mom and Dad"
	line "love him so much."

	para "Tell him, that we"
	line "want him to live a"
	cont "full & happy life."
	done

KimonoGirlKikyoGhostSeenText:
	text "Fire! The building"
	line "is burning!"

	para "There are children"
	line "in here. Someone"
	cont "save us!"
	done 

KimonoGirlKikyoGhostBeatenText:
	text "The fire has been"
	line "extinguished."
	done

KimonoGirlKikyoGhostAfterBattleText:
	text "I had a sister."
	line "She lived in"
	cont "ECRUTEAK."

	para "We hoped she would"
	line "become a dancer"
	cont "like our mom."

	para "..."
	line "..."

	para "You've met her?"
	line "I'm glad to hear"

	para "she became one of"
	line "the Kimono Girls."

	para "Tell her..."
	line "Tell her, I'm"
	cont "proud of her."
	done

GoldenrodArchives_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  2, GOLDENROD_UNDERGROUND_WAREHOUSE, 3
	warp_event 17, 15, GOLDENROD_ARCHIVES_BF2, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 10, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerKimonoGirlKikyoGhost, EVENT_GOT_BRIGHTPOWDER
	object_event 14,  1, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerBeautyVeronicaGhost, EVENT_GOT_LIGHT_BALL_VIOLET_CITY
	object_event  2, 11, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerCooltrainermErickGhostGhost, EVENT_GOT_ITEMFINDER
	object_event 15,  1, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerCooltrainermAndyGhostGhost, EVENT_GOT_LIGHT_BALL_VIOLET_CITY
	object_event 13,  8, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerCooltrainermTylerGhostGhost, EVENT_GOT_LUCKY_EGG_ECRUTEAK
