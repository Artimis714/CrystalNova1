	object_const_def
	const CITRINECITY_YOUNGSTER
	const CITRINECITY_GENTLEMAN
	const CITRINECITY_BEAUTY
	const CITRINECITY_LASS
	const CITRINECITY_CLERK
	const CITRINECITY_SCIENTIST
	const CITRINECITY_POKEFAN_F
	const CITRINECITY_BEAUTY2
	const CITRINECITY_COOLTRAINERM
	const CITRINECITY_JENNY1
	const CITRINECITY_JENNY2
	const CITRINECITY_OFFICER1
	const CITRINECITY_OFFICER2

CitrineCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CitrineCityFlypointCallback
	callback MAPCALLBACK_TILES, CitrineCityCheckLabDoorCallback

CitrineCityFlypointCallback:
	setflag ENGINE_FLYPOINT_CITRINE
	endcallback

CitrineCityCheckLabDoorCallback:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8
	iftrue .UnlockLabDoor
	changeblock 23, 21, $1F ; locked door
	endcallback

.UnlockLabDoor:
	changeblock 23, 21, $70 ; unlocked door
	endcallback

CitrineDoorBiomedicalScript:
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8
	iftrue .Open
	checkitem KEY_CHAIN
	iffalse .Locked
	checkevent EVENT_GOT_LAB_KEY
	iffalse .Locked

.Ask
	writetext CitrineDoorBiomedicalUnlockPromptText
	yesorno
	iffalse .Declined

.Unlock
	playsound SFX_TRANSACTION
	writetext CitrineDoorBiomedicalOpenedText
	waitbutton
	closetext
	changeblock 23, 21, $70 ; unlocked door
	reloadmappart
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8
	end

.Locked
	writetext CitrineDoorLockedText
	waitbutton
	closetext
	end

.Declined
	writetext CitrineDoorBiomedicalDeclinedText
	waitbutton
	closetext
	end

.Open
	writetext CitrineDoorBiomedicalIsOpenText
	waitbutton
	closetext
	end

CitrineCityHiddenNugget:
	hiddenitem NUGGET, EVENT_HIDDENITEM_CITRINE_1

CitrineCityHiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_HIDDENITEM_CITRINE_2

CitrineCityHiddenPearl:
	hiddenitem PEARL, EVENT_HIDDENITEM_CITRINE_3

CitrineCityHiddenPPUp:
	hiddenitem PP_UP, EVENT_HIDDENITEM_CITRINE_4

CitrineCityHiddenStardust:
	hiddenitem STARDUST, EVENT_HIDDENITEM_CITRINE_5

CitrineFloristSign:
	jumptext CitrineFloristSignText

CitrineMartSign:
	jumpstd MartSignScript

CitrinePokeCenterSign:
	jumpstd PokecenterSignScript

CitrineGameCornerSign: 
	jumptext CitrineGameCornerSignText

CitrineTrainerHouseScript:
	jumptext CitrineTrainerHouseText

CitrineLabsSign: 
	jumptext CitrineLabsSignText

CitrineMayorSign: 
	jumptext CitrineMayorSignText

CitrineDoorLockedScript:
	jumptext CitrineDoorLockedText

CitrineMoveTutorScript:
	jumptext CitrineMoveTutorText

CitrineCityNPC1:
	jumptextfaceplayer CitrineCityNPC1Text

CitrineCityNPC2:
	jumptextfaceplayer CitrineCityNPC2Text


CitrineCityNPC3:
	jumptextfaceplayer CitrineCityNPC3Text

CitrineCityNPC4:
	jumptextfaceplayer CitrineCityNPC4Text

CitrineCityNPC5:
	jumptextfaceplayer CitrineCityNPC5Text

CitrineCityNPC6:
	jumptextfaceplayer CitrineCityNPC6Text

CitrineCityNPC7:
	jumptextfaceplayer CitrineCityNPC7Text

CitrineCityMoveTutorNPC:
	jumptextfaceplayer CitrineCityMoveTutorNPCText

CitrineCityTrainerHouseNPC:
	jumptextfaceplayer CitrineCityTrainerHouseNPCText

CitrineJenny1Trainer:
	trainer OFFICER_JENNY, JENNY5, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1, CitrinePoliceSeenText, CitrinePoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CitrineJennyGossipText
	waitbutton
	closetext
	end

CitrineOfficer1Trainer:
	trainer OFFICER, JERICHO, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2, CitrinePoliceSeenText, CitrinePoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CitrineOfficerAfterBattleText
	waitbutton
	closetext
	end

CitrineOfficer2Trainer:
	trainer OFFICER, RAXIL, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3, CitrinePoliceSeenText, CitrinePoliceWinText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CitrineOfficerAfterBattleText
	waitbutton
	closetext
	end

CitrineJenny2Script:
	faceplayer
	opentext
	checkitem KANTO_PAPERS
	iffalse .Arrest
	farwritetext JennyLetsSeeSomePapersText
	waitbutton
	writetext CitrineJennyGossipText
	waitbutton
	closetext
	end

