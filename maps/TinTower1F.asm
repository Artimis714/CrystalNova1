	object_const_def
	const TINTOWER1F_SUICUNE
	const TINTOWER1F_RAIKOU
	const TINTOWER1F_ENTEI
	const TINTOWER1F_EUSINE
	const TINTOWER1F_SAGE1
	const TINTOWER1F_SAGE2
	const TINTOWER1F_SAGE3
	const TINTOWER1F_SAGE4
	const TINTOWER1F_SAGE5
	const TINTOWER1F_SAGE6

TinTower1F_MapScripts:
	def_scene_scripts
	scene_script TinTower1FSuicuneBattleScene, SCENE_TINTOWER1F_SUICUNE_BATTLE
	scene_script TinTower1FNoopScene,          SCENE_TINTOWER1F_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, TinTower1FNPCsCallback
	callback MAPCALLBACK_TILES, TinTower1FStairsCallback

TinTower1FSuicuneBattleScene:
	sdefer TinTower1FSuicuneBattleScript
	end

TinTower1FNoopScene:
	end

TinTower1FNPCsCallback:
	checkevent EVENT_GOT_RAINBOW_WING
	iftrue .GotRainbowWing
	special BeastsCheck
	iffalse .FaceBeasts
	checkevent EVENT_FOUGHT_SUICUNE
	iftrue .FoughtSuicune
.GotRainbowWing:
	clearevent EVENT_TIN_TOWER_1F_WISE_TRIO_2
	setevent EVENT_TIN_TOWER_1F_WISE_TRIO_1
	checkevent EVENT_FOUGHT_HO_OH
	iffalse .Done
	appear TINTOWER1F_EUSINE
.Done:
	endcallback

.FaceBeasts:
	checkevent EVENT_FOUGHT_SUICUNE
	iftrue .FoughtSuicune
	appear TINTOWER1F_SUICUNE
	setval RAIKOU
	special MonCheck
	iftrue .NoRaikou
	appear TINTOWER1F_RAIKOU
	sjump .CheckEntei

.NoRaikou:
	disappear TINTOWER1F_RAIKOU
.CheckEntei:
	setval ENTEI
	special MonCheck
	iftrue .NoEntei
	appear TINTOWER1F_ENTEI
	sjump .BeastsDone

.NoEntei:
	disappear TINTOWER1F_ENTEI
.BeastsDone:
	endcallback

.FoughtSuicune:
	disappear TINTOWER1F_SUICUNE
	disappear TINTOWER1F_RAIKOU
	disappear TINTOWER1F_ENTEI
	clearevent EVENT_TIN_TOWER_1F_WISE_TRIO_1
	setevent EVENT_TIN_TOWER_1F_WISE_TRIO_2
	endcallback

TinTower1FStairsCallback:
	checkevent EVENT_SAGE_OPENS_TIN_TOWER_STAIRCASE
	iftrue .DontHideStairs
	changeblock 10, 2, $09 ; floor
.DontHideStairs:
	endcallback

TinTower1FSuicuneBattleScript:
	applymovement PLAYER, TinTower1FPlayerEntersMovement
	pause 15
	setval RAIKOU
	special MonCheck
	iftrue .Next1 ; if player caught Raikou, it doesn't appear in Tin Tower
	applymovement TINTOWER1F_RAIKOU, TinTower1FRaikouApproachesMovement
	turnobject PLAYER, LEFT
	cry RAIKOU
	pause 10
	playsound SFX_WARP_FROM
	applymovement TINTOWER1F_RAIKOU, TinTower1FRaikouLeavesMovement
	disappear TINTOWER1F_RAIKOU
	playsound SFX_EXIT_BUILDING
	waitsfx
.Next1:
	setval ENTEI
	special MonCheck
	iftrue .Next2 ; if player caught Entei, it doesn't appear in Tin Tower
	applymovement TINTOWER1F_ENTEI, TinTower1FEnteiApproachesMovement
	turnobject PLAYER, RIGHT
	cry ENTEI
	pause 10
	playsound SFX_WARP_FROM
	applymovement TINTOWER1F_ENTEI, TinTower1FEnteiLeavesMovement
	disappear TINTOWER1F_ENTEI
	playsound SFX_EXIT_BUILDING
	waitsfx
