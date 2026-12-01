	object_const_def
	const GoldenrodArchives_GHOST_VIRGIL
	const GoldenrodArchives_GHOST_GREGG
	const GoldenrodArchives_GHOST_DALE
	const GoldenrodArchives_GHOST_GRUNTM12


GoldenrodArchivesBF2_MapScripts:
	def_scene_scripts
	scene_script GoldenrodArchivesPitScene, SCENE_GOLDENRODARCHIVES_PIT
	scene_script GoldenrodArchivesNoopScene, SCENE_GOLDENRODARCHIVES_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, GoldenrodArchivesPitCallback

GoldenrodArchivesPitScene:
	end

GoldenrodArchivesNoopScene:
	end

GoldenrodArchivesPitCallback:
	checkevent EVENT_GOLDENROD_ARCHIVES_PIT
	iffalse .Done
	changeblock 2, 3, $3F ; Pit
	endcallback
.Done:
	changeblock 2, 3, $02 ; Regular Floor
	endcallback


GoldenrodArchivesPitScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 20
	pause 10
	earthquake 30
	pause 10
	changeblock 2, 3, $3F
	reloadmappart
	setevent EVENT_GOLDENROD_ARCHIVES_PIT
	setscene SCENE_GOLDENRODARCHIVES_NOOP
	warpcheck
	end

TrainerCamperDaleGhost:
	trainer CAMPER, DALE, EVENT_BEAT_CAMPER_DALE, CamperDaleGhostGhostSeenText, CamperDaleGhostGhostBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperDaleGhostGhostAfterBattleText
	setevent EVENT_GHOST_DALE
	waitbutton
	closetext
	end

TrainerSuperNerdGreggGhost:
	trainer SUPER_NERD, GREGG, EVENT_BEAT_SUPER_NERD_GREGG, SuperNerdGreggGhostGhostSeenText, SuperNerdGreggGhostGhostBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SuperNerdGreggGhostGhostAfterBattleText
	setevent EVENT_GHOST_GREGG
	waitbutton
	closetext
	end


TrainerGenglemanVirgilGhost:
	opentext
	checkevent EVENT_BEAT_GENTLEMAN_VIRGIL
	iftrue .Defeated
	writetext GenglemanVirgilGhostGhostSeenText
	waitbutton
	closetext
	winlosstext GenglemanVirgilGhostGhostBeatenText, 0
	loadtrainer GENTLEMAN, VIRGIL
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_GENTLEMAN_VIRGIL
	opentext
	writetext GentlemanVirgilBraverytext
	promptbutton
	verbosegiveitem CLEAR_BELL
	setmapscene ECRUTEAK_TIN_TOWER_ENTRANCE, SCENE_ECRUTEAKTINTOWERENTRANCE_SAGE_BLOCKS
	setevent EVENT_GOT_CLEAR_BELL
	clearevent EVENT_BURNEDTOWER_GHOST1
	clearevent EVENT_BURNEDTOWER_GHOST2
	writetext GentlemanVirgilClearBelltext
	waitbutton
	closetext
	end

.Defeated:
	writetext GenglemanVirgilGhostGhostAfterBattleText
	waitbutton
	closetext
	end

TrainerGrunt12Ghost:
	trainer GRUNTM, GRUNTM_12, EVENT_BEAT_ROCKET_GRUNTM_12, GruntM12GhostSeenText, GruntM12GhostBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM12GhostAfterBattleText
	setevent EVENT_GHOST_GRUNTM12
	waitbutton
	closetext
	end

GruntM12GhostSeenText:
	text "The Resistance"
	line "lives on. Today,"

	para "tomorrow. Forever!"
	line "We are TEAM ROCKET"

	para "Surrender now or"
	line "prepare to fight!"
	done

GruntM12GhostBeatenText:
	text "But my flame has"
	line "been extinguished."
	done

GruntM12GhostAfterBattleText:
	text "I have a brother."
	line "He was stationed,"

	para "in MAHOGANY last I"
	line "heard but GIOVANNI"

	para "never told us any-"
	line "thing. Waste of"

	para "space, that use-"
	line "less leader."

	para "I'm glad my brother"
	line "wasn't in GOLDENROD"

	para "when RED's ARMY"
	line "struck."

	para "If you meet him,"
	line "let him know I hid"

	para "my wages from the"
	line "war under the last"

	para "tree by the 8th"
	line "bend. He'll know"

	para "where that is."
	line "It's not much, but"

	para "hopefully it'll be"
	line "enough for him to"

	para "start fresh. Some-"
	line "where far away."
	done

