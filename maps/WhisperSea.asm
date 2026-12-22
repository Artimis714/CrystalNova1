	object_const_def
	const WHISPER_SEA_POKE_BALL1

WhisperSea_MapScripts:
	def_scene_scripts

	def_callbacks

WhisperSeaRareCandy:
	itemball RARE_CANDY

TrainerFisherDeclan:
	trainer FISHER, DECLAN, EVENT_BEAT_FISHER_DECLAN, FisherDeclanSeenText, FisherDeclanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherDeclanAfterBattleText
	waitbutton
	closetext
	end


TrainerArchaeologistEvan:
	trainer ARCHAEOLOGIST, EVAN, EVENT_BEAT_ARCHAEOLOGIST_EVAN, ArchaeologistEvanSeenText, ArchaeologistEvanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ArchaeologistEvanAfterBattleText
	waitbutton
	closetext
	end


TrainerArchaeologistClive:
	trainer ARCHAEOLOGIST, CLIVE, EVENT_BEAT_ARCHAEOLOGIST_CLIVE, ArchaeologistCliveSeenText, ArchaeologistCliveBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ArchaeologistCliveAfterBattleText
	waitbutton
	closetext
	end

TanobyRuinsSign:
	jumptext TanobyRuinsSignText


FisherDeclanSeenText:
	text "Oi! I'm fishing!"
	line "Find somewhere"
	cont "else to swim!"
	done

FisherDeclanBeatenText:
	text "Bah! Rotten luck!"
	done

FisherDeclanAfterBattleText:
	text "Can't fish in"
	line "peace these days."

	para "Tourists heading"
	line "for those ruins."

	para "Never seen so"
	line "many in my life!"
	done


ArchaeologistEvanSeenText:
	text "Ah! A fellow"
	line "traveller!"

	para "Could you help me"
	line "test my theory?"
	done

ArchaeologistEvanBeatenText:
	text "Fascinating!"
	line "Quite fascinating!"
	done

ArchaeologistEvanAfterBattleText:
	text "My associate waits"
	line "outside TANOBY."

	para "CROBAT could fly"
	line "me there, but I"
	cont "don't know the way."

	para "The locals tell me"
	line "to enter the"
	cont "current at the"
	cont "right spot."

	para "It'll wash you out"
	line "on the beach"
	cont "outside the ruins!"

	para "But I lack a"
	line "POKéMON that can"
	cont "SURF!"
	done


ArchaeologistCliveSeenText:
	text "Another visitor?"

	para "The Whisper Sea"
	line "is no place for"
	cont "casual explorers."
	done

ArchaeologistCliveBeatenText:
	text "Most unexpected."
	done

ArchaeologistCliveAfterBattleText:
	text "CITRINE CITY has"
	line "funded another dig."

	para "I worked the first"
	line "excavation myself."

	para "We found something"
	line "quite extraordinary."

	para "I won't discuss"
	line "what it was."

	para "But I doubt there's"
	line "anything else of"
	cont "value in there."
	done

TanobyRuinsSignText:
	text "TANOBY RUINS"
	done

WhisperSea_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  6, 24, MOSS_WHISPER_GATE, 3
	warp_event  6, 25, MOSS_WHISPER_GATE, 4
	warp_event 48,  9, TANOBY_RUINS_1F, 1
	warp_event 14,  9, WHISPER_SEA, 7
	warp_event 32, 15, WHISPER_SEA, 7
	warp_event 44, 25, WHISPER_SEA, 7
	warp_event 56, 19, WHISPER_SEA, 4

	def_coord_events

	def_bg_events
	bg_event 44, 12, BGEVENT_READ, TanobyRuinsSign

	def_object_events
	object_event  9, 27, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerFisherDeclan, -1
	object_event  9, 24, SPRITE_VET_M, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerArchaeologistEvan, -1
	object_event 49, 13, SPRITE_VET_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 3, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerArchaeologistClive, -1
	object_event 52, 14, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, WhisperSeaRareCandy, EVENT_ITEM_WHISPER_SEA
