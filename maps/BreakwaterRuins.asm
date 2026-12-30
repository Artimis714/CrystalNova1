	object_const_def
	const BREAKWATER_RUINS_TROPHY
	const BREAKWATER_RUINS_POKE_BALL1
	const BREAKWATER_RUINS_POKE_BALL2
	const BREAKWATER_RUINS_POKE_BALL3
	const BREAKWATER_RUINS_POKE_BALL4

BreakwaterRuins_MapScripts:
	def_scene_scripts

	def_callbacks

MainoUnownWordsScript:
	opentext
	farwritetext StrangmarkingsText
	setval UNOWNWORDS_MAINO
	special DisplayUnownWords
	closetext
	end

BreakwaterRuinsAncientRelic:
	itemball ANCIENTRELIC

BreakwaterRuinsStarPiece:
	itemball STAR_PIECE

BreakwaterRuinsThickClub:
	itemball THICK_CLUB

BreakwaterRuinsBigNugget:
	itemball BIG_NUGGET

BreakwaterRuinsRevivalHerb:
	itemball REVIVAL_HERB, 4

BreakwaterRuins_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2, 11, BREAKWATER_LIGHTHOUSEB1, 2
	warp_event 37,  5, BREAKWATER_CAVE_1, 3

	def_coord_events

	def_bg_events
	bg_event 18,  0, BGEVENT_READ, MainoUnownWordsScript

	def_object_events
	object_event 11,  1, SPRITE_SILVER_TROPHY, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_ITEMBALL, 0, BreakwaterRuinsAncientRelic, EVENT_ITEM_BREAKWATER_RUINS_1
	object_event 11, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BreakwaterRuinsStarPiece, EVENT_ITEM_BREAKWATER_RUINS_2
	object_event  5, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BreakwaterRuinsThickClub, EVENT_ITEM_BREAKWATER_RUINS_3
	object_event 42,  9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BreakwaterRuinsBigNugget, EVENT_ITEM_BREAKWATER_RUINS_4
	object_event 42,  1, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BreakwaterRuinsRevivalHerb, EVENT_ITEM_BREAKWATER_RUINS_5
