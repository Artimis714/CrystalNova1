	object_const_def
	const MOSSISLE_FISHER
	const MOSSISLE_LASS
	const MOSSISLE_SAGE
	const MOSSISLE_JENNY1
	const MOSSISLE_JENNY2
	const MOSSISLE_OFFICER1

MossIsle_MapScripts:
	def_scene_scripts

	def_callbacks

MossIsleFisher:
	jumptextfaceplayer MossIsleFisherText

MossIsleLass:
	jumptextfaceplayer MossIsleLassText

MossIsleSage:
	jumptextfaceplayer MossIsleSageText

MossPokeCenterSign:
	jumpstd PokecenterSignScript

MossCaveSign:
	jumptext MossCaveSignText

MossIsleHiddenTinymushroom:
	hiddenitem TINYMUSHROOM, EVENT_HIDDENITEM_MOSS_1

MossIsleHiddenBigMushroom:
	hiddenitem BIG_MUSHROOM, EVENT_HIDDENITEM_MOSS_2

MossIsleHiddenSilverLeaf:
	hiddenitem GOLD_LEAF, EVENT_HIDDENITEM_MOSS_3

MossOfficer1Trainer:
	trainer OFFICER, GUARD, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2, MossPoliceSeenText, MossPoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MossOfficerAfterBattle
	waitbutton
	closetext
	end

MossJenny1Trainer:
	trainer OFFICER_JENNY, JENNY2, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1, MossPoliceSeenText, MossPoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MossJennyGossipText
	waitbutton
	closetext
	end

MossJenny2Script:
	faceplayer
	opentext
	checkitem KANTO_PAPERS
	iffalse .Arrest
	farwritetext JennyLetsSeeSomePapersText
	waitbutton
	writetext MossJennyGossipText
	waitbutton
	closetext
	end

.Arrest
	setevent EVENT_MOSS_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_MOSS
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

MossJennyGossipText:
	text "CELADON JENNY"
	line "acts so high and"
	cont "mighty."

	para "She won't even"
	line "pour her own tea."

	para "I think she likes"
	line "being important."
	done

MossPoliceSeenText:
	text "HEY! YOU!!!"

	para "STOP RIGHT THERE!"

	para "..."
	line "..."

	para "You're wanted by"
	line "the MOSS POLICE!"

	para "..."
	line "..."

	para "You're under"
	line "arrest!"
	done

MossPoliceWinText:
	text "On behalf of the"
	line "MOSS POLICE"

	para "You're free to"
	line "go."
	done

MossIsleFisherText:
	text "The waters around"
	line "MOSS ISLE are"
	cont "usually pretty"
	cont "quiet."

	para "I prefer fishing"
	line "here to going all"
	cont "the way to CITRINE."

	para "Besides, the"
	line "forest gives us"
	cont "plenty of shade"
	cont "when the sun gets"
	cont "too hot!"
	done

MossIsleLassText:
	text "I love walking"
	line "through the forest."

	para "There's something"
	line "about the trees"
	cont "here that makes"
	cont "everything feel"
	cont "so peaceful."

	para "I wish visitors"
	line "would remember"
	cont "that it's a special"
	cont "place to us."
	done

MossIsleSageText:
	text "This island has"
	line "been our home for"
	cont "generations."

	para "People come and"
	line "go, but the forest"
	cont "remains."

	para "Some things are"
	line "worth protecting,"
	cont "even when nobody"
	cont "else understands"
	cont "their importance."
	done

MossOfficerAfterBattle:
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

MossCaveSignText:
	text "<PKMN> TRAINER GREEN"
	done

MossIsle_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15,  5, ROUTE_19_FUCHSIA_GATE, 3
	warp_event  7, 17, MOSS_POKECENTER, 1
	warp_event 24, 13, MOSS_CAVE, 1
	warp_event 14, 23, MOSS_GREEN_GATE, 1
	warp_event 15, 23, MOSS_GREEN_GATE, 2
	warp_event 25, 18, MOSS_WHISPER_GATE, 1
	warp_event 25, 19, MOSS_WHISPER_GATE, 2
	warp_event  9,  7, MOSS_HOUSE_1, 1
	warp_event  5,  5, MOSS_HOUSE_2, 1
	warp_event 19, 17, BREAKWATER_HOUSE2, 1

	def_coord_events

	def_bg_events
	bg_event  8, 17, BGEVENT_READ, MossPokeCenterSign
	bg_event 20, 18, BGEVENT_READ, MossCaveSign
	bg_event 20, 12, BGEVENT_ITEM, MossIsleHiddenTinymushroom
	bg_event  5, 16, BGEVENT_ITEM, MossIsleHiddenBigMushroom
	bg_event  9,  5, BGEVENT_ITEM, MossIsleHiddenSilverLeaf

	def_object_events
	object_event 15,  9, SPRITE_FISHER, SPRITEMOVEDATA_WALK_UP_DOWN, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MossIsleFisher, -1
	object_event 10,  9, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MossIsleLass, -1
	object_event 10, 16, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, MossIsleSage, -1
	object_event 17, 17, SPRITE_OFFICER_JENNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 4, MossJenny1Trainer, EVENT_BEAT_CITY_POLICE_MOSS
	object_event 17, 16, SPRITE_OFFICER_JENNY, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, MossJenny2Script, EVENT_MOSS_ALERT
	object_event 12, 20, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 4, MossOfficer1Trainer, EVENT_BEAT_CITY_POLICE_MOSS
