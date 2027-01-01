	object_const_def
	const BURNEDTOWERB1F_BOULDER
	const BURNEDTOWERB1F_RAIKOU1
	const BURNEDTOWERB1F_ENTEI1
	const BURNEDTOWERB1F_SUICUNE1
	const BURNEDTOWERB1F_RAIKOU2
	const BURNEDTOWERB1F_ENTEI2
	const BURNEDTOWERB1F_SUICUNE2
	const BURNEDTOWERB1F_POKE_BALL
	const BURNEDTOWERB1F_EUSINE
	const BURNEDTOWERB1F_JESSIE
	const BURNEDTOWERB1F_JAMES
	const BURNEDTOWERB1F_MEOWTH

BurnedTowerB1F_MapScripts:
	def_scene_scripts
	scene_script BurnedTowerB1FNoop1Scene, SCENE_BURNEDTOWERB1F_RELEASE_THE_BEASTS
	scene_script BurnedTowerB1FNoop2Scene, SCENE_BURNEDTOWERB1F_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, BurnedTowerB1FLadderCallback

BurnedTowerB1FNoop1Scene:
	end

BurnedTowerB1FNoop2Scene:
	end

BurnedTowerB1FLadderCallback:
	checkevent EVENT_DEFEATED_JESSIE_JAMES_2
	iffalse .JustFloor
	changeblock 6, 14, $1F ; ladder
	checkevent EVENT_BURNED_TOWER_PIT
	iftrue .PitCallback
	changeblock 10, 5, $09 ; floor
	changeblock  9, 9, $09 ; floor
	endcallback

.JustFloor:
	changeblock 6, 14, $02 ; floor
	changeblock 10, 5, $09 ; floor
	changeblock  9, 9, $09 ; floor
	endcallback

.PitCallback:
	changeblock 10, 5, $3F ; pit
	checkevent EVENT_FOUNDATIONS_OF_BURNED_TOWER
	iftrue .PitLadder
	changeblock  9, 9, $09 ; floor
	endcallback

.PitLadder:
	changeblock  9, 9, $0B ; floor
	endcallback


ReleaseTheBeasts:
	playmusic MUSIC_NONE
	pause 30
	appear BURNEDTOWERB1F_RAIKOU1
	turnobject PLAYER, UP
	pause 5
	disappear BURNEDTOWERB1F_RAIKOU2
	pause 15
	cry RAIKOU
	opentext
	setval RAIKOU
	special ShowPokedexEntry
	closetext
	appear BURNEDTOWERB1F_ENTEI1
	turnobject PLAYER, UP
	pause 5
	disappear BURNEDTOWERB1F_ENTEI2
	pause 15
	cry ENTEI
	opentext
	setval ENTEI
	special ShowPokedexEntry
	closetext
	appear BURNEDTOWERB1F_SUICUNE1
	turnobject PLAYER, UP
	pause 5
	disappear BURNEDTOWERB1F_SUICUNE2
	pause 15
	cry SUICUNE
	opentext
	setval SUICUNE
	special ShowPokedexEntry
	closetext
	pause 15
	playsound SFX_WARP_FROM
	turnobject PLAYER, LEFT
	applymovement BURNEDTOWERB1F_RAIKOU1, BurnedTowerRaikouMovement
	disappear BURNEDTOWERB1F_RAIKOU1
	waitsfx
	playsound SFX_WARP_FROM
	turnobject PLAYER, RIGHT
	applymovement BURNEDTOWERB1F_ENTEI1, BurnedTowerEnteiMovement
	disappear BURNEDTOWERB1F_ENTEI1
	waitsfx
	pause 15
	playsound SFX_WARP_FROM
	turnobject PLAYER, UP
	applymovement BURNEDTOWERB1F_SUICUNE1, BurnedTowerSuicuneMovement1
	playsound SFX_WARP_FROM
	turnobject PLAYER, DOWN
	applymovement BURNEDTOWERB1F_SUICUNE1, BurnedTowerSuicuneMovement2
	turnobject PLAYER, UP
	pause 20
	cry SUICUNE
	pause 30
	playsound SFX_WARP_FROM
	applymovement BURNEDTOWERB1F_SUICUNE1, BurnedTowerSuicuneMovement3
	turnobject PLAYER, DOWN
	disappear BURNEDTOWERB1F_SUICUNE1
	waitsfx
	special RestartMapMusic
	setscene SCENE_BURNEDTOWERB1F_NOOP
	setevent EVENT_RELEASED_THE_BEASTS
	special InitRoamMons
	setevent EVENT_BURNED_TOWER_MORTY
	setevent EVENT_BURNED_TOWER_1F_EUSINE
	clearevent EVENT_EUSINE_IN_BURNED_TOWER
	appear BURNEDTOWERB1F_EUSINE
	refreshscreen
	setscene SCENE_BURNEDTOWERB1F_NOOP
	end

