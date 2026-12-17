	object_const_def
	const FUCHSIACITY_YOUNGSTER
	const FUCHSIACITY_POKEFAN_M
	const FUCHSIACITY_TEACHER
	const FUCHSIACITY_FRUIT_TREE
	const FUCHSIACITY_OFFICER1
	const FUCHSIACITY_OFFICER2
	const FUCHSIACITY_OFFICER3
	const FUCHSIACITY_OFFICER4
	const FUCHSIACITY_JENNY1
	const FUCHSIACITY_JENNY2
	const FUCHSIACITY_LAPRAS
	const FUCHSIACITY_KANGASKHAN
	const FUCHSIACITY_TAUROS
	const FUCHSIACITY_GYARADOS

FuchsiaCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, FuchsiaCityFlypointCallback
	callback MAPCALLBACK_TILES, SafariZoneOpenCallback

FuchsiaCityFlypointCallback:
	setflag ENGINE_FLYPOINT_FUCHSIA
	endcallback

SafariZoneOpenCallback:
	checkevent EVENT_MAKING_FAKE_DOCS
	iffalse .SafariZoneClosed
	changeblock 18,  5, $55
	changeblock  5,  7, $56
	changeblock 31,  7, $56
	changeblock  9, 19, $56
	changeblock 27, 29, $56
	endcallback

.SafariZoneClosed:
	changeblock 18,  5, $77
	changeblock  5,  7, $77
	changeblock 31,  7, $77
	changeblock  9, 19, $77
	changeblock 27, 29, $77
	endcallback

FuchsiaCityYoungster:
	jumptextfaceplayer FuchsiaCityYoungsterText

FuchsiaCityPokefanM:
	jumptextfaceplayer FuchsiaCityPokefanMText

FuchsiaCityTeacher:
	faceplayer
	opentext
	checkitem KANTO_PAPERS
	iffalse .FuchsiaAlert
	checkevent EVENT_FUCHSIA_ALERT
	iftrue .GetAwayfromMe
	writetext FuchsiaCityTeacherText
	waitbutton
	closetext
	end

.FuchsiaAlert:
	farwritetext OhHeyDerKiddoText
	showemote EMOTE_SHOCK, FUCHSIACITY_POKEFAN_M, 15
	farwritetext ImCallingtheCopsDerEh
	showemote EMOTE_SHOCK, PLAYER, 15
	waitbutton
	closetext
	setevent EVENT_FUCHSIA_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_FUCHSIA
	end

.GetAwayfromMe:
	farwritetext GetAwayFromMeEhText
	waitbutton
	closetext
	end

FuchsiaCitySign:
	jumptext FuchsiaCitySignText

FuchsiaGymSign:
	jumptext FuchsiaGymSignText

SafariZoneOfficeSign:
	checkevent EVENT_MAKING_FAKE_DOCS
	iffalse .SafariOfficeSignScript
	jumptext SafariZoneOfficeSign2Text

.SafariOfficeSignScript
	jumptext SafariZoneOfficeSignText

WardensHomeSign:
	jumptext WardensHomeSignText

SafariZoneClosedSign:
	checkevent EVENT_MAKING_FAKE_DOCS
	iffalse .SafariClosedSignScript
	jumptext SafariZoneOpenSignText

.SafariClosedSignScript
	jumptext SafariZoneClosedSignText

NoLitteringSign:
	jumptext NoLitteringSignText

FuchsiaCityPokecenterSign:
	jumpstd PokecenterSignScript

FuchsiaCityMartSign:
	jumpstd MartSignScript

FuchsiaCityFruitTree:
	fruittree FRUITTREE_FUCHSIA_CITY

FuchsiaTownCityPolice4Script:
	trainer OFFICER, JERICHO, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8, FuchsiaPoliceSeenText, FuchsiaPoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FuchsiaPoliceAfterBattleText
	waitbutton
	closetext
	end

