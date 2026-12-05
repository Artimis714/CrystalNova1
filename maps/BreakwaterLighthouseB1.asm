	object_const_def

BreakwaterLighthouseB1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, BreakwaterHiddenPassCallback

BreakwaterHiddenPassCallback:
	checkevent EVENT_UNLOCKED_BREAKWATER_RUINS
	iftrue .DoorOpen
	changeblock 5, 9, $02
	endcallback

.DoorOpen
	changeblock 5, 9, $24
	endcallback

CreviceScript:
	opentext
	checkevent EVENT_UNLOCKED_BREAKWATER_RUINS
	iftrue .alreadyopen
	writetext ACreviceinTheRockText
	yesorno
	iffalse .End
	closetext
	showemote EMOTE_SHOCK, PLAYER, 20
	pause 20
	changeblock 5, 9, $24
	reloadmappart
	setevent EVENT_UNLOCKED_BREAKWATER_RUINS
	opentext 
	writetext CanProbsFitThrough
	waitbutton
	closetext
	end

.End
	writetext BetterNot
	waitbutton
	closetext
	end

.alreadyopen
	writetext AlreadyOpenText
	waitbutton
	closetext
	end

AlreadyOpenText:
	text "There's a crevice"
	line "between these"
	cont "rocks!"
	done

ACreviceinTheRockText:
	text "There's a narrow"
	line "crevice in the"
	cont "rock wall."

	para "It looks like"
	line "something might"
	cont "lie beyond it."

	para "Try squeezing"
	line "through?"
	done

CanProbsFitThrough:
	text "You manage to"
	line "widen the gap."

	para "You could probably"
	line "squeeze through"
	cont "now."
	done

BetterNot:
	text "Perhaps it's best"
	line "not to disturb"
	cont "the rock."
	done

BreakwaterLighthouseB1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 17, BREAKWATER_LIGHTHOUSEF1, 6
	warp_event  5,  9, BREAKWATER_RUINS, 1

	def_coord_events

	def_bg_events
	bg_event  5, 10, BGEVENT_READ, CreviceScript

	def_object_events
