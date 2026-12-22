	object_const_def
	const CORAL_SEA_POKE_BALL1

Route19_MapScripts:
	def_scene_scripts

	def_callbacks


CarefulSwimmingSign:
	jumptext CarefulSwimmingSignText

CoralSeaRareItem:
	itemball PEARL

CarefulSwimmingSignText:
	text "SEAFOAM ISLAND"
	done


Route19_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  8, 15, SEAFOAM_CAVE_B1, 11


	def_coord_events

	def_bg_events
	bg_event 10, 18, BGEVENT_READ, CarefulSwimmingSign

	def_object_events
	object_event 14, 18, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CoralSeaRareItem, EVENT_ITEM_CORAL_SEA
