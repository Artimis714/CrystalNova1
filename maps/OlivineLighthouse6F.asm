	object_const_def
	const OLIVINELIGHTHOUSE6F_JASMINE
	const OLIVINELIGHTHOUSE6F_MONSTER
	const OLIVINELIGHTHOUSE6F_POKE_BALL
	const OLIVINELIGHTHOUSE6F_JESSIE
	const OLIVINELIGHTHOUSE6F_JAMES
	const OLIVINELIGHTHOUSE6F_MEOWTH
	const OLIVINELIGHTHOUSE6F_JESSIE2
	const OLIVINELIGHTHOUSE6F_JAMES2
	const OLIVINELIGHTHOUSE6F_MEOWTH2
	const OLIVINELIGHTHOUSE6F_JESSIE3
	const OLIVINELIGHTHOUSE6F_JAMES3
	const OLIVINELIGHTHOUSE6F_MEOWTH3

OlivineLighthouse6F_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineLighthouseJasmine:
	faceplayer
	opentext
	checkitem SECRETPOTION
	iftrue .BroughtSecretpotion
	checkevent EVENT_JASMINE_EXPLAINED_AMPHYS_SICKNESS
	iftrue .ExplainedSickness
	showemote EMOTE_SAD, OLIVINELIGHTHOUSE6F_JASMINE, 15
	writetext JasmineCianwoodPharmacyText
	waitbutton
	closetext
	playmusic MUSIC_ROCKET_ENCOUNTER
	showemote EMOTE_SHOCK, PLAYER, 15
	showemote EMOTE_QUESTION, OLIVINELIGHTHOUSE6F_JASMINE, 15
	clearevent EVENT_JESSIE_JAMES_BURNED_TOWER
	disappear OLIVINELIGHTHOUSE6F_JESSIE
	disappear OLIVINELIGHTHOUSE6F_JAMES
	disappear OLIVINELIGHTHOUSE6F_MEOWTH
	reloadmappart
	readvar VAR_FACING
	ifequal UP, .RocketFacingDown
	ifequal RIGHT, .RocketFacingRight
	ifequal DOWN, .RocketFacingUp
	sjump .RocketFacingDown

.RocketFacingDown
	appear OLIVINELIGHTHOUSE6F_JESSIE
	reloadmappart
	applymovement OLIVINELIGHTHOUSE6F_JESSIE, JessieDownApproachMovement
	opentext
	farwritetext JessiePrepareForTroubleText
	waitbutton
	closetext
	appear OLIVINELIGHTHOUSE6F_JAMES
	reloadmappart
	applymovement OLIVINELIGHTHOUSE6F_JAMES, JamesDownApproachMovement
	opentext
	farwritetext JamesAndMakeitDoubleText
	waitbutton
	closetext
	appear OLIVINELIGHTHOUSE6F_MEOWTH
	reloadmappart
	opentext
	farwritetext MeowthThatsRightText
	waitbutton
	sjump .RocketEncounter

.RocketFacingUp
	appear OLIVINELIGHTHOUSE6F_JESSIE2
	reloadmappart
	applymovement OLIVINELIGHTHOUSE6F_JESSIE2, JessieUpApproachMovement
	opentext
	farwritetext JessiePrepareForTroubleText
	waitbutton
	closetext
	appear OLIVINELIGHTHOUSE6F_JAMES2
	reloadmappart
	applymovement OLIVINELIGHTHOUSE6F_JAMES2, JamesUpApproachMovement
	opentext
	farwritetext JamesAndMakeitDoubleText
	waitbutton
	closetext
	appear OLIVINELIGHTHOUSE6F_MEOWTH2
	reloadmappart
	opentext
	farwritetext MeowthThatsRightText
	waitbutton
	sjump .RocketEncounter

