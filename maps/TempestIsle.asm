	object_const_def
	const TEMPESTISLE_ZAPDOS
	const TEMPESTISLE_YELLOW_ORB
	const TEMPESTISLE_FRUITTREE2
	const TEMPESTISLE_FRUITTREE1
	const TEMPESTISLE_COOLTRAINER_CECELIA
	const TEMPESTISLE_COOLTRAINER_OPHELIA
	const TEMPESTISLE_BEAUTY_NATALIE
	const TEMPESTISLE_BEAUTY_PEARL
	const TEMPESTISLE_ARCHEOLOGIST_GEOFF
	const TEMPESTISLE_ARCHEOLOGIST_LEWIS
	const TEMPESTISLE_HIKER_NIGEL
	const TEMPESTISLE_HIKER_GRAHAM
	const TEMPESTISLE_HIKER_CEDERIC
	const TEMPESTISLE_GREEN1

TempestIsle_MapScripts:
	def_scene_scripts

	def_callbacks

TempestZapdosScript:
	opentext
	writetext TempestZapdosText
	cry ZAPDOS
	pause 15
	closetext
	setevent EVENT_TEMPEST_ZAPDOS
	loadwildmon ZAPDOS, 40
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCESHINY
	startbattle
	clearevent EVENT_TEMPEST_YELLOW_ORB
	disappear TEMPESTISLE_ZAPDOS
	appear TEMPESTISLE_YELLOW_ORB
	reloadmapafterbattle
	end

TempestIsleHiddenThunderbolt:
	hiddenitem TM_THUNDERBOLT, EVENT_HIDDENITEM_TEMPESTISLE_1

TempestIsleHiddenLeftovers:
	hiddenitem LEFTOVERS, EVENT_HIDDENITEM_TEMPESTISLE_2

TempestIsleHiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_HIDDENITEM_TEMPESTISLE_3

TempestIsleHiddenMasterBall:
	hiddenitem MASTER_BALL, EVENT_HIDDENITEM_TEMPESTISLE_4

TempestIsleHiddenDragonScale:
	hiddenitem DRAGON_SCALE, EVENT_HIDDENITEM_TEMPESTISLE_5

TempestIsleHiddenTempestBall:
	hiddenitem TEMPEST_BALL, EVENT_HIDDENITEM_TEMPESTISLE_6

TempestYellowOrbScript:
	itemball ELECTRIC_ORB

TempestIsleTree1:
	fruittree FRUITTREE_TEMPEST_ISLE1

TempestIsleTree2:
	fruittree FRUITTREE_TEMPEST_ISLE2

TrainerTempestCecelia:
	trainer COOLTRAINERF, CECELIA, EVENT_BEAT_COOLTRAINERF_CECELIA, TempestCeceliaSeenText, TempestCeceliaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestCeceliaAfterBattleText
	waitbutton
	closetext
	end


TrainerTempestOphelia:
	trainer COOLTRAINERF, OPHELIA, EVENT_BEAT_COOLTRAINERF_OPHELIA, TempestOpheliaSeenText, TempestOpheliaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestOpheliaAfterBattleText
	waitbutton
	closetext
	end

TrainerTempestNatalie:
	trainer BEAUTY, NATALIE, EVENT_BEAT_BEAUTY_NATALIE, TempestNatalieSeenText, TempestNatalieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestNatalieAfterBattleText
	waitbutton
	closetext
	end

TrainerTempestPearl:
	trainer BEAUTY, PEARL1, EVENT_BEAT_BEAUTY_PEARL, TempestPearlSeenText, TempestPearlBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestPearlAfterBattleText
	waitbutton
	closetext
	end

TrainerTempestGeoff:
	trainer ARCHAEOLOGIST, GEOFF, EVENT_BEAT_ARCHEOLOGIST_GEOFF, TempestGeoffSeenText, TempestGeoffBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestGeoffAfterBattleText
	waitbutton
	closetext
	end

TrainerTempestLewis:
	trainer ARCHAEOLOGIST, LEWIS, EVENT_BEAT_ARCHEOLOGIST_LEWIS, TempestLewisSeenText, TempestLewisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestLewisAfterBattleText
	waitbutton
	closetext
	end

TrainerTempestNigel:
	trainer HIKER, NIGEL, EVENT_BEAT_HIKER_NIGEL, TempestNigelSeenText, TempestNigelBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestNigelAfterBattleText
	waitbutton
	closetext
	end

TrainerTempestGraham:
	trainer HIKER, GRAHAM, EVENT_BEAT_HIKER_GRAHAM, TempestGrahamSeenText, TempestGrahamBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestGrahamAfterBattleText
	waitbutton
	closetext
	end

