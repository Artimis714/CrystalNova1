	object_const_def
	const SLOWPOKEWELLB1F_ROCKET1
	const SLOWPOKEWELLB1F_ROCKET2
	const SLOWPOKEWELLB1F_ROCKET3
	const SLOWPOKEWELLB1F_ROCKET_GIRL
	const SLOWPOKEWELLB1F_SLOWPOKE1
	const SLOWPOKEWELLB1F_SLOWPOKE2
	const SLOWPOKEWELLB1F_KURT
	const SLOWPOKEWELLB1F_BOULDER
	const SLOWPOKEWELLB1F_POKE_BALL
	const SLOWPOKEWELLB1F_JESSIE
	const SLOWPOKEWELLB1F_JAMES
	const SLOWPOKEWELLB1F_MEWOTH

SlowpokeWellB1F_MapScripts:
	def_scene_scripts

	def_callbacks

SlowpokeWellB1FKurtScript:
	jumptextfaceplayer SlowpokeWellB1FKurtText

TrainerGruntM29:
	trainer GRUNTM, GRUNTM_29, EVENT_BEAT_ROCKET_GRUNTM_29, GruntM29SeenText, GruntM29BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM29AfterBattleText
	waitbutton
	closetext
	end

JessieJamesScript:
	end


TrainerGruntM1:
	faceplayer
	opentext
	checkevent EVENT_BEAT_ROCKET_GRUNTM_1
	iftrue .JessieJames
	writetext GruntM1SeenText
	waitbutton
	closetext
	winlosstext GruntM1BeatenText, 0
	loadtrainer GRUNTM, GRUNTM_1
	startbattle
	iftrue .ReturnAfterGruntBattle
.ReturnAfterGruntBattle
	reloadmapafterbattle
	setevent EVENT_BEAT_ROCKET_GRUNTM_1
	opentext
	writetext TrainerGruntM1WhenTalkText
	waitbutton
	closetext
.JessieJames
	disappear SLOWPOKEWELLB1F_JESSIE
	disappear SLOWPOKEWELLB1F_JAMES
	disappear SLOWPOKEWELLB1F_MEWOTH
	playmusic MUSIC_ROCKET_ENCOUNTER
	showemote EMOTE_SHOCK, PLAYER, 15
	moveobject SLOWPOKEWELLB1F_JESSIE, 11, 6
	appear SLOWPOKEWELLB1F_JESSIE
	applymovement SLOWPOKEWELLB1F_JESSIE, JessieApproachMovement
	opentext
	farwritetext JessiePrepareForTroubleText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, PLAYER, 15
	moveobject SLOWPOKEWELLB1F_JAMES, 11, 6
	appear SLOWPOKEWELLB1F_JAMES
	applymovement SLOWPOKEWELLB1F_JAMES, JamesApproachMovement
	opentext
	farwritetext JamesAndMakeitDoubleText
	waitbutton
	moveobject SLOWPOKEWELLB1F_MEWOTH, 6, 4
	appear SLOWPOKEWELLB1F_MEWOTH
	farwritetext MeowthThatsRightText
	waitbutton
	writetext JJSlowpokeWellTrashTalk
	waitbutton
	closetext
	loadmem wForcedBattleWeather, WEATHER_SMOG
	winlosstext JJSlowpokeWellBeatenText, 0
	loadtrainer JESSIEJAMES, JESSIEJAMES1
	startbattle
	iftrue .ReturnAfterJJBattle
.ReturnAfterJJBattle
	reloadmapafterbattle
	special FadeBlackQuickly
	special ReloadSpritesNoPalettes
	disappear SLOWPOKEWELLB1F_ROCKET1
	disappear SLOWPOKEWELLB1F_ROCKET2
	disappear SLOWPOKEWELLB1F_ROCKET3
	disappear SLOWPOKEWELLB1F_ROCKET_GIRL
	disappear SLOWPOKEWELLB1F_JESSIE
	disappear SLOWPOKEWELLB1F_JAMES
	disappear SLOWPOKEWELLB1F_MEWOTH
	pause 15
	special FadeInQuickly
	disappear SLOWPOKEWELLB1F_KURT
	moveobject SLOWPOKEWELLB1F_KURT, 11, 6
	appear SLOWPOKEWELLB1F_KURT
	applymovement SLOWPOKEWELLB1F_KURT, KurtSlowpokeWellVictoryMovementData
	turnobject PLAYER, RIGHT
	opentext
	writetext KurtLeaveSlowpokeWellText
	waitbutton
	closetext
	setevent EVENT_CLEARED_SLOWPOKE_WELL
	variablesprite SPRITE_AZALEA_ROCKET, SPRITE_RIVAL
	setmapscene AZALEA_TOWN, SCENE_AZALEATOWN_RIVAL_BATTLE
	clearevent EVENT_ILEX_FOREST_APPRENTICE
	clearevent EVENT_ILEX_FOREST_FARFETCHD
	setevent EVENT_CHARCOAL_KILN_FARFETCH_D
	setevent EVENT_CHARCOAL_KILN_APPRENTICE
	setevent EVENT_SLOWPOKE_WELL_SLOWPOKES
	setevent EVENT_SLOWPOKE_WELL_KURT
	clearevent EVENT_AZALEA_TOWN_SLOWPOKES
	clearevent EVENT_KURTS_HOUSE_SLOWPOKE
	clearevent EVENT_KURTS_HOUSE_KURT_1
	special FadeOutPalettes
	special HealParty
	pause 15
	warp KURTS_HOUSE, 3, 3
	end