FuchsiaTownCityPolice3Script:
	trainer OFFICER, GUARD, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7, FuchsiaPoliceSeenText, FuchsiaPoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FuchsiaPoliceAfterBattleText
	waitbutton
	closetext
	end

FuchsiaTownCityPolice2Script:
	trainer OFFICER, RAXIL, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6, FuchsiaPoliceSeenText, FuchsiaPoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FuchsiaPoliceAfterBattleText
	waitbutton
	closetext
	end

FuchsiaTownCityPolice1Script:
	trainer OFFICER, CITYPOLICE, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5, FuchsiaPoliceSeenText, FuchsiaPoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FuchsiaPoliceAfterBattleText
	waitbutton
	closetext
	end

FuchsiaJenny1Trainer:
	trainer OFFICER_JENNY, JENNY3, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1, FuchsiaPoliceSeenText, FuchsiaPoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FuchsiaJennyGossipText
	waitbutton
	closetext
	end

FuchsiaJenny2Script:
	faceplayer
	opentext
	checkitem KANTO_PAPERS
	iffalse .Arrest
	farwritetext JennyLetsSeeSomePapersText
	waitbutton
	writetext FuchsiaJennyGossipText
	waitbutton
	closetext
	end

.Arrest
	setevent EVENT_FUCHSIA_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_FUCHSIA
	playmusic MUSIC_OFFICER_ENCOUNTER
	farwritetext JennyOfficerStopRightThere
	waitbutton
	showemote EMOTE_SHOCK, PLAYER, 15
	farwritetext JennyOfficerSpendNextMonth
	waitbutton
	closetext
	setevent EVENT_DEPORTED_FROM_KANTO
	setevent EVENT_WARDEN_1
	clearevent EVENT_WARDEN_2
	playsound SFX_WARP_TO
	special FadeOutPalettes
	special AdvanceRTCForPrison
	waitsfx
	warp POKEMON_FAN_CLUB, 22, 3
	end

SafariPokemonScript:
	end

LaprasSign:
	checkevent EVENT_MAKING_FAKE_DOCS
	iftrue .ShowLapras
	sjump PokesignEnd

.ShowLapras
	opentext
	writetext FuchsiaLaprasText
	cry LAPRAS
	setval LAPRAS
	special ShowPokedexEntry
	closetext
	end


KangaskhanSign:
	checkevent EVENT_MAKING_FAKE_DOCS
	iftrue .ShowKangaskhan
	sjump PokesignEnd

.ShowKangaskhan
	opentext
	writetext FuchsiaKangaskhanText
	cry KANGASKHAN
	setval KANGASKHAN
	special ShowPokedexEntry
	closetext
	end

TaurosSign:
	checkevent EVENT_MAKING_FAKE_DOCS
	iftrue .ShowTauros
	sjump PokesignEnd

.ShowTauros
	opentext
	writetext FuchsiaTaurosText
	cry TAUROS
	setval TAUROS
	special ShowPokedexEntry
	closetext
	end

GyaradosSign:
	checkevent EVENT_MAKING_FAKE_DOCS
	iftrue .ShowGyarados
	sjump PokesignEnd

.ShowGyarados
	opentext
	writetext FuchsiaGyaradosText
	cry GYARADOS
	setval GYARADOS
	special ShowPokedexEntry
	closetext
	end

PokesignEnd:
	end

FuchsiaGyaradosText:
	text "GYARADOS thrashes"
	line "about in the water"
	cont "SPLAAASH!"

	para "It looks furious."
	line "Best admire it"
	cont "from a distance."
	done

FuchsiaTaurosText:
	text "TAUROS paws at"
	line "the ground."
	cont "HNNNGH!"

	para "It seems ready"
	line "to charge at"

	para "the slightest"
	line "provocation."
	done

FuchsiaKangaskhanText:
	text "KANGASKHAN gently"
	line "nuzzles its baby."
	cont "KRUU... KRUU..."

	para "Even the fiercest"
	line "Pokémon have"
	cont "a softer side."
	done

