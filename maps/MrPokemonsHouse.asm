	object_const_def
	const MRPOKEMONSHOUSE_GENTLEMAN
	const MRPOKEMONSHOUSE_OAK

MrPokemonsHouse_MapScripts:
	def_scene_scripts
	scene_script MrPokemonsHouseMeetMrPokemonScene, SCENE_MRPOKEMONSHOUSE_MEET_MR_POKEMON
	scene_script MrPokemonsHouseNoopScene,          SCENE_MRPOKEMONSHOUSE_NOOP

	def_callbacks

MrPokemonsHouseMeetMrPokemonScene:
	sdefer MrPokemonsHouseMrPokemonEventScript
	end

MrPokemonsHouseNoopScene:
	end

MrPokemonsHouseMrPokemonEventScript:
	showemote EMOTE_SHOCK, MRPOKEMONSHOUSE_GENTLEMAN, 15
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, DOWN
	opentext
	writetext MrPokemonIntroText1
	waitbutton
	closetext
	applymovement PLAYER, MrPokemonsHouse_PlayerWalksToMrPokemon
	opentext
	writetext MrPokemonIntroText2
	promptbutton
	waitsfx
	giveitem MYSTERY_EGG
	writetext MrPokemonsHouse_GotEggText
	playsound SFX_KEY_ITEM
	waitsfx
	itemnotify
	setevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	blackoutmod CHERRYGROVE_CITY
	writetext MrPokemonIntroText3
	promptbutton
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, RIGHT
	writetext MrPokemonIntroText4
	promptbutton
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, DOWN
	turnobject MRPOKEMONSHOUSE_OAK, LEFT
	writetext MrPokemonIntroText5
	waitbutton
	closetext
	sjump MrPokemonsHouse_OakScript

MrPokemonsHouse_MrPokemonScript:
	faceplayer
	opentext
	checkitem RED_SCALE
	iftrue .RedScale
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue .AlwaysNewDiscoveries
	writetext MrPokemonText_ImDependingOnYou
	waitbutton
	closetext
	end

.AlwaysNewDiscoveries:
	checkevent EVENT_LAVTOWER_GHOST_BURGLAR_JAX
	iftrue .BurglarSaysYoureAPrick
	writetext MrPokemonText_AlwaysNewDiscoveries
	waitbutton
	closetext
	end

.RedScale:
	checkevent EVENT_LAVTOWER_GHOST_BURGLAR_JAX
	iftrue .BurglarSaysYoureAPrick
	writetext MrPokemonText_GimmeTheScale
	yesorno
	iffalse .refused
	verbosegiveitem EXP_SHARE
	iffalse .full
	takeitem RED_SCALE
	sjump .AlwaysNewDiscoveries

.refused
	writetext MrPokemonText_Disappointed
	waitbutton
.full
	closetext
	end

.BurglarSaysYoureAPrick:
	clearevent EVENT_LAVTOWER_GHOST_BURGLAR_JAX
	writetext BurglarSaysYoureAPrickText
	verbosegiveitem MASTER_BALL
	writetext PoorBastardText
	setevent EVENT_MRPOKEMON_MASTER_BALL
	waitbutton
	closetext
	end