TrainerTempestCederic:
	trainer HIKER, CEDERIC, EVENT_BEAT_HIKER_CEDERIC, TempestCedericSeenText, TempestCedericBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestCedericAfterBattleText
	waitbutton
	closetext
	end

TrainerTempestGreen:
	trainer GREEN, GREEN1, EVENT_BEAT_TEMPEST_GREEN, TempestGreenSeenText, TempestGreenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TempestGreenAfterBattleText
	waitbutton
	closetext
	end

TempestCeceliaSeenText:
	text "Not many reach"
	line "this height."

	para "Let's see how"
	line "you handle it."
	done

TempestCeceliaBeatenText:
	text "A fine challenge!"
	done

TempestCeceliaAfterBattleText:
	text "I came to climb."
	line "Nothing more."

	para "I've heard tales"
	line "of ZAPDOS here."

	para "But chasing myths"
	line "is not my aim."

	para "There's a thrill"
	line "in earning each"
	cont "step upward."

	para "The war taught me"
	line "not to waste"
	cont "the ground beneath"
	cont "my feet."

	para "Out here, at least,"
	line "the only enemy"
	cont "is the mountain."
	done

TempestOpheliaSeenText:
	text "Keep your eyes"
	line "on the ridgeline."

	para "You may see"
	line "something rare."
	done

TempestOpheliaBeatenText:
	text "It slipped away..."
	done

TempestOpheliaAfterBattleText:
	text "Zapdos nests"
	line "somewhere above."

	para "I have tracked"
	line "its storms for"
	cont "three long days."

	para "The leaves here"
	line "are a fine prize,"
	cont "but not my quarry."
	done


TempestNatalieSeenText:
	text "These leaves are"
	line "simply exquisite."

	para "Perhaps you have"
	line "some of your own?"
	done

TempestNatalieBeatenText:
	text "Oh, how dreadful!"
	done

TempestNatalieAfterBattleText:
	text "Gold and silver,"
	line "growing wild!"

	para "AHAHA and they"
	line "say money can't"
	cont "grow on trees!"

	para "I hear there's a"
	line "FLORIST out in"

	para "CITRINE CITY who"
	line "is trading for"
	cont "RARE CANDY!"

	para "..."
	line "..."

	para "No, for real." 
	line "My #MON could"

	para "use a boost after"
	line "that battle." 
	done

TempestPearlSeenText:
	text "A rare sight,"
	line "isn't it?"

	para "This island has"
	line "such treasures."
	done

TempestPearlBeatenText:
	text "How unfortunate!"
	done

TempestPearlAfterBattleText:
	text "My family is from"
	line "CINNABAR ISLAND."

	para "..."
	line "..."

	para "That's kind of"
	line "you to say. Some"

	para "days are harder"
	line "than others." 

	para "If I keep moving"
	line "keep living... it"
	cont "helps." 

	para "Growing up my bro"
	line "told stories about"

	para "the summit of"
	line "TEMPEST ISLE. I"

	para "want to make it"
	line "for him."
	done

TempestGeoffSeenText:
	text "Careful where"
	line "you tread."

	para "These stones are"
	line "older than Kanto."
	done

TempestGeoffBeatenText:
	text "A setback for me."
	done

TempestGeoffAfterBattleText:
	text "Tanoby marks"
	line "are not random."

	para "Their pattern"
	line "tracks the stars."

	para "Lewis thinks"
	line "they mark graves."

	para "I think they"
	line "mark a road."

	para "We have found"
	line "only its edge."
	done


TempestLewisSeenText:
	text "You look like"
	line "a curious sort."

	para "Do you hear it?"
	done

TempestLewisBeatenText:
	text "The stones keep"
	line "their secrets."
	done

TempestLewisAfterBattleText:
	text "Geoff reads"
	line "these as a map."

	para "I hear a warning"
	line "in their shape."

	para "Tanoby folk"
	line "built for more"
	cont "than the living."

	para "Their dead were"
	line "not left alone."

	para "What we did out"
	line "at TANOBY..."

	para "..."
	line "..."

	para "I wish I could"
	line "say more."
	done



TempestNigelSeenText:
	text "A steep climb"
	line "keeps you fit."

	para "Let's test those"
	line "legs of yours!"
	done

TempestNigelBeatenText:
	text "You have good"
	line "legs on you."
	done

TempestNigelAfterBattleText:
	text "I came for the"
	line "silver leaves."

	para "They grow near"
	line "the upper paths."

	para "Citrine pays"
	line "well for them."
	done