.Arrest
	setevent EVENT_CITRINE_ALERT
	clearevent EVENT_BEAT_CITY_POLICE_CITRINE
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

CitrinePoliceSeenText:
	text "HEY! YOU!!!"

	para "STOP RIGHT THERE!"

	para "..."
	line "..."

	para "You're wanted by"
	line "the CITRINE"
	cont "POLICE!"

	para "..."
	line "..."

	para "You're under"
	line "arrest!"
	done

CitrinePoliceWinText:
	text "On behalf of the"
	line "CITRINE POLICE"

	para "You're free to"
	line "go."
	done

CitrineJennyGossipText:
	text "PEWTER JENNY"
	line "calls me second"
	cont "best of the rest."

	para "I let her talk."

	para "She's just jealous"
	line "of my success."
	done

CitrineCityTrainerHouseNPCText:
	text "I've come all the"
	line "way from KANTO to"
	cont "try the TRAINER"
	cont "HOUSE."

	para "They say its"
	line "virtual battle"
	cont "assistant, CAL,"
	cont "can recreate your"
	cont "very own team!"

	para "I want to see how"
	line "my team measures"
	cont "up against itself!"
	done

CitrineDoorBiomedicalIsOpenText:
	text "The door is"
	line "already unlocked."
	done

CitrineCityMoveTutorNPCText:
	text "My #DEX says"
	line "some fully evolved"
	cont "POKéMON can learn"
	cont "powerful moves at"
	cont "surprisingly low"
	cont "levels."

	para "I came all the way"
	line "from KANTO to find"
	cont "the MOVE TUTOR."

	para "I can't wait to"
	line "see what my"
	cont "POKéMON can learn!"
	done

CitrineTrainerHouseText:
	text "TRAINER HOUSE"
	done

CitrineCityNPC1Text:
	text "This city never"
	line "seems to sleep!"

	para "There's always"
	line "someone arriving,"
	cont "someone leaving,"
	cont "or someone late"
	cont "for an appointment."
	done

CitrineCityNPC2Text:
	text "I've been visiting"
	line "the CASINO every"
	cont "evening this week."

	para "I keep telling"
	line "myself I'll stop"
	cont "after one more"
	cont "game."

	para "Funny how that"
	line "never happens!"
	done

CitrineCityNPC3Text:
	text "Have you visited"
	line "the flower shop?"

	para "The florist is"
	line "always looking"
	cont "for unusual"
	cont "leaves and flowers."

	para "I wonder what"
	line "they're making"
	cont "this time."
	done

CitrineCityNPC4Text:
	text "I came here from"
	line "JOHTO a few years"
	cont "ago."

	para "People here still"
	line "talk about the"
	cont "war sometimes."

	para "I suppose it"
	line "takes longer for"
	cont "some wounds to"
	cont "heal than others."
	done

CitrineCityNPC5Text:
	text "Working for the"
	line "regional office"
	cont "isn't as exciting"
	cont "as it sounds."

	para "Forms, meetings,"
	line "more forms..."

	para "Still, it's nice"
	line "knowing decisions"
	cont "about our region"
	cont "are made here."
	done

CitrineCityNPC6Text:
	text "They won't let me"
	line "inside the bio-"
	cont "medical facility."

	para "I've tried asking"
	line "about it, but"
	cont "nobody seems to"
	cont "know much."

	para "Perhaps that's"
	line "the whole point."
	done

CitrineCityNPC7Text:
	text "I used to think"
	line "I'd travel the"
	cont "world someday."

	para "Then I visited"
	line "CITRINE CITY and"
	cont "found more things"
	cont "to do than I could"
	cont "possibly manage!"

	para "Maybe I'll start"
	line "with somewhere"
	cont "a little closer."
	done

CitrineFloristSignText:
	text "CITRINE FLORIST"
	line "There's a notice"

	para "Seeking Metalic"
	line "leaves for special"
	cont "arrangement."

	para "Will trade RARE"
	line "CANDIES!"
	done

CitrineOfficerAfterBattleText:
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

CitrineGameCornerSignText:
	text "CITRINE CASINO"
	line "Try your luck!"
	done

CitrineLabsSignText: 
	text "KANTO BIOMEDICAL"
	line "RESEARCH FACILITY"

	para "ACCESS RESTRICTED"
	done

CitrineMayorSignText:
	text "SEVII REGIONAL"
	line "ADMINISTRATIVE"
	cont "OFFICE"
	done

CitrineDoorLockedText:
	text "It's locked."
	done

CitrineMoveTutorText:
	text "MOVE TUTOR"

	para "Unlock your #-"
	line "MON's Hidden"
	cont "potential!"
	done

CitrineDoorBiomedicalUnlockPromptText:
	text "The door is"
	line "locked."

	para "Would you like to"
	line "unlock it with the"
	cont "LABORATORY KEY?"
	done

CitrineDoorBiomedicalDeclinedText:
	text "Better not to"
	line "go in."
	done