MrPokemonsHouse_OakScript:
	playmusic MUSIC_PROF_OAK
	applymovement MRPOKEMONSHOUSE_OAK, MrPokemonsHouse_OakWalksToPlayer
	turnobject PLAYER, RIGHT
	opentext
	writetext MrPokemonsHouse_OakText1
	promptbutton
	waitsfx
	writetext MrPokemonsHouse_GetDexText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_POKEDEX
	writetext MrPokemonsHouse_OakText2
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	applymovement MRPOKEMONSHOUSE_OAK, MrPokemonsHouse_OakExits
	playsound SFX_EXIT_BUILDING
	disappear MRPOKEMONSHOUSE_OAK
	waitsfx
	special RestartMapMusic
	pause 15
	turnobject PLAYER, UP
	opentext
	writetext MrPokemonsHouse_MrPokemonHealText
	waitbutton
	closetext
	special FadeBlackQuickly
	special ReloadSpritesNoPalettes
	playmusic MUSIC_HEAL
	special StubbedTrainerRankings_Healings
	special HealParty
	pause 60
	special FadeInQuickly
	special RestartMapMusic
	opentext
	writetext MrPokemonText_ImDependingOnYou
	waitbutton
	closetext
	setevent EVENT_RIVAL_NEW_BARK_TOWN
	setevent EVENT_PLAYERS_HOUSE_1F_NEIGHBOR
	clearevent EVENT_PLAYERS_NEIGHBORS_HOUSE_NEIGHBOR
	setscene SCENE_MRPOKEMONSHOUSE_NOOP
	setmapscene CHERRYGROVE_CITY, SCENE_CHERRYGROVECITY_MEET_RIVAL
	setmapscene ELMS_LAB, SCENE_ELMSLAB_MEET_OFFICER
	specialphonecall SPECIALCALL_ROBBED
	clearevent EVENT_COP_IN_ELMS_LAB
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .RivalTakesChikorita
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .RivalTakesCyndaquil
	setevent EVENT_TOTODILE_POKEBALL_IN_ELMS_LAB
	end

.RivalTakesChikorita:
	setevent EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB
	end

.RivalTakesCyndaquil:
	setevent EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	end

MrPokemonsHouse_ForeignMagazines:
	jumptext MrPokemonsHouse_ForeignMagazinesText

MrPokemonsHouse_BrokenComputer:
	jumptext MrPokemonsHouse_BrokenComputerText

MrPokemonsHouse_StrangeCoins:
	jumptext MrPokemonsHouse_StrangeCoinsText

MrPokemonsHouse_PlayerWalksToMrPokemon:
	step RIGHT
	step UP
	step_end

MrPokemonsHouse_OakWalksToPlayer:
	step DOWN
	step LEFT
	step LEFT
	step_end

MrPokemonsHouse_OakExits:
	step DOWN
	step LEFT
	turn_head DOWN
	step_sleep 2
	step_end

MrPokemonIntroText1:
	text "Hello, hello! You"
	line "must be <PLAY_G>."

	para "PROF.ELM said that"
	line "you would visit."
	done

MrPokemonIntroText2:
	text "So, this is what"
	line "I want PROF.ELM"
	cont "to examine."
	done

MrPokemonsHouse_GotEggText:
	text "<PLAYER> received"
	line "MYSTERY EGG."
	done

MrPokemonIntroText3:
	text "I know a couple"
	line "who run a #MON"
	cont "DAY-CARE service."

	para "They came from"
	line "CITRINE CITY."

	para "Beautiful island,"
	line "Lots of tourists."

	para "You should see my"
	line "fifth home there."

	para "Ahh what a lovely"
	line "escape."

	para "..."
	line "..."

	para "What... oh, yes."
	line "The couple."

	para "They gave me that"
	line "EGG."

	para "I was intrigued,"
	line "so I sent mail to"
	cont "PROF.ELM."

	para "For #MON evolu-"
	line "tion, PROF.ELM is"
	cont "the authority."
	done

MrPokemonIntroText4:
	text "Even PROF.OAK here"
	line "recognizes that."
	done

MrPokemonIntroText5:
	text "If my assumption"
	line "is correct, PROF."
	cont "ELM will know it."
	done

MrPokemonsHouse_MrPokemonHealText:
	text "You are returning"
	line "to PROF.ELM?"

	para "Here is some"
	line "SECRET POTION."

	para "I've got a con-"
	line "tact in CIANWOOD"

	para "who makes the"
	line "stuff."

	para "It should make"
	line "your #MON"
	cont "feel real good."

	para "..."
	line "..."

	para "Hey kid, live a"
	line "little!"
	done