BurnedTowerB1FEusine:
	faceplayer
	showemote EMOTE_HEART, BURNEDTOWERB1F_EUSINE, 15
	opentext
	writetext BurnedTowerB1FEusineText
	waitbutton
	yesorno
	iffalse .NoHeal
	writetext IAgreeHeresAHandText
	waitbutton 
	closetext
	special FadeBlackQuickly
	special ReloadSpritesNoPalettes
	special StubbedTrainerRankings_Healings
	playmusic MUSIC_HEAL
	special HealParty
	pause 60
	special FadeInQuickly
	special RestartMapMusic
	opentext
	writetext CatchYaLaterBudtext
	waitbutton
	closetext 
	sjump .BurnedTowerJessieJames

.NoHeal
	writetext PityMyFriendsText
	waitbutton 
	closetext 
.BurnedTowerJessieJames
	showemote EMOTE_QUESTION, PLAYER, 15
	clearevent EVENT_JESSIE_JAMES_BURNED_TOWER
	appear BURNEDTOWERB1F_JESSIE
	refreshscreen
	playmusic MUSIC_ROCKET_ENCOUNTER
	showemote EMOTE_SHOCK, PLAYER, 15
	applymovement BURNEDTOWERB1F_JESSIE, BurnedTowerJessieApproachMovement
	opentext
	farwritetext JessiePrepareForTroubleText
	waitbutton
	closetext
	appear BURNEDTOWERB1F_JAMES
	refreshscreen
	showemote EMOTE_SHOCK, PLAYER, 15
	applymovement BURNEDTOWERB1F_JAMES, BurnedTowerJamesApproachMovement
	opentext 
	farwritetext JamesAndMakeitDoubleText
	waitbutton
	closetext
	appear BURNEDTOWERB1F_MEOWTH
	refreshscreen
	opentext
	farwritetext MeowthThatsRightText
	waitbutton
	showemote EMOTE_HEART, BURNEDTOWERB1F_EUSINE, 15
	writetext EusineAndRocketsText
	waitbutton
	closetext
	setevent EVENT_JESSIE_JAMES_BURNED_TOWER
	loadmem wForcedBattleWeather, WEATHER_SMOG
	winlosstext JJBurnedTowerBeatenText, 0
	loadtrainer JESSIEJAMES, JESSIEJAMES2
	startbattle
	iftrue .ReturnAfterJJBattle
