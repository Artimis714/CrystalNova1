	object_const_def
	const MOSSPOKECENTER_NURSE
	const MOSSPOKECENTER_FISHER
	const MOSSPOKECENTER_GRANNY
	const MOSSPOKECENTER_OFFICER

MossPokecenter_MapScripts:
	def_scene_scripts

	def_callbacks

MossPokeCenterNurseScript:
	checkitem KANTO_PAPERS
	iffalse .YouDontBelong
	jumpstd PokecenterNurseScript

.YouDontBelong:
	opentext
	writetext MossPokeCentreCallAuthoritiestext
	waitbutton
	showemote EMOTE_SHOCK, MOSSPOKECENTER_OFFICER, 15
	turnobject MOSSPOKECENTER_OFFICER, LEFT
	turnobject PLAYER, RIGHT
	sjump MossPokecenterArrestScript

OfficerMossPokeScript:
	faceplayer
	opentext
	checkitem KANTO_PAPERS
	iffalse .UnderArrest
	clearevent EVENT_MOSS_ALERT
	setevent EVENT_BEAT_CITY_POLICE_MOSS
	farwritetext SeviiOfficerHaveaNiceDay
	closetext
	end

.UnderArrest:
	sjump MossPokecenterArrestScript


MossPokecenterArrestScript:
	setevent EVENT_MOSS_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_MOSS
	playmusic MUSIC_OFFICER_ENCOUNTER
	farwritetext SeviiOfficerStopRightThere
	waitbutton
	showemote EMOTE_SHOCK, PLAYER, 15
	farwritetext SeviiOfficerSpendNextMonth
	waitbutton
	closetext
	setevent EVENT_DEPORTED_FROM_KANTO
	setevent EVENT_WARDEN_1
	clearevent EVENT_WARDEN_2
	special AdvanceRTCForPrison
	playsound SFX_WARP_TO
	special FadeOutPalettes
	waitsfx
	warp POKEMON_FAN_CLUB, 22, 3
	end

MossPokecenterFisher:
	jumptextfaceplayer MossPokecenterFisherText

MossPokecenterGranny:
	jumptextfaceplayer MossPokecenterGrannyText

MossPokecenterFisherText:
	text "I heard a strange"
	line "rumor from someone"
	cont "in CITRINE."
	
	para "They say AGATHA,"
	line "one of the former"

	para "ELITE FOUR, lives"
	line "somewhere in the"
	cont "forest here!"

	para "Can you imagine?"
	line "I'd never have"

	para "guessed someone"
	line "like that would"

	para "settle on a quiet"
	line "island like this."
	done

MossPokecenterGrannyText:
	text "People do love"
	line "to gossip about"
	cont "this island."

	para "I've heard that"
	line "AGATHA rumor too."

	para "I've lived here"
	line "most of my life,"

	para "and I can tell"
	line "you this much..."

	para "The forest has"
	line "always had its"
	cont "share of secrets."
	done

MossPokeCentreCallAuthoritiestext:
	text "Welcome to the"
	line "MOSS ISLE"
	cont "#MON CENTER."

	para "May I see your"
	line "proof of KANTO"
	cont "CITIZENSHIP."

	para "..."
	line "..."

	para "I am sorry to do"
	line "this, but I must"
	cont "call security."
	done

MossPokecenter_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 7, MOSS_ISLE, 2
	warp_event 4, 7, MOSS_ISLE, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MossPokeCenterNurseScript, -1
	object_event  8,  7, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MossPokecenterFisher, -1
	object_event  7,  5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MossPokecenterGranny, -1
	object_event  4,  3, SPRITE_OFFICER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OfficerMossPokeScript, -1