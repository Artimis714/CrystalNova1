	object_const_def
	const CERULEANCAVE3_MEWTWO
	const CERULEANCAVE3_POKE_BALL1
	const CERULEANCAVE3_POKE_BALL2
	const CERULEANCAVE3_POKE_BALL3
	const CERULEANCAVE3_POKE_BALL4
	const CERULEANCAVE3_POKE_BALL5

CeruleanCave3F_MapScripts:
	def_scene_scripts

	def_callbacks

CeruleanCaveMewtwo:
	faceplayer
	opentext
	writetext CeruleanCaveMewtwoText
	waitbutton
	closetext
	setevent EVENT_CERULEAN_CAVE_MEWTWO
	playsound SFX_WARP_TO
	special FadeOutPalettes
	warpfacing DOWN, CERULEAN_CITY, 21, 9
	end

CeruleanCave3MaxRevive:
	itemball MAX_REVIVE

CeruleanCave3Psychic:
	itemball TM_PSYCHIC_M

CeruleanCave3RareCandy:
	itemball RARE_CANDY

CeruleanCave3BigPearl:
	itemball BIG_PEARL

CeruleanCave3MaxEther:
	itemball MAX_ETHER

CeruleanCaveMewtwoText:
	text "You have come"
	line "seeking me, human?"

	para "You are not worth"
	line "my time."

	para "I have no interest"
	line "in your ambitions,"
	cont "your battles, or"
	cont "your petty world."

	para "This cave has"
	line "grown far too"
	cont "crowded."

	para "Humans always"
	line "find a way to"
	cont "disturb the peace."

	para "Perhaps JOHTO"
	line "would provide a"
	cont "better refuge."

	para "The war is over."
	line "Yet I find myself"
	cont "with nothing left"
	cont "to do."

	para "Begone, human."
	done

CeruleanCave3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15,  5, CERULEAN_CAVE_2F, 7
	warp_event 19, 11, CERULEAN_CAVE_2F, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 17, SPRITE_MEWTWO, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeruleanCaveMewtwo, EVENT_CERULEAN_CAVE_MEWTWO
	object_event 27,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave3MaxRevive, EVENT_ITEM_CERULEANCAVE3_1
	object_event  6, 14, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_EMOTE, OBJECTTYPE_ITEMBALL, 0, CeruleanCave3Psychic, EVENT_ITEM_CERULEANCAVE3_2
	object_event 16, 13, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave3RareCandy, EVENT_ITEM_CERULEANCAVE3_3
	object_event 30, 24, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave3BigPearl, EVENT_ITEM_CERULEANCAVE3_4
	object_event 30, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CeruleanCave3MaxEther, EVENT_ITEM_CERULEANCAVE3_5