.Next2:
	turnobject PLAYER, UP
	pause 10
	applymovement PLAYER, TinTower1FPlayerBacksUpMovement
	applymovement TINTOWER1F_SUICUNE, TinTower1FSuicuneApproachesMovement
	cry SUICUNE
	pause 20
	loadwildmon SUICUNE, 50
	loadvar VAR_BATTLETYPE, BATTLETYPE_SUICUNE
	startbattle
	dontrestartmapmusic
	disappear TINTOWER1F_SUICUNE
	setevent EVENT_FOUGHT_SUICUNE
	setevent EVENT_SAW_SUICUNE_ON_ROUTE_42
	setmapscene ROUTE_42, SCENE_ROUTE42_NOOP
	setevent EVENT_SAW_SUICUNE_ON_ROUTE_36
	setmapscene ROUTE_36, SCENE_ROUTE36_NOOP
	setevent EVENT_SAW_SUICUNE_AT_CIANWOOD_CITY
	setmapscene CIANWOOD_CITY, SCENE_CIANWOODCITY_NOOP
	setscene SCENE_TINTOWER1F_NOOP
	clearevent EVENT_SET_WHEN_FOUGHT_HO_OH
	reloadmapafterbattle
	pause 20
	turnobject PLAYER, DOWN
	playmusic MUSIC_MYSTICALMAN_ENCOUNTER
	playsound SFX_ENTER_DOOR
	moveobject TINTOWER1F_EUSINE, 10, 15
	appear TINTOWER1F_EUSINE
	applymovement TINTOWER1F_EUSINE, TinTower1FEusineEntersMovement
	playsound SFX_ENTER_DOOR
	moveobject TINTOWER1F_SAGE1, 9, 15
	appear TINTOWER1F_SAGE1
	applymovement TINTOWER1F_SAGE1, TinTower1FSage1EntersMovement
	playsound SFX_ENTER_DOOR
	moveobject TINTOWER1F_SAGE2, 9, 15
	appear TINTOWER1F_SAGE2
	applymovement TINTOWER1F_SAGE2, TinTower1FSage2EntersMovement
	playsound SFX_ENTER_DOOR
	moveobject TINTOWER1F_SAGE3, 9, 15
	appear TINTOWER1F_SAGE3
	applymovement TINTOWER1F_SAGE3, TinTower1FSage3EntersMovement
	moveobject TINTOWER1F_SAGE1, 7, 13
	moveobject TINTOWER1F_SAGE2, 9, 13
	moveobject TINTOWER1F_SAGE3, 11, 13
	turnobject PLAYER, RIGHT
	opentext
	writetext TinTower1FEusineSuicuneText
	waitbutton
	closetext
	applymovement TINTOWER1F_EUSINE, TinTower1FEusineLeavesMovement
	playsound SFX_EXIT_BUILDING
	disappear TINTOWER1F_EUSINE
	waitsfx
	special FadeOutMusic
	pause 20
	playmapmusic
	end

TinTower1FSage1Script:
	jumptextfaceplayer TinTower1FSage1Text

TinTower1FSage2Script:
	jumptextfaceplayer TinTower1FSage2Text

TinTower1FSage3Script:
	jumptextfaceplayer TinTower1FSage3Text

TinTower1FSage4Script:
	checkevent EVENT_FOUGHT_HO_OH
	iftrue .FoughtHoOh
	jumptextfaceplayer TinTower1FSage4Text1

.FoughtHoOh:
	jumptextfaceplayer TinTower1FSage4Text2

TinTower1FSage5Script:
	faceplayer
	opentext
	checkevent EVENT_FOUGHT_HO_OH
	iftrue .FoughtHoOh
	checkevent EVENT_SAGE_OPENS_TIN_TOWER_STAIRCASE
	iftrue .GotRainbowWing
	writetext TinTower1FSage5Text1
	waitbutton
	closetext
	refreshscreen
	earthquake 72
	waitsfx
	playsound SFX_STRENGTH
	changeblock 10, 2, $20 ; stairs
	reloadmappart
	setevent EVENT_SAGE_OPENS_TIN_TOWER_STAIRCASE
	closetext
	opentext
.GotRainbowWing:
	writetext TinTower1FSage5Text2
	waitbutton
	closetext
	end

.FoughtHoOh:
	writetext TinTower1FSage5Text3
	waitbutton
	closetext
	end

TinTower1FSage6Script:
	checkevent EVENT_FOUGHT_HO_OH
	iftrue .FoughtHoOh
	jumptextfaceplayer TinTower1FSage6Text1

.FoughtHoOh:
	jumptextfaceplayer TinTower1FSage6Text2

TinTower1FEusine:
	jumptextfaceplayer TinTower1FEusineHoOhText

TinTower1FPlayerEntersMovement:
	slow_step UP
	slow_step UP
	slow_step UP
	slow_step UP
	step_end

TinTower1FRaikouApproachesMovement:
	set_sliding
	fast_jump_step DOWN
	remove_sliding
	step_end

TinTower1FRaikouLeavesMovement:
	set_sliding
	fast_jump_step DOWN
	fast_jump_step RIGHT
	fast_jump_step DOWN
	remove_sliding
	step_end

