	object_const_def
	const PALLETTOWN_TEACHER
	const PALLETTOWN_FISHER
	const PALLETTOWN_OFFICER

PalletTown_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PalletTownFlypointCallback

PalletTownFlypointCallback:
	setflag ENGINE_FLYPOINT_PALLET
	endcallback

PalletTownTeacherScript:
	jumptextfaceplayer PalletTownTeacherText

PalletTownFisherScript:
	jumptextfaceplayer PalletTownFisherText

PalletTownSign:
	jumptext PalletTownSignText

RedsHouseSign:
	jumptext RedsHouseSignText

OaksLabSign:
	jumptext OaksLabSignText

BluesHouseSign:
	jumptext BluesHouseSignText

PalletTownOfficerScript:
	faceplayer
	opentext
	checkitem KANTO_PAPERS
	iftrue .YouCanPass
	checkevent EVENT_SPOKE_WITH_SEVII_GUARD
	iftrue .ArrestScript
	writetext BeatitKidtext
	waitbutton
	closetext
	setevent EVENT_SPOKE_WITH_SEVII_GUARD
	end

.ArrestScript
	playmusic MUSIC_OFFICER_ENCOUNTER
	writetext IsaidBeatitKidText
	waitbutton
	showemote EMOTE_SHOCK, PLAYER, 15
	farwritetext KantoOfficerSpendNextMonth
	waitbutton
	closetext
	setevent EVENT_VIRIDIAN_ALERT
	setevent EVENT_CINNABAR_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_VIRIDIAN
	clearevent EVENT_BEAT_CITY_POLICE_CINNABAR
	setevent EVENT_DEPORTED_FROM_KANTO
	setevent EVENT_WARDEN_1
	clearevent EVENT_WARDEN_2
	special AdvanceRTCForPrison
	playsound SFX_WARP_TO
	special FadeOutPalettes
	waitsfx
	warp POKEMON_FAN_CLUB, 22, 3
	end

.YouCanPass
	writetext YouCanPassText
	waitbutton
	closetext
	setevent EVENT_BEAT_CITY_POLICE_VIRIDIAN
	setevent EVENT_BEAT_CITY_POLICE_CINNABAR
	clearevent EVENT_VIRIDIAN_ALERT
	clearevent EVENT_CINNABAR_ALERT
	setevent EVENT_OAK_CLEARS_SEVII_GUARD
	playsound SFX_EXIT_BUILDING
	special FadeOutPalettes
	disappear PALLETTOWN_OFFICER
	waitsfx
	reloadmap
	end

BeatitKidtext:
	text "..."
	line "..."

	para "Yeah, this is the"
	line "road to SEVII."
	cont "What's it to you?"

	para "..."
	line "..."

	para "Well how about I"
	line "check your ID?"

	para "..."
	line "..."

	para "That's what I"
	line "thought."

	para "Beat it, kid."
	done

IsaidBeatitKidText:
	text "..."
	line "..."

	para "I said beat it."

	para "That bleeding"
	line "heart PROF.OAK"

	para "told me to look"
	line "the other way if"

	para "JOHTO scum comes"
	line "here."

	para "..."
	line "..."

	para "No, those weren't"
	line "his exact words."

	para "Kid, are you dumb?"
	line "I'm arresting you."
	done


YouCanPassText:
	text "..."
	line "..."

	para "Huh... you're the"
	line "kid who defeated" 
	cont "CHAMPION LANCE?"

	para "Well, fine you can"
	line "pass."

	para "..."
	line "..."

	para "Welcome to the"
	line "SEVII ISLES, kid."
	done

PalletTownTeacherText:
	text "I'm raising #-"
	line "MON too."

	para "They serve as my"
	line "private guards."
	done

PalletTownFisherText:
	text "Technology is"
	line "incredible!"

	para "You can now trade"
	line "#MON across"
	cont "time like e-mail."

	para "..."	
	line "..."

	para "That probably"
	line "breaks the laws"
	cont "of Physics."
	done

PalletTownSignText:
	text "PALLET TOWN"

	para "A Tranquil Setting"
	line "of Peace & Purity"
	done

RedsHouseSignText:
	text "RED'S HOUSE"
	done

OaksLabSignText:
	text "OAK #MON"
	line "RESEARCH LAB"
	done

BluesHouseSignText:
	text "BLUE'S HOUSE"
	done

PalletTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9,  5, REDS_HOUSE_1F, 1
	warp_event 17,  5, BLUES_HOUSE, 1
	warp_event 16, 11, OAKS_LAB, 1
	warp_event  8, 15, BREAKWATER_LIGHTHOUSE_OBV, 1

	def_coord_events

	def_bg_events
	bg_event 11,  9, BGEVENT_READ, PalletTownSign
	bg_event  7,  5, BGEVENT_READ, RedsHouseSign
	bg_event 17, 13, BGEVENT_READ, OaksLabSign
	bg_event 15,  5, BGEVENT_READ, BluesHouseSign

	def_object_events
	object_event  9,  7, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 3, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PalletTownTeacherScript, -1
	object_event 20,  7, SPRITE_FISHER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 4, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PalletTownFisherScript, -1
	object_event  8, 16, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PalletTownOfficerScript, EVENT_OAK_CLEARS_SEVII_GUARD
