	object_const_def
	const BURNEDTOWER_FEATHER

BurnedTowerB2F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, RainbowChamberLadderCallback

RainbowChamberLadderCallback:
	setevent EVENT_FOUNDATIONS_OF_BURNED_TOWER
	endcallback

TowerHoOhUnown:
	opentext
	farwritetext StrangmarkingsText
	setval UNOWNWORDS_HO_OH
	special DisplayUnownWords
	closetext
	end

BurnedTowerRainbowWing:
	itemball RAINBOW_WING

BurnedTowerB2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  4, BURNED_TOWER_B1F, 7
	warp_event  2,  5, BURNED_TOWER_B1F, 8

	def_coord_events

	def_bg_events
	bg_event 4, 0, BGEVENT_READ, TowerHoOhUnown

	def_object_events
	object_event  5,  2, SPRITE_FEATHER, SPRITEMOVEDATA_STILL,  0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_ITEMBALL, 0, BurnedTowerRainbowWing, EVENT_GOT_RAINBOW_WING
