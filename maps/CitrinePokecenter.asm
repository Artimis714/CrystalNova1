	object_const_def
	const CITRINEPOKECENTER_NURSE
	const CITRINEPOKECENTER_GENTLEMAN
	const CITRINEPOKECENTER_LASS
	const CITRINEPOKECENTER_OFFICER

CitrinePokecenter_MapScripts:
	def_scene_scripts

	def_callbacks

CitrinePokeCenterNurseScript:
	checkitem KANTO_PAPERS
	iffalse .YouDontBelong
	jumpstd PokecenterNurseScript

.YouDontBelong:
	opentext
	writetext CitrinePokeCentreCallAuthoritiestext
	waitbutton
	showemote EMOTE_SHOCK, CITRINEPOKECENTER_OFFICER, 15
	turnobject CITRINEPOKECENTER_OFFICER, LEFT
	turnobject PLAYER, RIGHT
	sjump CitrinePokecenterArrestScript

OfficerCitrinePokeScript:
	faceplayer
	opentext
	checkitem KANTO_PAPERS
	iffalse .UnderArrest
	clearevent EVENT_CITRINE_ALERT
	setevent EVENT_BEAT_CITY_POLICE_CITRINE
	farwritetext SeviiOfficerHaveaNiceDay
	closetext
	end

.UnderArrest:
	sjump CitrinePokecenterArrestScript


CitrinePokecenterArrestScript:
	setevent EVENT_CITRINE_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_CITRINE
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

CitrinePokecenterNPC1:
	jumptextfaceplayer CitrinePokecenterNPC1Text

CitrinePokecenterNPC2:
	jumptextfaceplayer CitrinePokecenterNPC2Text

CitrinePokecenterNPC2Text:
	text "My POKéMON gets"
	line "nervous whenever"
	cont "we visit a new"
	cont "town."

	para "I think it likes"
	line "the familiar"
	cont "sounds and smells"
	cont "of this place."
	done

CitrinePokecenterNPC1Text:
	text "I travel around"
	line "the SEVII region"
	cont "quite often."

	para "It's nice to know"
	line "there's always a"
	cont "#MON CENTER"
	cont "nearby when you"
	cont "need one."
	done

CitrinePokeCentreCallAuthoritiestext:
	text "Welcome to the"
	line "CITRINE CITY"
	cont "#MON CENTER."

	para "May I see your"
	line "proof of KANTO"
	cont "CITIZENSHIP."

	para "..."
	line "..."

	para "Ugh, such a pain."
	line "Security, take"
	cont "care of this kid."
	done


CitrinePokecenter_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, CITRINE_CITY, 1
	warp_event  4,  7, CITRINE_CITY, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CitrinePokeCenterNurseScript, -1
	object_event  7,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CitrinePokecenterNPC1, -1
	object_event  8,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CitrinePokecenterNPC2, -1
	object_event  4,  3, SPRITE_OFFICER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OfficerCitrinePokeScript, -1