FuchsiaLaprasText:
	text "LAPRAS glides"
	line "across the water."
	cont "LAAA-AAAH!"

	para "Its beautiful song"
	line "echoes across"
	cont "the water."
	done

FuchsiaJennyGossipText:
	text "CITRINE JENNY"
	line "corrects my notes"
	cont "for fun, I swear."

	para "She loves big"
	line "words and long"
	cont "speeches."

	para "Nobody asked her"
	line "to be so fancy."
	done

FuchsiaPoliceSeenText:
	text "HEY! YOU!!!"

	para "STOP RIGHT THERE!"

	para "..."
	line "..."

	para "You're wanted by"
	line "the FUCHSIA"
	cont "POLICE!"

	para "..."
	line "..."

	para "You're under"
	line "arrest!"
	done

FuchsiaPoliceAfterBattleText:
	text "..."
	line "..."

	para "Well, you don't"
	line "have KANTO PAPERS"

	para "so I should call"
	line "for backup, but"
	cont "I'm impressed."

	para "Try to stay out of"
	line "trouble."
	done

FuchsiaPoliceWinText:
	text "On behalf of the"
	line "FUCHSIA POLICE"

	para "You're free to"
	line "go."
	done

FuchsiaCityYoungsterText:
	text "One of the ELITE"
	line "FOUR used to be"

	para "the LEADER of"
	line "FUCHSIA's GYM."

	para "..."
	line "..."

	para "Really? you battl-"
	line "ed him?"
	done

FuchsiaCityPokefanMText:
	text "KOGA's daughter"
	line "succeeded him as"

	para "the GYM LEADER"
	line "after he joined"
	cont "the ELITE FOUR."

	para "..."
	line "..."

	para "Yeah, she's not"
	line "the same level of"
	cont "ninja as her dad."
	done

FuchsiaCityTeacherText:
	text "The SAFARI ZONE is"
	line "closed… It's sad,"

	para "considering it's"
	line "FUCHSIA's main"
	cont "attraction."

	para "The town was badly"
	line "bombed during the"
	cont "war."

	para "And Poachers came"
	line "to the SAFARI"
	cont "ZONE."

	para "When things finally"
	line "were back under"

	para "control, the ZONE"
	line "had to be shut for"
	cont "conservation."
	done

FuchsiaCitySignText:
	text "FUCHSIA CITY"

	para "Behold! It's"
	line "Passion Pink!"
	done

FuchsiaGymSignText:
	text "FUCHSIA CITY"
	line "#MON GYM"
	cont "LEADER: JANINE"

	para "The Poisonous"
	line "Ninja Master"
	done

SafariZoneOfficeSignText:
	text "There's a notice"
	line "here…"

	para "SAFARI ZONE OFFICE"
	line "is closed until"
	cont "further notice."

	para "Conservation"
	line "efforts remain"
	cont "ongoing."

	para "FUCHSIA CAFE is"
	line "still open for"
	cont "business!"
	done

SafariZoneOfficeSign2Text:
	text "FUCHSIA CAFE is"
	line "open for business!"

	para "The SAFARI ZONE"
	line "OFFICE has moved"
	cont "next door."
	done

WardensHomeSignText:
	text "SAFARI ZONE"
	line "WARDEN'S HOME"
	done

SafariZoneOpenSignText:
	text "The SAFARI ZONE"
	line "has been reopened"

	para "on a limited"
	line "basis. Post-war"

	para "conservation"
	line "efforts remain"
	cont "ongoing."

	para "-Safari Warden."
	done


SafariZoneClosedSignText:
	text "The SAFARI ZONE"
	line "is under strict"
	cont "surveillance."

	para "Trespassers will"
	line "be penalized, and"
	
	para "have their citizen"
	line "ship revoked."
	done

