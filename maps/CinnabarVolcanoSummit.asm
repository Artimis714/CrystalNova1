	object_const_def
	const VOLCANOSUMMIT_MOLTRES
	const VOLCANOSUMMIT_RED_ORB
	const VOLCANO4_POKE_BALL1
	const VOLCANO4_POKE_BALL2
	const VOLCANO4_POKE_BALL3

CinnabarVolcanoSummit_MapScripts:
	def_scene_scripts

	def_callbacks

VolcanoMoltresScript:
	opentext
	writetext VolcanoMoltresText
	cry MOLTRES
	pause 15
	closetext
	setevent EVENT_CINNABAR_MOLTRES
	loadwildmon MOLTRES, 40
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCESHINY
	startbattle
	clearevent EVENT_CINNABAR_RED_ORB
	disappear VOLCANOSUMMIT_MOLTRES
	appear VOLCANOSUMMIT_RED_ORB
	reloadmapafterbattle
	end

Volcano4Flamethrower:
	itemball TM_FLAMETHROWER

Volcano4RareCandy:
	itemball RARE_CANDY

Volcano4Nugget:
	itemball NUGGET

VolcanoRedOrbScript:
	itemball FIRE_ORB

VolcanoMoltresText:
	text "Ga yaoo!"
	done

CinnabarVolcanoSummit_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 21, 29, CINNABAR_VOLCANO_3F, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 21,  7, SPRITE_MOLTRES, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, VolcanoMoltresScript, EVENT_CINNABAR_MOLTRES
	object_event 21,  7, SPRITE_ORB, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_ITEMBALL, 0, VolcanoRedOrbScript, EVENT_CINNABAR_RED_ORB
	object_event 15,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_ITEMBALL, 0, Volcano4Flamethrower, EVENT_ITEM_VOLCANO4_1
	object_event 34, 21, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano4RareCandy, EVENT_ITEM_VOLCANO4_2
	object_event  5, 16, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Volcano4Nugget, EVENT_ITEM_VOLCANO4_3