MrPokemonText_ImDependingOnYou:
	text "Hurry back to"
	line "ELM, and tell"

	para "him that his wife"
	line "left some of her"

	para "things at my"
	line "beach house last"

	para "time they visit-"
	line "ed. They should"

	para "come back next"
	line "year."
	done

MrPokemonText_AlwaysNewDiscoveries:
	text "I just got back"
	line "from my Beach"

	para "house in CITRINE"
	line "CITY."
	
	para "It's spring break"
	line "so the island is"

	para "full of students"
	line "from SAFFRON."

	para "Such a fun time."

	para "You're too young"
	line "but when you're"

	para "a little older,"
	line "I might invite"
	cont "you along."
	done

MrPokemonsHouse_OakText1:
	text "OAK: Aha! So"
	line "you're <PLAY_G>!"
	
	para "You seem familiar"
	line "Have we met?"

	para "..."
	line "..."

	para "Huh? That's odd."
	line "I have no memory"

	para "of being in your"
	line "room."

	para "My HYPNO has been"
	line "acting up lately."

	para "Anyway, I assume"
	line "that means you"

	para "already know who"
	line "I am."

	para "My name is OAK!"
	line "And I'm the lead"

	para "#MON researcher"
	line "for the Imperial"
	cont "KANTO Government!"

	para "You're one of"
	line "ELM's students?"

	para "..."
	line "..."

	para "Oh! What's this?"
	line "A rare #MON!"

	para "Let's see…"
	line "And PROF. ELM"

	para "just gave you"
	line "this?"

	para "..."
	line "..."

	para "Hmm... really?"
	line "Wow your #MON"

	para "has really"
	line "grown in such a"
	cont "short time."

	para "I had my doubts"
	line "about continuing"

	para "PROF. ELM's fund-"
	line "ing, but maybe I"

	para "misjudged him."
	line "anyone who can"

	para "discover such a"
	line "promising trainer"

	para "clearly has an"
	line "eye for #MON"
	cont "research."

	para "Has he given you"
	line "a #DEX?"

	para "..."
	line "..."

	para "Probably doesn't"
	line "have the budget."

	para "Hmm.... hmm..."
	line "I was going to"

	para "order a new one"
	line "anyway."

	para "This model only"
	line "has entries for"
	cont "252 #MON."

	para "But I've seen"
	line "some that have"
	cont "well over 1000!"

	para "I'll put in an"
	line "order for a new"

	para "one when I get"
	line "home."

	para "Here, you can"
	line "have mine!"

	para "Let me just wipe"
	line "the settings."

	para "(Muttering)"

	para "Right! here you"
	line "go. Re-set to"
	cont "factory settings."

	para "Like I say, this"
	line "#DEX can record"
	cont "up to 252 species"

	para "For JOHTO, even"
	line "KANTO and SEVII,"

	para "that should be"
	line "more than enough."

	para "I'll keep tabs"
	line "on your progress"

	para "It'll reflect well"
	line "on PROF. ELM if"

	para "you work towards"
	line "#DEX completion."
	done

MrPokemonsHouse_GetDexText:
	text "<PLAYER> received"
	line "OAK's #DEX!"
	done

MrPokemonsHouse_OakText2:
	text "I've customized"
	line "some features."

	para "Do check the INFO"
	line "tab on a #MON's"
	cont "page."

	para "You can see more"
	line "data when you've"
	cont "caught a #MON."

	para "Had to remove the"
	line "PRINT option."

	para "..."
	line "..."

	para "I know, I was"
	line "disappointed too!"

	para "..."
	line "..."

	para "Well, I am getting"
	line "a new one! Ahaha!"

	para "..."
	line "..."

	para "Oh, right features"
	line "that reminds me."

	para "AREA search now"
	line "lets you toggle"

	para "between MORN, DAY"
	line "NITE, and WATER."

	para "Go meet many kinds"
	line "of #MON and"

	para "complete that"
	line "#DEX!"

	para "Or I'll cut off"
	line "ELM's funding!"

	para "Ahaha!"
	line "I'm kidding."

	para "But I've stayed"
	line "too long."

	para "I have to get to"
	line "GOLDENROD for my"
	cont "usual radio show."

	para "The new RADIO"
	line "TOWER was a great"
	cont "investment!"

	para "Thanks again MR"
	line "#MON for your"
	cont "generous donation."

	para "<PLAY_G>, I'm"
	line "counting on you!"
	done