.ReturnAfterJJBattle
	reloadmapafterbattle
	special FadeBlackQuickly
	special ReloadSpritesNoPalettes
	disappear BURNEDTOWERB1F_JESSIE
	disappear BURNEDTOWERB1F_JAMES
	disappear BURNEDTOWERB1F_MEOWTH
	changeblock 6, 14, $1b ; ladder
	reloadmappart
	pause 15
	special FadeInQuickly
	setevent EVENT_DEFEATED_JESSIE_JAMES_2
	opentext
	writetext HuhWellIguesstheyLeftText
	waitbutton
	closetext
	applymovement BURNEDTOWERB1F_EUSINE, BurnedTowerB1FEusineMovement2
	disappear BURNEDTOWERB1F_EUSINE
	playsound SFX_EXIT_BUILDING
	waitsfx
	setevent EVENT_EUSINE_IN_BURNED_TOWER
	setmapscene ECRUTEAK_GYM, SCENE_ECRUTEAKGYM_NOOP
	setmapscene CIANWOOD_CITY, SCENE_CIANWOODCITY_SUICUNE_AND_EUSINE
	clearevent EVENT_SAW_SUICUNE_AT_CIANWOOD_CITY
	setevent EVENT_ECRUTEAK_GYM_GRAMPS
	clearevent EVENT_ECRUTEAK_CITY_GRAMPS
	end

BurnedTowerB1FTMEndure:
	itemball TM_WILL_O_WISP

BurnedTowerB1FBoulder:
	jumpstd StrengthBoulderScript


BurnedTowerJessieJamesScript:
	end

BurnedTowerRaikouMovement:
	set_sliding
	fast_jump_step DOWN
	fast_jump_step LEFT
	remove_sliding
	step_end

BurnedTowerEnteiMovement:
	set_sliding
	fast_jump_step RIGHT
	fast_jump_step DOWN
	fast_jump_step RIGHT
	remove_sliding
	step_end

BurnedTowerSuicuneMovement1:
	set_sliding
	fast_jump_step RIGHT
	fast_jump_step DOWN
	fast_jump_step DOWN
	fast_jump_step LEFT
	remove_sliding
	step_end

BurnedTowerSuicuneMovement2:
	set_sliding
	fast_jump_step LEFT
	fast_jump_step UP
	big_step UP
	fast_jump_step RIGHT
	remove_sliding
	step_end

BurnedTowerSuicuneMovement3:
	set_sliding
	big_step UP
	fast_jump_step RIGHT
	fast_jump_step DOWN
	fast_jump_step DOWN
	fast_jump_step DOWN
	fast_jump_step DOWN
	remove_sliding
	step_end

BurnedTowerJamesApproachMovement:
	step DOWN
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step_end

BurnedTowerJessieApproachMovement:
	step DOWN
	step DOWN
	step DOWN
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step LEFT
	step_end

BurnedTowerB1FEusineMovement1:
	step UP
	step_end

BurnedTowerB1FEusineMovement2:
	step DOWN
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step LEFT
	step DOWN
	step_end

JJBurnedTowerBeatenText:
	text "Looks like we're"
	line "blasting off"
	cont "again!"
	done

HuhWellIguesstheyLeftText:
	text "EUSINE: Huh?"
	line "that wasn't"
	cont "what I expected."

	para "Later, <PLAYER>."
	done

EusineAndRocketsText:
	text "EUSINE: Good to"
	line "see you guys!"

	para "..."
	line "..."

	para "JESSIE: What's the"
	line "twerp doing here?"

	para "EUSINE: You know"
	line "<PLAYER>?"

	para "MEOWTH: Yeah, we"
	line "go way back."

	para "..."
	line "..."

	para "JAMES: The SLOW-"
	line "POKE WELL was a"
	cont "tactical retreat!"

	para "..."
	line "..."

	para "JESSIE: We did not"
	line "cry like babies"
	cont "when you beat us!"

	para "MEOWTH: Can you"
	line "two focus!"

	para "Kid, what did you"
	line "do with the"
	cont "legendary #MON?"

	para "..."
	line "..."

	para "JESSIE: You're"
	line "becoming a real"
	cont "pest."

	para "..."
	line "..."

	para "EUSINE: So are you"
	line "going to battle,"
	cont "or what?"

	para "..."
	line "..."

	para "EUSINE: what can I"
	line "say? I like a good"
	cont "show."

	para "JAMES: WEEZING use"
	line "SMOG attack now!"
	done

