	object_const_def
	const SAFARI_ZONE_POKE_BALL1
	const SAFARI_ZONE_POKE_BALL2
	const SAFARI_ZONE_POKE_BALL3
	const SAFARI_ZONE_POKE_BALL4
	const SAFARI_ZONE_POKE_BALL5
	const SAFARI_ZONE_POKE_BALL6
	const SAFARI_ZONE_POKE_BALL7

SafariZoneBeta_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneSuperRepel:
	itemball SUPER_REPEL

SafariZoneHyperPotion:
	itemball HYPER_POTION

SafariZoneFullHeal:
	itemball FULL_HEAL

SafariZoneUltraBall:
	itemball ULTRA_BALL

SafariZoneXAttack:
	itemball X_ATTACK

SafariZoneRevive:
	itemball REVIVE

SafariZoneNugget:
	itemball NUGGET

SafariZoneBeta_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 19, 37, SAFARI_ZONE_FUCHSIA_GATE_BETA, 1
	warp_event 20, 37, SAFARI_ZONE_FUCHSIA_GATE_BETA, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 26, 39, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SafariZoneSuperRepel, EVENT_ITEM_SAFARI_ZONE_1
	object_event 26,  1, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SafariZoneHyperPotion, EVENT_ITEM_SAFARI_ZONE_2
	object_event  0, 34, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SafariZoneFullHeal, EVENT_ITEM_SAFARI_ZONE_3
	object_event 18,  8, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SafariZoneUltraBall, EVENT_ITEM_SAFARI_ZONE_4
	object_event 30, 18, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SafariZoneXAttack, EVENT_ITEM_SAFARI_ZONE_5
	object_event 39,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SafariZoneRevive, EVENT_ITEM_SAFARI_ZONE_6
	object_event 32, 38, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SafariZoneNugget, EVENT_ITEM_SAFARI_ZONE_7