TinTower1FEnteiApproachesMovement:
	set_sliding
	fast_jump_step DOWN
	remove_sliding
	step_end

TinTower1FEnteiLeavesMovement:
	set_sliding
	fast_jump_step DOWN
	fast_jump_step LEFT
	fast_jump_step DOWN
	remove_sliding
	step_end

TinTower1FSuicuneApproachesMovement:
	set_sliding
	fast_jump_step DOWN
	remove_sliding
	step_end

TinTower1FPlayerBacksUpMovement:
	fix_facing
	big_step DOWN
	remove_fixed_facing
	step_end

TinTower1FEusineEntersMovement:
	step UP
	step UP
	step UP
	turn_head LEFT
	step_end

TinTower1FEusineLeavesMovement:
	step DOWN
	step DOWN
	step DOWN
	step_end

TinTower1FSage1EntersMovement:
	step UP
	step UP
	step LEFT
	step LEFT
	turn_head UP
	step_end

TinTower1FSage2EntersMovement:
	step UP
	step UP
	step_end

TinTower1FSage3EntersMovement:
	step UP
	step RIGHT
	step RIGHT
	step UP
	step_end

TinTower1FEusineSuicuneText:
	text "EUSINE: Awesome!"
	line "Too awesome, even!"

	para "Watching SUICUNE"
	line "battle was like"
	cont "a wet dream."

	para "..."
	line "..."

	para "Yes, yes, I'm a"
	line "creep. Whatever,"

	para "that battle will"
	line "sustain me for"
	cont "years!"

	para "Later, <PLAYER>!"
	done

TinTower1FEusineHoOhText:
	text "SUICUNE is one"
	line "thing... but no"
	cont "way! HO-OH!!!"

	para "I think I have a"
	line "new obsession."

	para "..."
	line "..."

	para "Of course, I'm"
	line "going to be weird"
	cont "about it."

	para "That's my whole"
	line "thing."

	para "Now hurry and catch"
	line "that Legendary!"

	para "EUSINE needs some"
	line "new spank bank"
	cont "material."
	done

TinTower1FSage1Text:
	text "According to our"
	line "oldest legends..."

	para "When the souls of"
	line "#MON and humans"

	para "commune, from the"
	line "heavens descends a"

	para "#MON of rainbow"
	line "colors."

	para "..."
	line "..."

	para "Sacred HO-OH has"
	line "not been seen"

	para "since the early"
	line "days of the WAR."

	para "A priestess of"
	line "HO-OH stole the"

	para "sacred RAINBOW"
	line "WING during the"
	cont "war."

	para "Without it, HO-OH"
	line "would not return"

	para "to roost in the"
	line "TIN TOWER."

	para "..."
	line "..."

	para "The priestess?"

	para "Some say she fled."
	line "Others say she"

	para "perished in the"
	line "BRASS TOWER fire."

	para "We may never know."
	done

TinTower1FSage2Text:
	text "When the BRASS"
	line "TOWER burned,"

	para "three nameless"
	line "#MON were said"

	para "to have perished."
	line "It was a tragedy."

	para "Yet the old"
	line "legends tell of"

	para "a rainbow-colored"
	line "#MON descending"

	para "from the heavens"
	line "and restoring"

	para "life to the three"
	line "#MON."

	para "They became known"
	line "as SUICUNE, ENTEI"
	cont "and RAIKOU."

	para "That is what our"
	line "tradition teaches."
	done

TinTower1FSage3Text:
	text "The two TOWERS"
	line "were built to"

	para "foster friendship"
	line "and hope between"
	cont "#MON and people."

	para "That was 700 years"
	line "ago."

	para "Yet these ideals"
	line "are more important"
	cont "now than ever."

	para "Our people have"
	line "suffered enough."

	para "We must rebuild"
	line "what was lost,"

	para "and remember what"
	line "these TOWERS"

	para "were built to"
	line "represent."
	done

TinTower1FSage4Text1:
	text "HO-OH has returned"
	line "to the TIN TOWER!"

	para "After all these"
	line "years..."

	para "This should be a"
	line "blessing."

	para "And yet..."

	para "..."
	line "..."

	para "Yes, we fear what"
	line "KANTO will do if"

	para "they learn of its"
	line "return!"
	done

TinTower1FSage4Text2:
	text "The legendary"
	line "#MON are said"

	para "to embody three"
	line "great powers."

	para "Lightning, the"
	line "wrath of the gods."

	para "Fire, the spark"
	line "of life."

	para "Water, the ever"
	line "changing flow of"
	cont "time."

	para "Together, they"
	line "represent the"

	para "balance HO-OH"
	line "once restored."
	done

