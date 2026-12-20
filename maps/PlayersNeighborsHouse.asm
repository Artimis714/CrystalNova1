	object_const_def
	const PLAYERSNEIGHBORSHOUSE_COOLTRAINER_F
	const PLAYERSNEIGHBORSHOUSE_POKEFAN_F

PlayersNeighborsHouse_MapScripts:
	def_scene_scripts

	def_callbacks

PlayersNeighborsDaughterScript:
	jumptextfaceplayer PlayersNeighborsDaughterText

PlayersNeighborScript:
	faceplayer
	opentext
	checkevent EVENT_SPOKE_TO_NEIGHBOUR
	iftrue .Thankyou
	checkevent EVENT_ELM_GOT_FUNDING
	iftrue .ProudofDaughter
	writetext PlayersNeighborText
	waitbutton
	closetext
	end

.ProudofDaughter
	writetext ProudofDaughterText
	waitbutton
	writetext ThankYouForFunds
	waitbutton
	setevent EVENT_ELM_GOT_FUNDING
	closetext
	end

.Thankyou
	writetext ThankYouForFunds
	waitbutton
	closetext
	end

PlayersNeighborsHouseBookshelfScript:
	jumpstd MagazineBookshelfScript

PlayersNeighborsHouseRadioScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue .NormalRadio
	checkevent EVENT_LISTENED_TO_INITIAL_RADIO
	iftrue .AbbreviatedRadio
	playmusic MUSIC_POKEMON_TALK
	opentext
	writetext PlayerNeighborRadioText1
	pause 45
	writetext PlayerNeighborRadioText2
	pause 45
	writetext PlayerNeighborRadioText3
	pause 45
	musicfadeout MUSIC_NEW_BARK_TOWN, 16
	writetext PlayerNeighborRadioText4
	pause 45
	closetext
	setevent EVENT_LISTENED_TO_INITIAL_RADIO
	end
.NormalRadio:
	jumpstd Radio1Script
.AbbreviatedRadio:
	opentext
	writetext PlayerNeighborRadioText4
	pause 45
	closetext
	end

PlayersNeighborsDaughterText:
	text "Did you know that"
	line "PROF.ELM has re-"
	cont "discovered the"

	para "long lost type"
	line "match ups!"

	para "That knowledge"
	line "was said to be"

	para "lost when KANTO"
	line "burned the GOLD-"
	cont "ENROD ARCHIVES."

	para "Damn, he's so"
	line "cool."

	para "My mom's going"
	line "to try to get"

	para "me an intern-"
	line "ship with him."
	done

ProudofDaughterText:
	text "My daughter was"
	line "hired as PROF.ELM's"
	cont "new assistant!!"

	para "It's been her dream"
	line "for years!"

	para "New funding came"
	line "in from KANTO."

	para "..."
	line "..."

	para "You secured the"
	line "new funding!?"
	done

ThankYouForFunds:
	text "<PLAYER>! We"
	line "can't thank you"
	cont "enough."

	para "Oh, your Mom must"
	line "be so proud."
	done

PlayersNeighborText:
	text "My daughter is"
	line "adamant about"

	para "becoming PROF."
	line "ELM's assistant."

	para "She really loves"
	line "#MON!"

	para "But then, so do I!"
	done

PlayerNeighborRadioText1:
	text "PROF.OAK'S #MON"
	line "TALK! Please tune"
	cont "in next time!"
	done

PlayerNeighborRadioText2:
	text "#MON CHANNEL!"
	done

PlayerNeighborRadioText3:
	text "This is DJ MARY,"
	line "your co-host!"
	done

PlayerNeighborRadioText4:
	text "#MON!"
	line "#MON CHANNEL…"
	done

PlayersNeighborsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, NEW_BARK_TOWN, 3
	warp_event  3,  7, NEW_BARK_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, PlayersNeighborsHouseBookshelfScript
	bg_event  1,  1, BGEVENT_READ, PlayersNeighborsHouseBookshelfScript
	bg_event  7,  1, BGEVENT_READ, PlayersNeighborsHouseRadioScript

	def_object_events
	object_event  2,  3, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, PlayersNeighborsDaughterScript, EVENT_ELM_GOT_FUNDING
	object_event  5,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PlayersNeighborScript, EVENT_PLAYERS_NEIGHBORS_HOUSE_NEIGHBOR