.RocketFacingRight
	appear OLIVINELIGHTHOUSE6F_JESSIE3
	reloadmappart
	applymovement OLIVINELIGHTHOUSE6F_JESSIE3, JessieRightApproachMovement
	opentext
	farwritetext JessiePrepareForTroubleText
	waitbutton
	closetext
	appear OLIVINELIGHTHOUSE6F_JAMES3
	reloadmappart
	applymovement OLIVINELIGHTHOUSE6F_JAMES3, JamesRightApproachMovement
	opentext
	farwritetext JamesAndMakeitDoubleText
	waitbutton
	closetext
	appear OLIVINELIGHTHOUSE6F_MEOWTH3
	reloadmappart
	opentext
	farwritetext MeowthThatsRightText
	waitbutton
	sjump .RocketEncounter

.RocketEncounter
	writetext WhatIsTheMeaningOfThisText
	waitbutton
	closetext
	setevent EVENT_JESSIE_JAMES_BURNED_TOWER
	loadmem wForcedBattleWeather, WEATHER_SMOG
	winlosstext JJLighthouseBeatenText, 0
	loadtrainer JESSIEJAMES, JESSIEJAMES3
	startbattle
	iftrue .ReturnAfterJJBattle
.ReturnAfterJJBattle
	reloadmapafterbattle
	special FadeBlackQuickly
	special ReloadSpritesNoPalettes
	disappear OLIVINELIGHTHOUSE6F_JESSIE
	disappear OLIVINELIGHTHOUSE6F_JAMES
	disappear OLIVINELIGHTHOUSE6F_MEOWTH
	disappear OLIVINELIGHTHOUSE6F_JESSIE2
	disappear OLIVINELIGHTHOUSE6F_JAMES2
	disappear OLIVINELIGHTHOUSE6F_MEOWTH2
	disappear OLIVINELIGHTHOUSE6F_JESSIE3
	disappear OLIVINELIGHTHOUSE6F_JAMES3
	disappear OLIVINELIGHTHOUSE6F_MEOWTH3
	reloadmappart
	pause 15
	special FadeInQuickly
	setevent EVENT_JASMINE_EXPLAINED_AMPHYS_SICKNESS
	opentext
	writetext AShameThatTheyResorttoThisText
	waitbutton
.ExplainedSickness
	showemote EMOTE_SAD, OLIVINELIGHTHOUSE6F_JASMINE, 15
	writetext JasmineGetSomeMedicineText
	waitbutton
	closetext
	end

.BroughtSecretpotion:
	showemote EMOTE_QUESTION, OLIVINELIGHTHOUSE6F_JASMINE, 15
	writetext JasmineCureAmphyText
	yesorno
	iffalse .Refused
	writetext PlayerHandedSecretpotionText
	promptbutton
	takeitem SECRETPOTION
	showemote EMOTE_HEART, OLIVINELIGHTHOUSE6F_JASMINE, 15
	writetext JasmineDontBeOffendedText
	waitbutton
	closetext
	turnobject OLIVINELIGHTHOUSE6F_JASMINE, RIGHT
	opentext
	playmusic MUSIC_HEAL
	writetext JasmineAmphyHowAreYouFeelingText
	pause 60
	promptbutton
	closetext
	special RestartMapMusic
	cry AMPHAROS
	special FadeOutPalettes
	pause 10
	special FadeInPalettes
	opentext
	writetext AmphyPaluPaluluText
	waitbutton
	closetext
	faceplayer
	opentext
	writetext JasmineThankYouText
	waitbutton
	closetext
	setevent EVENT_JASMINE_RETURNED_TO_GYM
	clearevent EVENT_OLIVINE_GYM_JASMINE
	readvar VAR_FACING
	ifequal DOWN, .FacingDown
	ifequal RIGHT, .FacingRight
	applymovement OLIVINELIGHTHOUSE6F_JASMINE, OlivineLighthouseJasmineLeavesUpMovement
	disappear OLIVINELIGHTHOUSE6F_JASMINE
	end

.FacingDown:
	applymovement OLIVINELIGHTHOUSE6F_JASMINE, OlivineLighthouseJasmineLeavesDownMovement
	disappear OLIVINELIGHTHOUSE6F_JASMINE
	end

.FacingRight:
	applymovement OLIVINELIGHTHOUSE6F_JASMINE, OlivineLighthouseJasmineLeavesRightMovement
	disappear OLIVINELIGHTHOUSE6F_JASMINE
	end