TrainerGruntM2:
	trainer GRUNTM, GRUNTM_2, EVENT_BEAT_ROCKET_GRUNTM_2, GruntM2SeenText, GruntM2BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM2AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntF1:
	trainer GRUNTF, GRUNTF_1, EVENT_BEAT_ROCKET_GRUNTF_1, GruntF1SeenText, GruntF1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntF1AfterBattleText
	waitbutton
	closetext
	end

SlowpokeWellB1FSlowpokeWithMailScript:
	faceplayer
	opentext
	cry SLOWPOKE
	writetext SlowpokeWellB1FSlowpokeWithMailText
	yesorno
	iftrue .ReadMail
	closetext
	end

.ReadMail:
	writetext SlowpokeWellB1FSlowpokeMailText
	waitbutton
	closetext
	end

SlowpokeWellB1FTaillessSlowpokeScript:
	faceplayer
	opentext
	writetext SlowpokeWellB1FTaillessSlowpokeText
	cry SLOWPOKE
	waitbutton
	closetext
	end

SlowpokeWellB1FBoulder:
	jumpstd StrengthBoulderScript

SlowpokeWellB1FSuperPotion:
	itemball SODA_POP, 3

JessieApproachMovement:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step LEFT
	step UP
	step UP
	turn_head LEFT
	step_end

JamesApproachMovement:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step LEFT
	step UP
	step LEFT
	turn_head UP
	step_end

KurtSlowpokeWellVictoryMovementData:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step_sleep 8
	step_sleep 8
	step_sleep 8
	step LEFT
	step UP
	step UP
	step_sleep 8
	step_sleep 8
	step_sleep 8
	turn_head LEFT
	step_end


JJSlowpokeWellBeatenText:
	text "Looks like we're"
	line "blasting off"
	cont "again!"
	done

JJSlowpokeWellTrashTalk:
	text "..."
	line "..."

	para "JESSIE: What do"
	line "you mean who are"
	cont "we?"

	para "We're TEAM ROCKET"
	line "and we don't have"

	para "time to deal with"
	line "a twerp like you."

	para "MEOWTH: Maybe the"
	line "kid has some rare"
	cont "#MON."

	para "Quit gabbing and"
	line "just snatch em."

	para "..."
	line "..."

	para "JAMES: So, it's"
	line "like that, is it?"

	para "We'll show you."
	line "KOFFING, SMOG"
	cont "attack now!"
	done

SlowpokeWellB1FKurtText:
	text "KURT: Hey there,"
	line "<PLAYER>!"

	para "The guard up top"
	line "took off when I"
	cont "shouted at him."

	para "But then I took a"
	line "tumble down the"
	cont "WELL."

	para "I slammed down"
	line "hard on my back,"
	cont "so I can't move."

	para "Damn! If I were"
	line "fit, my #MON"

	para "would've punished"
	line "them…"

	para "Ah, it can't be"
	line "helped."

	para "<PLAYER>, show"
	line "them how gutsy"
	
	para "you are in my"
	line "place!"
	done

KurtLeaveSlowpokeWellText:
	text "KURT: Way to go,"
	line "<PLAYER>!"

	para "TEAM ROCKET has"
	line "taken off."

	para "My back's better"
	line "too. Let's get out"
	cont "of here."
	done

GruntM29SeenText:
	text "Shit! I was stand-"
	line "ing guard up top"

	para "when some old coot"
	line "yelled at me."

	para "He startled me so"
	line "much that I fell"
	cont "down here."

	para "I think I'll vent"
	line "my anger by taking"
	cont "it out on you!"
	done