CitrineDoorBiomedicalOpenedText:
	text "<PLAYER> unlocked"
	line "the CITRINE LAB!"
	done

CitrineCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 25, 29, CITRINE_POKECENTER, 1
	warp_event  4, 38, CORAL_CITRINE_GATE, 3
	warp_event  4, 39, CORAL_CITRINE_GATE, 4
	warp_event 35, 38, CITRINE_GREEN_GATE, 1
	warp_event 35, 39, CITRINE_GREEN_GATE, 2
	warp_event 19, 39, CITRINE_MART, 1
	warp_event 31, 15, CITRINE_FLORIST, 1
	warp_event  7, 31, CITRINE_HOUSE_1, 1
	warp_event  7, 23, CITRINE_HOUSE_2, 1
	warp_event 25, 11, CITRINE_HOUSE_3, 1
	warp_event  7, 11, CITRINE_HOUSE_4, 1
	warp_event 33, 27, CITRINE_HOUSE_5, 1
	warp_event 29, 39, CITRINE_HOUSE_6, 1
	warp_event 13, 21, CITRINE_GAMECORNER, 1
	warp_event 13, 11, MOVE_DELETERS_HOUSE, 1
	warp_event 19, 29, TRAINER_HOUSE_1F, 1
	warp_event 23, 21, CITRINE_LAB, 2
	warp_event 23, 22, CITRINE_LAB, 2
	warp_event 19, 11, CITRINE_MAYOR_1F, 1
	warp_event 20,  5, CITRINE_MAYOR_2F, 2
	warp_event 21,  5, CITRINE_MAYOR_2F, 2

	def_coord_events

	def_bg_events
	bg_event 32, 16, BGEVENT_READ, CitrineFloristSign
	bg_event 20, 39, BGEVENT_READ, CitrineMartSign
	bg_event 26, 29, BGEVENT_READ, CitrinePokeCenterSign
	bg_event 14, 22, BGEVENT_READ, CitrineGameCornerSign
	bg_event 24, 22, BGEVENT_READ, CitrineLabsSign
	bg_event 20, 12, BGEVENT_READ, CitrineMayorSign
	bg_event 14, 12, BGEVENT_READ, CitrineMoveTutorScript
	bg_event 20, 30, BGEVENT_READ, CitrineTrainerHouseScript
	bg_event  5, 15, BGEVENT_UP, CitrineDoorLockedScript
	bg_event  7, 19, BGEVENT_UP, CitrineDoorLockedScript
	bg_event  5, 27, BGEVENT_UP, CitrineDoorLockedScript
	bg_event 11, 33, BGEVENT_UP, CitrineDoorLockedScript
	bg_event 11, 39, BGEVENT_UP, CitrineDoorLockedScript
	bg_event 29, 33, BGEVENT_UP, CitrineDoorLockedScript
	bg_event 31, 23, BGEVENT_UP, CitrineDoorLockedScript
	bg_event 33, 19, BGEVENT_UP, CitrineDoorLockedScript
	bg_event 23, 21, BGEVENT_UP, CitrineDoorBiomedicalScript
	bg_event 21, 20, BGEVENT_ITEM, CitrineCityHiddenNugget
	bg_event 27,  4, BGEVENT_ITEM, CitrineCityHiddenRareCandy
	bg_event 22, 10, BGEVENT_ITEM, CitrineCityHiddenPearl
	bg_event 11, 10, BGEVENT_ITEM, CitrineCityHiddenPPUp
	bg_event 36, 36, BGEVENT_ITEM, CitrineCityHiddenStardust


	def_object_events
	object_event 10, 28, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, DAY, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CitrineCityNPC1, -1
	object_event 18, 20, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 3, -1, MORN, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CitrineCityNPC2, -1
	object_event 15, 38, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, MORN | DAY, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CitrineCityNPC3, -1
	object_event 32, 21, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CitrineCityNPC4, -1
	object_event 21, 13, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, DAY, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CitrineCityNPC5, -1
	object_event 22, 24, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CitrineCityNPC6, -1
	object_event 26, 32, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, MORN | DAY, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CitrineCityNPC7, -1
	object_event 14, 14, SPRITE_BEAUTY, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 0, CitrineCityMoveTutorNPC, -1
	object_event 15, 31, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 3, -1, MORN | DAY, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CitrineCityTrainerHouseNPC, -1
	object_event 28, 30, SPRITE_OFFICER_JENNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 3, CitrineJenny1Trainer, EVENT_BEAT_CITY_POLICE_CITRINE
	object_event 29, 30, SPRITE_OFFICER_JENNY, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, CitrineJenny2Script, EVENT_CITRINE_ALERT
	object_event 18, 13, SPRITE_OFFICER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 2, CitrineOfficer1Trainer, EVENT_BEAT_CITY_POLICE_CITRINE
	object_event 17, 22, SPRITE_OFFICER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 3, CitrineOfficer2Trainer, EVENT_BEAT_CITY_POLICE_CITRINE