NoLitteringSignText:
	text "No littering."

	para "Please take your"
	line "waste with you."

	para "Thank you for"
	line "helping FUCHSIA"

	para "CITY work towards"
	line "SUSTAINABILITY."

	para "FUCHSIA CITY,"
	line "Where even Pink"
	cont "can be Green!"
	done

FuchsiaCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 11, FUCHSIA_MART, 2
	warp_event 22, 13, SAFARI_ZONE_MAIN_OFFICE, 1
	warp_event  8, 27, FUCHSIA_GYM, 1
	warp_event 11, 27, BILLS_BROTHERS_HOUSE, 1
	warp_event 19, 27, FUCHSIA_POKECENTER_1F, 1
	warp_event 31, 13, SAFARI_ZONE_WARDENS_HOME, 1
	warp_event 18,  3, SAFARI_ZONE_FUCHSIA_GATE_BETA, 3 ; inaccessible
	warp_event 37, 22, ROUTE_15_FUCHSIA_GATE, 1
	warp_event 37, 23, ROUTE_15_FUCHSIA_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 23, 29, BGEVENT_READ, FuchsiaCitySign
	bg_event  3, 27, BGEVENT_READ, FuchsiaGymSign
	bg_event 21, 17, BGEVENT_READ, SafariZoneOfficeSign
	bg_event 33, 17, BGEVENT_READ, WardensHomeSign
	bg_event 17,  5, BGEVENT_READ, SafariZoneClosedSign
	bg_event 13, 11, BGEVENT_READ, NoLitteringSign
	bg_event 20, 27, BGEVENT_READ, FuchsiaCityPokecenterSign
	bg_event 10, 11, BGEVENT_READ, FuchsiaCityMartSign
	bg_event  5,  7, BGEVENT_READ, LaprasSign
	bg_event 31,  7, BGEVENT_READ, KangaskhanSign
	bg_event  9, 19, BGEVENT_READ, TaurosSign
	bg_event 27, 29, BGEVENT_READ, GyaradosSign

	def_object_events
	object_event 23, 20, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, FuchsiaCityYoungster, -1
	object_event  4, 11, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 2, 3, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, FuchsiaCityPokefanM, -1
	object_event 16, 16, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 2, 4, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FuchsiaCityTeacher, EVENT_FUCHSIA_ALERT
	object_event 32, 14, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, FuchsiaCityFruitTree, -1
	object_event 18, 28, SPRITE_OFFICER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, FuchsiaTownCityPolice1Script, EVENT_BEAT_CITY_POLICE_FUCHSIA
	object_event 35, 22, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, FuchsiaTownCityPolice2Script, EVENT_BEAT_CITY_POLICE_FUCHSIA
	object_event 16, 15, SPRITE_OFFICER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, FuchsiaTownCityPolice3Script, EVENT_BEAT_CITY_POLICE_FUCHSIA
	object_event  7, 21, SPRITE_OFFICER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, FuchsiaTownCityPolice4Script, EVENT_BEAT_CITY_POLICE_FUCHSIA
	object_event  8, 29, SPRITE_OFFICER_JENNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, FuchsiaJenny1Trainer, EVENT_BEAT_CITY_POLICE_FUCHSIA
	object_event  9, 29, SPRITE_OFFICER_JENNY, SPRITEMOVEDATA_WANDER, 3, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, FuchsiaJenny2Script, EVENT_FUCHSIA_ALERT
	object_event  5,  5, SPRITE_LAPRAS, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SafariPokemonScript, EVENT_SAFARI_POKEMON_OUT
	object_event 29,  5, SPRITE_KANGASKHAN, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SafariPokemonScript, EVENT_SAFARI_POKEMON_OUT
	object_event  9, 17, SPRITE_TAUROS, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SafariPokemonScript, EVENT_SAFARI_POKEMON_OUT
	object_event 27, 26, SPRITE_GYARADOS, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SafariPokemonScript, EVENT_SAFARI_POKEMON_OUT