TinTower1FSage5Text1:
	text "The RAINBOW WING..."
	line "It has returned."

	para "And with it, so"
	line "has HO-OH."

	para "We have guarded"
	line "this sacred place"

	para "for generations."
	line "We cannot allow"

	para "history to repeat"
	line "itself."

	para "KANTO once came"
	line "for the legendary"

	para "#MON. Now they"
	line "rule our land."

	para "We cannot protect"
	line "HO-OH as we once"

	para "did. We have no"
	line "choice but to ask"
	cont "for your help."

	para "..."
	line "..."

	para "You intend to"
	line "capture HO-OH?"

	para "..."
	line "..."

	para "No. That cannot"
	line "be allowed."

	para "..."
	line "..."

	para "But if KANTO were"
	line "to claim it..."

	para "..."
	line "..."

	para "Such power was"
	line "never meant for"
	cont "human hands."

	para "To capture HO-OH"
	line "would be a tragedy."

	para "But a tragedy"
	line "we may endure,"

	para "if it means keeping"
	line "HO-OH from KANTO."

	para "I would sooner"
	line "see HO-OH in your"
	cont "hands than theirs."

	para "You understand"
	line "what we ask?"

	para "..."
	line "..."

	para "Very well."
	done

TinTower1FSage5Text2:
	text "Please... go."
	line "We have little"
	cont "time."
	done

TinTower1FSage5Text3:
	text "When the legendary"
	line "#MON appeared,"

	para "they struck terror"
	line "into those who"

	para "witnessed their"
	line "power."

	para "Some even took to"
	line "futile attacks."

	para "The legendary"
	line "#MON fled,"

	para "knowing their"
	line "power could bring"

	para "only more fear"
	line "and destruction."

	para "KANTO sought to"
	line "control them."

	para "It was for this"
	line "purpose that they"

	para "invaded JOHTO and"
	line "came to the"
	cont "BRASS TOWER."

	para "The TOWER burned."
	line "The legendary"
	cont "#MON vanished."

	para "We were fortunate"
	line "that KANTO failed"
	cont "to capture them."

	para "FOREST PROTECTOR"
	line "only knows what"

	para "horrors they would"
	line "have unleashed."

	para "And now HO-OH has"
	line "returned..."

	para "We can only pray"
	line "that history does"
	cont "not repeat itself."
	done

TinTower1FSage6Text1:
	text "I believe you are"
	line "being tested."

	para "Free your mind"
	line "from uncertainty,"
	cont "and advance."

	para "Do not mistake"
	line "our concern for"

	para "permission to"
	line "wander freely."
	done

TinTower1FSage6Text2:
	text "Of the legendary"
	line "#MON, ENTEI"

	para "is said to be the"
	line "closest to HO-OH."

	para "I hear there may"
	line "also be a link to"

	para "#MON known as"
	line "UNOWN."

	para "The #MON UNOWN"
	line "must be sharing a"

	para "cooperative bond"
	line "with ENTEI."

	para "..."
	line "..."

	para "Oh, I didn't read"
	line "that in a book."

	para "that was the plot"
	line "of a movie."

	para "..."
	line "..."

	para "I didn't say it"
	line "was a good movie."
	done

TinTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 15, ECRUTEAK_CITY, 12
	warp_event 10, 15, ECRUTEAK_CITY, 12
	warp_event 10,  2, TIN_TOWER_2F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9,  9, SPRITE_SUICUNE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_TIN_TOWER_1F_SUICUNE
	object_event  7,  9, SPRITE_RAIKOU, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_TIN_TOWER_1F_RAIKOU
	object_event 12,  9, SPRITE_ENTEI, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_TIN_TOWER_1F_ENTEI
	object_event  8,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, TinTower1FEusine, EVENT_TIN_TOWER_1F_EUSINE
	object_event  5,  9, SPRITE_SAGE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTower1FSage1Script, EVENT_TIN_TOWER_1F_WISE_TRIO_1
	object_event 11, 11, SPRITE_SAGE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTower1FSage2Script, EVENT_TIN_TOWER_1F_WISE_TRIO_1
	object_event 14,  6, SPRITE_SAGE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTower1FSage3Script, EVENT_TIN_TOWER_1F_WISE_TRIO_1
	object_event  4,  2, SPRITE_SAGE, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTower1FSage4Script, EVENT_TIN_TOWER_1F_WISE_TRIO_2
	object_event  9,  1, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTower1FSage5Script, EVENT_TIN_TOWER_1F_WISE_TRIO_2
	object_event 14,  2, SPRITE_SAGE, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTower1FSage6Script, EVENT_TIN_TOWER_1F_WISE_TRIO_2