.Refused:
	showemote EMOTE_SAD, OLIVINELIGHTHOUSE6F_JASMINE, 15
	writetext JasmineISeeText
	waitbutton
	closetext
	turnobject OLIVINELIGHTHOUSE6F_JASMINE, RIGHT
	opentext
	writetext JasmineAmphyHangOnText
	waitbutton
	closetext
	end

OlivineLighthouseAmphy:
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iftrue .HealthyNow
	showemote EMOTE_SAD, OLIVINELIGHTHOUSE6F_MONSTER, 15
	opentext
	writetext AmphyPalPalooText
	setval AMPHAROS
	special PlaySlowCry
	setval AMPHAROS
	special ShowPokedexEntry
	writetext AmphyBreathingLaboredText
	waitbutton
	closetext
	end

.HealthyNow:
	showemote EMOTE_HAPPY, OLIVINELIGHTHOUSE6F_MONSTER, 15
	opentext
	writetext AmphyPaluPaluluText
	cry AMPHAROS
	setval AMPHAROS
	special ShowPokedexEntry
	closetext
	special FadeOutPalettes
	special FadeInPalettes
	special FadeOutPalettes
	special FadeInPalettes
	end

OlivineLighthouse6FSuperPotion:
	itemball LEMONADE, 2

JessieRightApproachMovement:
	step DOWN
	step DOWN
	step DOWN
	step LEFT
	step DOWN
	step_end

JamesRightApproachMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

JessieUpApproachMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

JamesUpApproachMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step RIGHT
	step_end

JessieDownApproachMovement:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

JamesDownApproachMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

OlivineLighthouseJasmineLeavesUpMovement:
	slow_step UP
	slow_step UP
	slow_step RIGHT
	slow_step UP
	slow_step UP
	step_sleep 8
	step_sleep 8
	step_end

OlivineLighthouseJasmineLeavesDownMovement:
	slow_step DOWN
	slow_step RIGHT
	slow_step RIGHT
	slow_step RIGHT
	slow_step UP
	slow_step RIGHT
	slow_step RIGHT
	slow_step RIGHT
	step_end

OlivineLighthouseJasmineLeavesRightMovement:
	slow_step UP
	slow_step UP
	slow_step RIGHT
	slow_step UP
	slow_step UP
	slow_step UP
	step_sleep 8
	step_end

JessieJamesLighthouseScript:
	end

JJLighthouseBeatenText:
	text "Looks like we're"
	line "blasting off"
	cont "again!"
	done

WhatIsTheMeaningOfThisText:
	text "JASMINE: …What"
	line "is the meaning"
	cont "of this?"

	para "..."
	line "..."

	para "JASMINE: …ROCKETS?"
	line "So you mean to say"
	cont "these three are"
	cont "remnants of JOHTO's"
	cont "resistance?"

	para "..."
	line "..."

	para "JESSIE: I heard"
	line "that twerp. Watch"
	cont "your tone!"

	para "JASMINE: …I am a"
	line "former general of"
	cont "JOHTO's army…"

	para "What do you want"
	line "with AMPHY?"

	para "MEOWTH: Ransom."
	line "KANTO sends ships"
	cont "to OLIVINE."

	para "No Lighthouse,"
	line "no troops. Simple"
	cont "as that."

	para "..."
	line "..."

	para "JASMINE: This"
	line "#MON is sick."

	para "JESSIE: We don't"
	line "care if this #-"
	cont "is sick."

	para "JAMES: We've come"
	line "to take it."
	cont "WEEZING use SMOG"
	cont "attack!"
	done

JasmineCianwoodPharmacyText:
	text "JASMINE: … This"
	line "#MON always"

	para "kept the sea lit"
	line "at night."

	para "Even in the dark-"
	line "est days of the"
	cont "War."

	para "…But it suddenly"
	line "got sick… It's"
	cont "gasping for air…"

	para "…I understand"
	line "that there is a"

	para "wonderful PHARMACY"
	line "in CIANWOOD…"

	para "They still make"
	line "medicine the old"
	cont "ways."

	para "I've tried every-"
	line "thing else."

	para "But that's across"
	line "the sea…"

	para "And I can't leave"
	line "AMPHY unattended…"
	done