GruntM29BeatenText:
	text "Arrgh! This is NOT"
	line "my day!"
	done

GruntM29AfterBattleText:
	text "Sure, we've been"
	line "hacking the tails"

	para "off SLOWPOKE and"
	line "selling them."

	para "We need all the"
	line "funds we can get"

	para "if we're ever"
	line "going to take"

	para "JOHTO back from"
	line "KANTO rule!"
	done

GruntM1SeenText:
	text "What do you want?"

	para "This is no place"
	line "for children."

	para "We are working to"
	line "restore JOHTO"
	cont "sovereignty."

	para "If you interrupt"
	line "our work, don't"
	cont "expect any mercy!"
	done

GruntM1BeatenText:
	text "You rotten little"
	line "traitor."

	para "We're fighting"
	line "for JOHTO!"
	done

TrainerGruntM1WhenTalkText:
	text "Yes TEAM ROCKET"
	line "was operating in"

	para "KANTO before the"
	line "war. But don't you"
	cont "dare blame us."

	para "We were just a"
	line "scapegoat!"

	para "Make no mistake."
	line "It was NEVER about"
	cont "us."
	done

GruntM2SeenText:
	text "Quit taking SLOW-"
	line "POKETAILS?"

	para "Look, Kid. We know"
	line "it's wrong."

	para "But life isn't that"
	line "simple."

	para "When your face is"
	line "on a wanted list"

	para "honest employment"
	line "isn't an option."

	para "I have a family."
	line "They'll go hungry"
	cont "if you stop us."
	done

GruntM2BeatenText:
	text "Just…"
	line "Too strong…"
	done

GruntM2AfterBattleText:
	text "We need the money,"
	line "but selling SLOW-"
	cont "POKETAILS?"

	para "I hate what the"
	line "war has made us."
	done

GruntF1SeenText:
	text "Stop taking TAILS?"

	para "Go home kid. This"
	line "has nothing to do"
	cont "with you."
	done

GruntF1BeatenText:
	text "You rotten brat!"
	done

GruntF1AfterBattleText:
	text "SLOWPOKETAILS"
	line "grow back fast!"

	para "It's a sustainable"
	line "source of income."

	para "What's wrong with"
	line "selling them?"

	para "You eat meat?"
	line "When you order,"

	para "PIDGEYNUGGETS at"
	line "#Donalds,"

	para "how do you think"
	line "the PIDGEY felt"
	cont "about that?"

	para "But sure, stop us"
	line "our families can"
	cont "go hungry."

	para "Hope you sprain"
	line "your arm, while"

	para "you're patting"
	line "yourself on the"
	cont "back!"
	done

SlowpokeWellB1FSlowpokeWithMailText:
	text "A SLOWPOKE with"
	line "its TAIL cut off…"

	para "Huh? It has MAIL."
	line "Read it?"
	done

SlowpokeWellB1FSlowpokeMailText:
	text "<PLAYER> read the"
	line "MAIL."

	para "Be good and look"
	line "after the house"

	para "with Grandpa and"
	line "SLOWPOKE."

	para "Love, Dad"

	para "(the letter is"
	line "smeared with"
	cont "human blood)"
	done

SlowpokeWellB1FTaillessSlowpokeText:
	text "A SLOWPOKE with"
	line "its TAIL cut off…"
	done

SlowpokeWellB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17, 15, AZALEA_TOWN, 6
	warp_event  7, 11, SLOWPOKE_WELL_B2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 15,  7, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM29, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  5,  2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TrainerGruntM1, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  5,  6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntM2, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event 10,  4, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerGruntF1, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  7,  4, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FSlowpokeWithMailScript, EVENT_SLOWPOKE_WELL_SLOWPOKES
	object_event  6,  2, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FTaillessSlowpokeScript, EVENT_SLOWPOKE_WELL_SLOWPOKES
	object_event 16, 14, SPRITE_KURT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FKurtScript, EVENT_SLOWPOKE_WELL_KURT
	object_event  3,  2, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FBoulder, -1
	object_event 10,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SlowpokeWellB1FSuperPotion, EVENT_SLOWPOKE_WELL_B1F_SUPER_POTION
	object_event  0, 17, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, JessieJamesScript, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  0, 17, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, JessieJamesScript, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  0, 17, SPRITE_MEOWTH, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, JessieJamesScript, EVENT_SLOWPOKE_WELL_ROCKETS
