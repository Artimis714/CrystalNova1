	object_const_def
	const SEVII_KEY_POKE_BALL1
	const SEVII_KEY_POKE_BALL2
	const SEVII_KEY_POKE_BALL3

BreakwaterLighthouseObservationDeck_MapScripts:
	def_scene_scripts

	def_callbacks

SeviiKeyUltraBall:
	itemball ULTRA_BALL

SeviiKeyFullRestore:
	itemball FULL_RESTORE

SeviiKeyNugget:
	itemball NUGGET

BreakwaterLighthouseObservationDeck_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17,  3, PALLET_TOWN, 4
	warp_event 13, 13, ROUTE_21, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeviiKeyUltraBall, EVENT_ITEM_SEVII_KEY_1
	object_event  9,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeviiKeyFullRestore, EVENT_ITEM_SEVII_KEY_2
	object_event  9,  8, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeviiKeyNugget, EVENT_ITEM_SEVII_KEY_3