AShameThatTheyResorttoThisText:
	text "JASMINE: It's a"
	line "shame what the war"
	cont "did to so many…"

	para "…You handled your-"
	line "self well."

	para "I didn't have to"
	line "intervene…"

	para "..."
	line "..."

	para "…Even they have a"
	line "point. OLIVINE is"

	para "strategically very"
	line "important for"
	cont "KANTO."

	para "..."
	line "..."

	para "…KANTO rule is"
	line "cruel, and I hope"

	para "one day… one day"
	line "JOHTO can be free,"

	para "but… the great war"
	line "lasted decades."

	para "…The ROCKETS are"
	line "wrong, not because"

	para "they are fighting"
	line "for JOHTO…"

	para "They are wrong,"
	line "because they are"

	para "willing to hurt"
	line "innocents to those"
	cont "ends…"

	para "..."
	line "..."

	para "…Yes, if AMPHY"
	line "stays ill. If she"
	cont "dies, that hurts"
	cont "KANTO."

	para "…But AMPHY is"
	line "innocent. And this"
	cont "is peacetime…"

	para "I've seen enough"
	line "death… I… I want"
	cont "to save her."
	done

JasmineGetSomeMedicineText:
	text "…May I ask you to"
	line "get some medicine"
	cont "for me? Please?"

	para "..."
	line "..."

	para "Yes, I know I just"
	line "met you. I've been"

	para "asking everyone"
	line "who comes up here."

	para "I just hope some-"
	line "one will be able"
	cont "make the journey."

	para "I know it's a lot"
	line "to ask. But would"
	cont "you please help?"
	done

JasmineCureAmphyText:
	text "JASMINE: …Will"
	line "that medicine cure"
	cont "AMPHY?"
	done

PlayerHandedSecretpotionText:
	text "<PLAYER> handed the"
	line "SECRETPOTION to"
	cont "JASMINE."
	done

JasmineDontBeOffendedText:
	text "JASMINE: …Um,"
	line "please don't be"
	cont "offended…"

	para "…AMPHY will not"
	line "take anything from"
	cont "anyone but me…"

	para "I've known her"
	line "since she was a"
	cont "MAREEP…"
	done

JasmineAmphyHowAreYouFeelingText:
	text "JASMINE: …"

	para "AMPHY, how are you"
	line "feeling?"
	done

JasmineThankYouText:
	text "JASMINE: …Oh, I'm"
	line "so relieved…"

	para "This is just so"
	line "wonderful…"

	para "Thank you so very,"
	line "very much."

	para "…I will return to"
	line "the GYM…"
	done

JasmineISeeText:
	text "JASMINE: …I see…"
	done

JasmineAmphyHangOnText:
	text "…AMPHY, hang on!"
	done

AmphyPalPalooText:
	text "AMPHY: …"
	line "…Pa… paloo…"
	done

AmphyBreathingLaboredText:
	text "Its breathing is"
	line "terribly labored…"
	done

AmphyPaluPaluluText:
	text "AMPHY: Palu!"
	line "Palulu!"
	done

OlivineLighthouse6F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 15, OLIVINE_LIGHTHOUSE_5F, 1
	warp_event 16,  5, OLIVINE_LIGHTHOUSE_5F, 6
	warp_event 17,  5, OLIVINE_LIGHTHOUSE_5F, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  8, SPRITE_JASMINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, OlivineLighthouseJasmine, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event  9,  8, SPRITE_AMPHAROS, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 0, OlivineLighthouseAmphy, -1
	object_event  3,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, OlivineLighthouse6FSuperPotion, EVENT_OLIVINE_LIGHTHOUSE_6F_SUPER_POTION
	object_event 14,  9, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  8, 14, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  9, 10, SPRITE_MEOWTH, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  8,  2, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  3,  8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  7,  6, SPRITE_MEOWTH, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  8,  3, SPRITE_JESSIE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  2,  8, SPRITE_JAMES, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
	object_event  6,  7, SPRITE_MEOWTH, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, JessieJamesLighthouseScript, EVENT_JESSIE_JAMES_BURNED_TOWER
