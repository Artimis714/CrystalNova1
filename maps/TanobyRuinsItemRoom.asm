	object_const_def
	const TANOBY_SILVER_WING
	const TANOBY_GS_BALL

TanobyRuinsItemRoom_MapScripts:
	def_scene_scripts

	def_callbacks

TanobyWhirlUnown:
	opentext
	writetext strangmarkingstanoby3Text
	setval UNOWNWORDS_WHIRL
	special DisplayUnownWords
	closetext
	end

TanobyIlexUnown:
	opentext
	writetext strangmarkingstanoby3Text
	setval UNOWNWORDS_ILEX
	special DisplayUnownWords
	closetext
	end


TanobySilverWing:
	itemball SILVER_WING

TanobyGSBall:
	opentext
	verbosegiveitem GS_BALL
	iffalse .NoGiveItem
	playsound SFX_GET_TM
	setevent EVENT_TANOBY_GS_BALL
	setevent EVENT_KURTS_HOUSE_KURT_1
	setevent EVENT_KURTS_HOUSE_KURT_2
	setevent EVENT_KURTS_HOUSE_GRANDDAUGHTER_2
	clearflag ENGINE_KURT_MAKING_BALLS
	clearevent EVENT_GAVE_KURT_RED_APRICORN
	clearevent EVENT_GAVE_KURT_BLU_APRICORN
	clearevent EVENT_GAVE_KURT_YLW_APRICORN
	clearevent EVENT_GAVE_KURT_GRN_APRICORN
	clearevent EVENT_GAVE_KURT_WHT_APRICORN
	clearevent EVENT_GAVE_KURT_BLK_APRICORN
	clearevent EVENT_GAVE_KURT_PNK_APRICORN
	clearevent EVENT_KURTS_HOUSE_GRANDDAUGHTER_1
	waitbutton
	closetext
	disappear TANOBY_GS_BALL
	reloadmap
	end

.NoGiveItem
	writetext NoRoomGSText
	waitbutton
	closetext
	end
	

NoRoomGSText:
	text "You don't have"
	line "room for this!"
	done

strangmarkingstanoby3Text:
	text "I've seen markings"
	line "like this before"
	cont "in Alph."
	done

TanobyRuinsItemRoom_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  6, TANOBY_RUINS_2F, 2
	warp_event  4,  6, TANOBY_RUINS_2F, 2

	def_coord_events

	def_bg_events
	bg_event  2,  0, BGEVENT_READ, TanobyWhirlUnown
	bg_event  5,  0, BGEVENT_READ, TanobyIlexUnown

	def_object_events
	object_event  2,  2, SPRITE_FEATHER, SPRITEMOVEDATA_STILL,  0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_ITEMBALL, 0, TanobySilverWing, EVENT_TANOBY_SILVER_WING
	object_event  5,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL,  0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 0, TanobyGSBall, EVENT_TANOBY_GS_BALL