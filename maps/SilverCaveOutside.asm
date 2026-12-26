	object_const_def
	const SILVERCAVEOUTSIDE_OAK
	const SILVERCAVEOUTSIDE_GREEN
	const SILVERCAVE_OUT_POKE_BALL1
	const SILVERCAVE_OUT_POKE_BALL2
	const SILVERCAVE_OUT_POKE_BALL3
	const SILVERCAVE_OUT_POKE_BALL4

SilverCaveOutside_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, SilverCaveOutsideFlypointCallback
	callback MAPCALLBACK_OBJECTS, GreenTrainerCallback

SilverCaveOutsideFlypointCallback:
	setflag ENGINE_FLYPOINT_SILVER_CAVE
	endcallback

GreenTrainerCallback:
	disappear SILVERCAVEOUTSIDE_GREEN
	checkevent EVENT_BEAT_TEMPEST_GREEN
	iffalse .HideGreen
	checkevent EVENT_BEAT_SILVER_GREEN
	iftrue .HideGreen
	appear SILVERCAVEOUTSIDE_GREEN
	endcallback

.HideGreen
	endcallback

MtSilverPokecenterSign:
	jumpstd PokecenterSignScript

MtSilverSign:
	jumptext MtSilverSignText

SilverCaveOutsideMaxPotion:
	itemball MAX_POTION, 2

SilverCaveOutsideFullHeal:
	itemball FULL_HEAL

SilverCaveOutsideIron:
	itemball CARBOS, 2

SilverCaveOutsideRareCandy:
	itemball RARE_CANDY, 3

SilverCaveOutsideHiddenFullRestore:
	hiddenitem FULL_RESTORE, EVENT_SILVER_CAVE_OUTSIDE_HIDDEN_FULL_RESTORE

SilverOak:
	trainer POKEMON_PROF, OAK, EVENT_BEAT_PROF_OAK, SilverOakSeenText, SilverOakBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SilverOakAfterBattleText
	waitbutton
	closetext
	end

SilverGreen:
	trainer GREEN, GREEN2, EVENT_BEAT_SILVER_GREEN, SilverGreenSeenText, SilverGreenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SilverGreenAfterBattleText
	waitbutton
	closetext
	end

SilverGreenSeenText:
	text "Oh, it's you again."
	done

SilverGreenBeatenText:
	text "Well, damn."
	done

SilverGreenAfterBattleText:
	text "Haha! Well you've"
	line "beat me."

	para "But, what else is"
	line "new?"

	para "..."
	line "..."

	para "Oh, I'm an old"
	line "friend of RED."

	para "..."
	line "..."

	para "Yeah, that RED."
	line "How many other"

	para "people do you"
	line "know who were"

	para "named after a"
	line "primary color?"

	para "..."
	line "..."

	para "Oh... yeah."
	line "Haha!"

	para "..."
	line "..."

	para "I think RED is"
	line "here somewhere."

	para "I'm gonna find"
	line "him."
	done

SilverOakSeenText:
	text "OAK: Ah, <PLAY_G>!"
	line "Good to see you."

	para "..."
	line "..."

	para "Why yes, I do"
	line "believe your"
	cont "father is here."

	para "..."
	line "..."

	para "AGATHA, that old"
	line "bag of bones is"
	cont "searching for him."

	para "..."
	line "..."

	para "I think it's time"
	line "I gave you a real,"
	cont "test."
	done

SilverOakBeatenText:
	text "Well done! I see"
	line "why ELM speaks so"
	cont "highly of you!"
	done

SilverOakAfterBattleText:
	text "AGATHA defeated me"
	line "when I was not"

	para "much older than"
	line "you are now."

	para "..."
	line "..."

	para "She became one of"
	line "the ELITE FOUR,"

	para "and I followed my"
	line "true passion."

	para "Research!"
	line "AHAHA!"

	para "But I had plenty"
	line "of adventures."

	para "In my youth, I"
	line "travelled to JOHTO"

	para "where I had an"
	line "encounter in ILEX"
	cont "FOREST."

	para "..."
	line "..."

	para "Yes, the FOREST"
	line "PROTECTOR."

	para "I suspect that"
	line "is the key to"

	para "unlock many of"
	line "JOHTO's many"
	cont "secrets."

	para "..."
	line "..."

	para "Maybe so."
	done

MtSilverSignText:
	text "The Sacred SILVER"
	line "MOUNTAINS."
	done

SilverCaveOutside_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23, 17, SILVER_CAVE_POKECENTER_1F, 1
	warp_event 18, 11, SILVER_CAVE_ROOM_1, 1

	def_coord_events

	def_bg_events
	bg_event 24, 17, BGEVENT_READ, MtSilverPokecenterSign
	bg_event 17, 13, BGEVENT_READ, MtSilverSign
	bg_event 12, 20, BGEVENT_ITEM, SilverCaveOutsideHiddenFullRestore

	def_object_events
	object_event 23, 20, SPRITE_OAK, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_TRAINER, 2, SilverOak, EVENT_OAK_IN_MT_SILVER
	object_event  7, 23, SPRITE_GREEN_T, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_TRAINER, 2, SilverGreen, EVENT_BEAT_SILVER_GREEN
	object_event 11, 18, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveOutsideMaxPotion, EVENT_ITEM_SILVERCAVE_OUT_1
	object_event 33, 16, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveOutsideFullHeal, EVENT_ITEM_SILVERCAVE_OUT_2
	object_event 34, 30, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveOutsideIron, EVENT_ITEM_SILVERCAVE_OUT_3
	object_event  7, 14, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveOutsideRareCandy, EVENT_ITEM_SILVERCAVE_OUT_4