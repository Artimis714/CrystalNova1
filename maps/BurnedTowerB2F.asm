	object_const_def
	const BURNEDTOWER_FEATHER

BurnedTowerB2F_MapScripts:
	def_scene_scripts

	def_callbacks

BurnedTowerRainbowWing:
	itemball RAINBOW_WING

BurnedTowerB2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  4, BURNED_TOWER_B1F, 7
	warp_event  2,  5, BURNED_TOWER_B1F, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_FEATHER, SPRITEMOVEDATA_STILL,  0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_ITEMBALL, 0, BurnedTowerRainbowWing, EVENT_GOT_RAINBOW_WING
