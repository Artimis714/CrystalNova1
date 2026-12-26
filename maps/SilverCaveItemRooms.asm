	object_const_def
	const SILVERCAVEITEMROOMS_POKE_BALL1
	const SILVERCAVEITEMROOMS_POKE_BALL2
	const SILVERCAVEITEMROOMS_MEWTWO
	const SILVERCAVEITEMROOMS_LORELEI

SilverCaveItemRooms_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, MewTwoCallback

MewTwoCallback:
	checkevent EVENT_FOUGHT_MEWTWO
	iftrue .NoAppearEither
	checkevent EVENT_CERULEAN_CAVE_MEWTWO
	iffalse .NoAppearEither	
	setval MEW
	special FindPartyMonThatSpecies
	iftrue .AppearMewtwo
	checkevent EVENT_BEAT_SEAFOAM_LORELEI
	iftrue .AppearLorelei
	sjump .NoAppearEither

.NoAppearEither:
	disappear SILVERCAVEITEMROOMS_MEWTWO
	disappear SILVERCAVEITEMROOMS_LORELEI
	endcallback

.AppearLorelei:
	appear SILVERCAVEITEMROOMS_LORELEI
	disappear SILVERCAVEITEMROOMS_MEWTWO
	endcallback

.AppearMewtwo:
	appear SILVERCAVEITEMROOMS_MEWTWO
	disappear SILVERCAVEITEMROOMS_LORELEI
	endcallback


SilverLorelei:
	faceplayer
	opentext
	checkevent EVENT_BEAT_SILVER_LORELEI
	iftrue .FightDone
	writetext LoreleiSeenText
	waitbutton
	closetext
	winlosstext LoreleiBeatenText, 0
	loadmem wForcedBattleWeather, WEATHER_HAIL
	loadtrainer LORELEI, LORELEI2
	startbattle
	iftrue .ReturnAfterBattle
.ReturnAfterBattle
	reloadmapafterbattle
	setevent EVENT_BEAT_SILVER_LORELEI
	opentext
.FightDone
	writetext LoreleiAfterBattleText
	waitbutton
	closetext
	end

MewTwo:
	opentext
	writetext MewTwoText
	cry MEWTWO
	pause 15
	closetext
	setevent EVENT_FOUGHT_MEWTWO
	setevent EVENT_BURNEDTOWER_GHOST1
	loadmem wForcedBattleWeather, WEATHER_MIST
	loadvar VAR_BATTLETYPE, BATTLETYPE_SUICUNE
	loadwildmon MEWTWO, 75
	startbattle
	disappear SILVERCAVEITEMROOMS_MEWTWO
	setevent EVENT_SILVER_CAVE_MEWTWO
	reloadmapafterbattle
	end

LoreleiSeenText:
	text "The champion from"
	line "JOHTO."

	para "I'm not surprised"
	line "you've come here."

	para "..."
	line "..."

	para "I came here for"
	line "RED's beast."

	para "Have you seen it?"
	done

LoreleiBeatenText:
	text "I underestimated"
	line "you again."
	done

LoreleiAfterBattleText:
	text "..."
	line "..."

	para "So, you've met"
	line "the creature."

	para "I've seen it, but"
	line "only briefly."

	para "..."
	line "..."

	para "I can't blame it"
	line "for hating humans."

	para "I think it will"
	line "only show itself"

	para "in the presence of"
	line "the right #MON."
	done

MewTwoText:
	text "So, we meet at"
	line "last, MEW."

	para "..."
	line "..."

	para "Silence human!"
	line "This does not"
	cont "concern you!"

	para "I was born as a"
	line "weapon. I wrought"
	cont "death by my power"
	cont "It is all I know."

	para "MEW, by your rib,"
	line "I and my sister"
	cont "were given life."

	para "She remains a"
	line "slave. Servant to"
	cont "a KANTO woman."

	para "I found my free-"
	line "dom from my maker"

	para "But what use is"
	line "a weapon, without"
	cont "a war?"

	para "Mew.. M-Mew!"

	para "No, you are wrong"
	line "this is what I am"
	cont "I will prove it."
	done

SilverCaveItemRoomsMaxRevive:
	itemball MAX_REVIVE, 2

SilverCaveItemRoomsFullRestore:
	itemball FULL_RESTORE, 5

SilverCaveItemRooms_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 13,  3, SILVER_CAVE_ROOM_2, 3
	warp_event  7, 15, SILVER_CAVE_ROOM_2, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveItemRoomsMaxRevive, EVENT_SILVER_CAVE_ITEM_ROOMS_MAX_REVIVE
	object_event 15, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveItemRoomsFullRestore, EVENT_SILVER_CAVE_ITEM_ROOMS_FULL_RESTORE
	object_event 17, 10, SPRITE_MEWTWO, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, MewTwo, EVENT_SILVER_CAVE_MEWTWO
	object_event  8, 10, SPRITE_LORELEI, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 4, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SilverLorelei, EVENT_SEAFOAM_LORELEI_HIDDEN