MrPokemonText_GimmeTheScale:
	text "Hm? That SCALE!"
	line "What's that?"
	cont "A red GYARADOS?"

	para "That's rare! "
	line "I, I want it…"

	para "Kid, in my circles"
	line "rarity is status."

	para "A red GYARADOS"
	line "I'm sure it had a"
	cont "nasty temper."

	para "<PLAY_G>, would you"
	line "care to trade it?"

	para "I would offer you"
	line "money, but I don't"

	para "conduct financial"
	line "transactions with"

	para "children. Hmm..."
	line "A former employee"

	para "from my days at"
	line "SILPH gave me"

	para "this proto-type"
	line "EXP.SHARE."
	done

MrPokemonText_Disappointed:
	text "That's disappoint-"
	line "ing. That happens"
	cont "to be very rare."
	done

MrPokemonsHouse_ForeignMagazinesText:
	text "It's packed with"
	line "foreign magazines."

	para "None of the women"
	line "appear to be wear-"
	cont "ing clothing."

	para "Girls Gone Wild"
	line "CITRINE CITY"
	cont "Spring Break!"

	para "MR #MON: Hey!"
	line "<PLAY_G>, keep"
	cont "out of those!"
	done

MrPokemonsHouse_BrokenComputerText:
	text "It's a big com-"
	line "puter. Hmm. It's"
	cont "broken."
	done

MrPokemonsHouse_StrangeCoinsText:
	text "A whole pile of"
	line "strange coins!"

	para "They appear to be"
	line "from all over!"

	para "HOEN, SINNOH,"
	line "UNOVA, NORWOOD."
	done

BurglarSaysYoureAPrickText:
	text "Hello <PLAY_G>!"
	line "it's been a long"
	cont "time."

	para "..."
	line "..."

	para "Really? You've"
	line "been to KANTO."

	para "That's really"
	line "quite something."

	para "..."
	line "..."

	para "And you've met a"
	line "GHOST?"

	para "One who tried to"
	line "break into my"
	cont "house in SAFFRON?"

	para "Hmm... there was"
	line "a body found in"
	cont "the rubble."

	para "..."
	line "..."

	para "Steal from me?"
	line "HAHAHA!"

	para "I'd bet he was"
	line "after this!"

	para "Here you can"
	line "have it!"
	done

PoorBastardText:
	text "My house was"
	line "bombed around the"

	para "time the MASTER"
	line "BALL was being"
	cont "perfected."

	para "I can afford"
	line "them, so I've got"
	cont "hundreds."

	para "..."
	line "..."

	para "No, I won't be"
	line "giving you any"
	cont "more."
	done

MrPokemonsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_30, 2
	warp_event  3,  7, ROUTE_30, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, MrPokemonsHouse_ForeignMagazines
	bg_event  1,  1, BGEVENT_READ, MrPokemonsHouse_ForeignMagazines
	bg_event  6,  1, BGEVENT_READ, MrPokemonsHouse_BrokenComputer
	bg_event  7,  1, BGEVENT_READ, MrPokemonsHouse_BrokenComputer
	bg_event  6,  4, BGEVENT_READ, MrPokemonsHouse_StrangeCoins

	def_object_events
	object_event  3,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MrPokemonsHouse_MrPokemonScript, EVENT_MR_POKEMON_ASSINATED
	object_event  6,  5, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_MR_POKEMONS_HOUSE_OAK