TempestGrahamSeenText:
	text "No easy path"
	line "up this peak."

	para "Let's see if"
	line "you can climb!"
	done

TempestGrahamBeatenText:
	text "Strong arms."
	line "Steady feet."
	done

TempestGrahamAfterBattleText:
	text "I climbed worse"
	line "in the war."

	para "But this mountain"
	line "fights fair."

	para "No orders, no"
	line "shells overhead."

	para "Just stone and"
	line "weather."

	para "I may stay"
	line "another week."

	para "There's always"
	line "one more ledge."
	done


TempestCedericSeenText:
	text "Keep your voice"
	line "low out here."

	para "The birds spook"
	line "easily."
	done

TempestCedericBeatenText:
	text "You move quietly."
	done

TempestCedericAfterBattleText:
	text "I study the"
	line "island's birds."

	para "Some nest in"
	line "the sea cliffs."

	para "Others follow"
	line "the warm winds."

	para "Gold leaves"
	line "draw odd moths."

	para "Silver leaves"
	line "draw none."

	para "I saw a flash"
	line "above the peak."

	para "Could be Zapdos."
	line "Could be sun."
	done


TempestGreenSeenText:
	text "So, you made"
	line "it up here."

	para "Impressive."

	para "Let's see what"
	line "you can really do."
	done

TempestGreenBeatenText:
	text "Not bad at all."
	line "I expected more."
	done

TempestGreenAfterBattleText:
	text "This island is"
	line "a fine test."

	para "The paths punish"
	line "careless steps."

	para "I like places"
	line "that demand"
	cont "a little thought."

	para "Strength is easy."
	line "Thinking takes"
	cont "more practice."

	para "I learned that"
	line "long before"
	cont "the war ended."

	para "People often"
	line "mistake power"
	cont "for mastery."

	para "They are not"
	line "the same thing."

	para "We'll meet again."
	line "Count on it."
	done


TempestZapdosText:
	text "Ka  riii!"
	done


TempestIsle_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 42, 37, TEMPEST_ISLE_CAVE1, 2
	warp_event 40, 27, TEMPEST_ISLE_CAVE1, 3
	warp_event 30, 31, TEMPEST_ISLE_CAVE2, 1
	warp_event 38, 11, TEMPEST_ISLE_CAVE2, 2
	warp_event 26, 21, TEMPEST_ISLE_CAVE3, 1
	warp_event 16, 23, TEMPEST_ISLE_CAVE3, 2
	warp_event  8,  5, TEMPEST_ISLE_CAVE3, 3
	warp_event 44, 15, TEMPEST_ISLE_CAVE4, 1
	warp_event 36, 17, TEMPEST_ISLE_CAVE4, 2

	def_coord_events

	def_bg_events
	bg_event 50, 28, BGEVENT_ITEM, TempestIsleHiddenThunderbolt
	bg_event 46, 39, BGEVENT_ITEM, TempestIsleHiddenLeftovers
	bg_event 42, 12, BGEVENT_ITEM, TempestIsleHiddenRareCandy
	bg_event 37,  6, BGEVENT_ITEM, TempestIsleHiddenMasterBall
	bg_event 11, 28, BGEVENT_ITEM, TempestIsleHiddenDragonScale
	bg_event 30, 49, BGEVENT_ITEM, TempestIsleHiddenTempestBall

	def_object_events
	object_event 29,  6, SPRITE_ZAPDOS, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 0, TempestZapdosScript, EVENT_TEMPEST_ZAPDOS
	object_event 29,  6, SPRITE_ORB, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_ITEMBALL, 0, TempestYellowOrbScript, EVENT_TEMPEST_YELLOW_ORB
	object_event 13, 25, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 0, TempestIsleTree2, -1
	object_event 40, 24, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, TempestIsleTree1, -1
	object_event 36, 22, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerTempestCecelia, -1
	object_event 30, 13, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 5, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTempestOphelia, -1
	object_event 42, 20, SPRITE_BEAUTY, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 3, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerTempestNatalie, -1
	object_event 30, 27, SPRITE_BEAUTY, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerTempestPearl, -1
	object_event 26, 17, SPRITE_VET_M, SPRITEMOVEDATA_WANDER, 4, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerTempestGeoff, -1
	object_event 43, 30, SPRITE_VET_M, SPRITEMOVEDATA_WANDER, 3, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerTempestLewis, -1
	object_event 30, 35, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 3, 3, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerTempestNigel, -1
	object_event 17, 27, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerTempestGraham, -1
	object_event 29, 43, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 5, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerTempestCederic, -1
	object_event 16, 19, SPRITE_GREEN_T, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerTempestGreen, -1