IAgreeHeresAHandText:
	text "Exactly! SUICUNE"
	line "is so cool."

	para "I'm glad we are"
	line "in COMPLETE agree-"
	cont "ment about our"

	para "feelings for this"
	line "majestic #MON."

	para "..."

	para "Sorry to interrupt"
	line "but some friends"

	para "of mine wanted to"
	line "see SUICUNE too,"

	para "and they're not"
	line "going to be happy"
	cont "it's run off."

	para "..."
	line "..."

	para "Yeah, you do look"
	line "pretty beat up."

	para "I'll give you some"
	line "of my medicine."

	para "From one SUICUNE"
	line "lover to another!"
	done

CatchYaLaterBudtext:
	text "..."
	line "..."

	para "Nah, they're still"
	line "try to kick your"
	cont "ass."

	para "..."
	line "..."

	para "Nothing to be done"
	line "about it."
	done

PityMyFriendsText:
	text "Pity that SUICUNE"
	line "doesn't do it for"
	cont "you."

	para "..."
	line "..."

	para "Well, it does for"
	line "my friends."

	para "..."
	line "..."

	para "Of course, I have"
	line "friends, and"

	para "they're gonna kick"
	line "your ass."
	done

BurnedTowerB1FEusineText:
	text "EUSINE: I dug a"
	line "hole here, too…"

	para "I was shocked!"

	para "SUICUNE raced by"
	line "like a blur, right"

	para "in front of my"
	line "eyes!"

	para "For ten years I"
	line "chased SUICUNE,"

	para "and I finally got"
	line "to see it."

	para "I'm very aroused."

	para "..."

	para "Kid, you know what"
	line "I'm about."

	para "..."
	line "..."

	para "But <PLAYER>!"
	line "do you know what"
	cont "this means!?"

	para "SUICUNE lives!"
	line "ahhaha!!!"

	para "This was but a"
	line "taste of my dream!"

	para "Don't cha think"
	line "this is a dream"
	cont "worth chasing?"
	done

BurnedTowerB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 10,  9, BURNED_TOWER_1F, 3
	warp_event 17,  7, BURNED_TOWER_1F, 7
	warp_event 10,  8, BURNED_TOWER_1F, 9
	warp_event  3, 13, BURNED_TOWER_1F, 10
	warp_event 17, 14, BURNED_TOWER_1F, 12
	warp_event  7, 15, BURNED_TOWER_1F, 14
	warp_event 10,  5, BURNED_TOWER_B2F, 1
	warp_event  9,  9, BURNED_TOWER_B2F, 2

	def_coord_events
	coord_event 10,  6, SCENE_BURNEDTOWERB1F_RELEASE_THE_BEASTS, ReleaseTheBeasts

	def_bg_events

	def_object_events
	object_event 17,  8, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BurnedTowerB1FBoulder, -1
	object_event  7,  3, SPRITE_RAIKOU, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BURNED_TOWER_B1F_BEASTS_1
	object_event 12,  3, SPRITE_ENTEI, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BURNED_TOWER_B1F_BEASTS_1
	object_event 10,  4, SPRITE_SUICUNE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BURNED_TOWER_B1F_BEASTS_1
	object_event  7,  3, SPRITE_RAIKOU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BURNED_TOWER_B1F_BEASTS_2
	object_event 12,  3, SPRITE_ENTEI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BURNED_TOWER_B1F_BEASTS_2
	object_event 10,  4, SPRITE_SUICUNE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BURNED_TOWER_B1F_BEASTS_2
	object_event 16,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_ITEMBALL, 0, BurnedTowerB1FTMEndure, EVENT_BURNED_TOWER_B1F_TM_ENDURE
	object_event 10, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BurnedTowerB1FEusine, EVENT_EUSINE_IN_BURNED_TOWER
	object_event 14,  5, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BurnedTowerJessieJamesScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  5,  7, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BurnedTowerJessieJamesScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event 10,  9, SPRITE_MEOWTH, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, BurnedTowerJessieJamesScript, EVENT_JESSIE_JAMES_BURNED_TOWER
