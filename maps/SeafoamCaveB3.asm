	object_const_def
	const SEAFOAM3_LORELEI1
	const SEAFOAM3_POKE_BALL1

SeafoamCaveB3_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Seafoam3LoreleiCallback

Seafoam3LoreleiCallback:
	disappear SEAFOAM3_LORELEI1

	checkevent EVENT_BEAT_BOARDER_ALVIN
	iffalse .HideLorelei
	checkevent EVENT_BEAT_BOARDER_MARCUS
	iffalse .HideLorelei
	checkevent EVENT_BEAT_BOARDER_PIERCE
	iffalse .HideLorelei
	checkevent EVENT_BEAT_BOARDER_FLOYD
	iffalse .HideLorelei
	checkevent EVENT_BEAT_SKIER_AMELIA
	iffalse .HideLorelei
	checkevent EVENT_BEAT_SKIER_FELICIA
	iffalse .HideLorelei
	checkevent EVENT_BEAT_SKIER_ROSALIE
	iffalse .HideLorelei
	checkevent EVENT_BEAT_SKIER_VIOLET
	iffalse .HideLorelei
	checkevent EVENT_BEAT_SEAFOAM_LORELEI
	iftrue .HideLorelei

	appear SEAFOAM3_LORELEI1
	endcallback

.HideLorelei:
	endcallback

Seafoam3SuperPotion:
	itemball TEMPEST_BALL, 2

TrainerLoreleiLorelei1:
	trainer LORELEI, LORELEI1, EVENT_BEAT_SEAFOAM_LORELEI, LoreleiLorelei1SeenText, LoreleiLorelei1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext LoreleiLorelei1AfterBattleText
	waitbutton
	closetext
	end

LoreleiLorelei1SeenText:
	text "So. A trainer"
	line "from Johto."
	para "How unfortunate."
	line "For both of us."
	done

LoreleiLorelei1BeatenText:
	text "I have grown"
	line "rather rusty."
	done

LoreleiLorelei1AfterBattleText:
	text "I once served"
	line "Kanto proudly."

	para "Then came the"
	line "questioning."

	para "They called me"
	line "a traitor."

	para "I had refused"
	line "to look away."

	para "Lance destroyed"
	line "the Archives."

	para "That was too"
	line "much for me."

	para "I fled with"
	line "those I could."

	para "We have lived"
	line "in hiding since."

	text "..."
	line "..."

	para "You have been"
	line "to the ruins?"

	para "You saw them?"
	line "The shades of"
	cont "those he killed?"

	para "Then you know"
	line "why I left."
	done

SeafoamCaveB3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 13, 26, SEAFOAM_CAVE_B2, 11
	warp_event 16, 26, SEAFOAM_CAVE_B2, 12
	warp_event 19,  7, SEAFOAM_CAVE_B2, 13

	def_coord_events

	def_bg_events

	def_object_events
	object_event 18,  6, SPRITE_LORELEI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerLoreleiLorelei1, EVENT_SEAFOAM_LORELEI_HIDDEN
	object_event 17,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Seafoam3SuperPotion, EVENT_ITEM_SEAFOAM3
