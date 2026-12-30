	object_const_def
	const MOSS_RUINS_TROPHY

MossCaveRuins_MapScripts:
	def_scene_scripts

	def_callbacks

KasaUnownScript:
	opentext
	farwritetext StrangmarkingsText
	setval UNOWNWORDS_KASA
	special DisplayUnownWords
	closetext
	end

TimeUnownScript:
	opentext
	farwritetext StrangmarkingsText
	setval UNOWNWORDS_TIME
	special DisplayUnownWords
	closetext
	end

MossRuinsAncientRelic:
	itemball ANCIENTRELIC

MossCaveRuins_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  3, MOSS_CAVE, 2
	warp_event  3,  6, MOSS_CAVE, 3
	warp_event  4,  6, MOSS_CAVE, 4
	
	def_coord_events

	def_bg_events
	bg_event 3, 0, BGEVENT_READ, KasaUnownScript
	bg_event 4, 0, BGEVENT_READ, TimeUnownScript

	def_object_events
	object_event  7,  2, SPRITE_SILVER_TROPHY, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_ITEMBALL, 0, MossRuinsAncientRelic, EVENT_ITEM_MOSS_RUINS