GenglemanVirgilGhostGhostSeenText:
	text "I will defend the"
	line "ARCHIVES until my"
	cont "last breath!"
	done

GenglemanVirgilGhostGhostBeatenText:
	text "They may have"
	line "killed us, but"

	para "still they have"
	line "failed."
	done

GenglemanVirgilGhostGhostAfterBattleText:
	text "I still have a"
	line "family out in."
	cont "CIANWOOD."

	para "My wife and daugh-"
	line "ters. Were kept"

	para "away from most of"
	line "the horrors."

	para "May the FOREST"
	line "PROTECTOR watch"

	para "Over them, and may"
	line "they forget about"
	cont "me."

	para "My hands are just"
	line "as red as any"
	cont "KANTO general's."

	para "If you ever meet"
	line "them, all I ask"

	para "is that you tell"
	line "them that I was"

	para "thinking of them"
	line "when the end came."
	done

GentlemanVirgilBraverytext:
	text "You... are brave."
	line "But more than"
	cont "brave. You are.."

	para "kind. You have"
	line "shown our restless"
	cont "souls kindness."

	para "and for this, we"
	line "thank you."

	para "Three years ago."
	line "I fought at GOLD-"
	cont "ENROD's last stand"

	para "They destroyed our"
	line "ARCHIVES, and tho-"
	cont "usands of years of"
	cont "our history."

	para "They were looking"
	line "for something."

	para "They were looking"
	line "for a treasure,"

	para "which I now best-"
	line "ow upon you."
	done

GentlemanVirgilClearBelltext:
	text "This is the CLEAR"
	line "BELL, and it's the"

	para "key to unlock many"
	line "of JOHTO's secrets."

	para "Begin with the TIN"
	line "TOWER."

	para "You have proven"
	line "yourself worthy of"
	cont "the bell's trials."

	para "I wish you luck."
	done

SuperNerdGreggGhostGhostSeenText:
	text "I never wanted"
	line "any of this to"
	cont "happen!"

	para "I'm a scholar."
	line "Why? Why us?"
	done

SuperNerdGreggGhostGhostBeatenText:
	text "War has no reason."
	done

SuperNerdGreggGhostGhostAfterBattleText:
	text "We lost, huh?"

	para "Well, that's a real"
	line "kick in the balls."

	para "My baby brother"
	line "should still live"
	cont "in the City."

	para "Assuming there's"
	line "anything left..."

	para "All I wanted, was"
	line "to provide for my"
	cont "little bro."

	para "I hope he's well."
	line "Please, look out"

	para "for him. His name"
	line "is TIMMY."
	done

CamperDaleGhostGhostSeenText:
	text "RED's Army marches"
	line "Buildings burn."

	para "And here we stand."
	done

CamperDaleGhostGhostBeatenText:
	text "But we faltered."
	done

CamperDaleGhostGhostAfterBattleText:
	text "My father warned"
	line "me about joining"
	cont "the war."

	para "I hope he survived"
	line "He lives out on"
	cont "Route 30."

	para "Tell him... "

	para "No, he'd be dis-"
	line "appointed in me."

	para "Tell him... "
	line "I'm sorry."
	done

GoldenrodArchivesBF2_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 21, 21, GOLDENROD_ARCHIVES, 2
	warp_event  2,  3, UNION_RIVER, 1

	def_coord_events
	coord_event 2,  3, SCENE_GOLDENRODARCHIVES_PIT, GoldenrodArchivesPitScript

	def_bg_events

	def_object_events
	object_event  4,  4, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TrainerGenglemanVirgilGhost, EVENT_GOT_OLD_AMBER_CIANWOOD
	object_event  3, 17, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerSuperNerdGreggGhost, EVENT_GOT_PROTOTYPE_UPGRADE
	object_event 14, 14, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerCamperDaleGhost, EVENT_SPOKE_TO_DALES_DAD
	object_event 20, 15, SPRITE_GHOST_FLOATING, SPRITEMOVEDATA_WANDER, 1, 2, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerGrunt12Ghost, EVENT_BABYBRORESTS
