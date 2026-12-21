	object_const_def
	const OAKSLAB_OAK
	const OAKSLAB_SCIENTIST2
	const OAKSLAB_SCIENTIST3

OaksLab_MapScripts:
	def_scene_scripts

	def_callbacks

Oak:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iftrue .BoxCheck
	checkitem KANTO_PAPERS
	iffalse .MaybeWeCanDoSomething
	writetext OakWelcomeKantoText
	promptbutton
	setevent EVENT_TALKED_TO_OAK_IN_KANTO
.BoxCheck:
	checkevent EVENT_EARNED_SILVER_TROPHY
	iftrue .CheckGold
	checkevent EVENT_OAK_HAS_NORMAL_BOX
	iffalse .CheckKantoPapers
	writetext OakGivingBoxText
	promptbutton
	verbosegiveitem NORMAL_BOX
	iffalse .NoRoomForBox
	clearevent EVENT_OAK_HAS_NORMAL_BOX
	sjump .CheckKantoPapers

.CheckGold:
	checkevent EVENT_OAK_HAS_NORMAL_BOX
	iftrue .AlreadygaveSilver
	checkevent EVENT_EARNED_GOLD_TROPHY
	iftrue .CheckKantoPapers
	checkevent EVENT_OAK_HAS_GORGEOUS_BOX
	iftrue .AlreadyGaveGold
	writetext OakGivingBoxText
	promptbutton
	verbosegiveitem GORGEOUS_BOX
	iffalse .NoRoomForBox
	clearevent EVENT_OAK_HAS_GORGEOUS_BOX
	sjump .CheckKantoPapers

.NoRoomForBox:
	writetext OakComeBackLaterText
	waitbutton
	sjump .CheckKantoPapers

.AlreadygaveSilver:
	writetext OakAlreadyGaveBoxText
	waitbutton
	clearevent EVENT_OAK_HAS_NORMAL_BOX
	sjump .CheckKantoPapers

.AlreadyGaveGold:
	writetext OakAlreadyGaveBoxText
	waitbutton
	clearevent EVENT_OAK_HAS_GORGEOUS_BOX
.CheckKantoPapers:
	checkitem KANTO_PAPERS
	iffalse .MaybeWeCanDoSomething
	checkevent EVENT_OPENED_MT_SILVER
	iftrue .CheckPokedex
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iftrue .CheckBadges
.CheckBadges:
	readvar VAR_BADGES
	ifequal NUM_BADGES, .OpenMtSilver
	ifequal NUM_JOHTO_BADGES, .Complain
	sjump .AhGood

.CheckPokedex:
	writetext OakLabDexCheckText
	waitbutton
	special ProfOaksPCBoot
	writetext OakLabGoodbyeText
	waitbutton
	closetext
	end

.OpenMtSilver:
	writetext OakOpenMtSilverText
	promptbutton
	setevent EVENT_OPENED_MT_SILVER
	checkitem KANTO_PAPERS
	iftrue .CheckPokedex
	end

.Complain:
	writetext OakNoKantoBadgesText
	promptbutton
	checkitem KANTO_PAPERS
	iftrue .CheckPokedex
	end

.AhGood:
	writetext OakYesKantoBadgesText
	promptbutton
	checkitem KANTO_PAPERS
	iftrue .CheckPokedex
	end

.MaybeWeCanDoSomething:
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iftrue .WeCanDoSomething
	writetext WelcomeToKantoUnderBadText
	waitbutton
	sjump .WeCanDoSomething

.WeCanDoSomething:
	checkevent EVENT_SPOKE_WITH_SEVII_GUARD
	iffalse .WeCanDoSomethingFallthrough
	checkevent EVENT_OAK_CLEARS_SEVII_GUARD
	iftrue .WeCanDoSomethingFallthrough
	writetext ClearSeviiGuardText
	waitbutton
	setevent EVENT_OAK_CLEARS_SEVII_GUARD
.WeCanDoSomethingFallthrough:
	writetext MaybeWeCanDoSomethingText
	waitbutton
	readvar VAR_DEXCAUGHT
	ifgreater 200, .WillGiveNewKantoPapers
	readvar VAR_DEXCAUGHT
	ifgreater 150, .FundingGoneToElm
	readvar VAR_DEXCAUGHT
	ifgreater 100, .MoreWorkRequired
	readvar VAR_DEXCAUGHT
	ifgreater 49, .ElmShouldBeFired
	sjump .ImAshamedToCallyouATrainer
	end

.WillGiveNewKantoPapers
	writetext WillGiveNewKantoPapers
	verbosegiveitem KANTO_PAPERS
	waitbutton
	closetext
	setevent EVENT_ELM_GOT_FUNDING
	clearevent EVENT_NEW_ELM_AID
	setevent EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	setevent EVENT_TOTODILE_POKEBALL_IN_ELMS_LAB
	setevent EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iffalse .TalkedtoOakInKanto
	end

.FundingGoneToElm:
	writetext FundingGoneToElm
	waitbutton
	closetext
	setevent EVENT_ELM_GOT_FUNDING
	setevent EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	setevent EVENT_TOTODILE_POKEBALL_IN_ELMS_LAB
	setevent EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB
	clearevent EVENT_NEW_ELM_AID
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iffalse .TalkedtoOakInKanto
	end

.MoreWorkRequired:
	writetext MoreWorkRequiredText
	waitbutton
	closetext
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iffalse .TalkedtoOakInKanto
	end

.ElmShouldBeFired:
	writetext ElmShouldBeFiredText
	waitbutton
	closetext
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iffalse .TalkedtoOakInKanto
	end

.ImAshamedToCallyouATrainer:
	writetext ImAshamedToCallyouATrainerText
	waitbutton
	closetext
	checkevent EVENT_TALKED_TO_OAK_IN_KANTO
	iffalse .TalkedtoOakInKanto
	end

.TalkedtoOakInKanto:
	setevent EVENT_TALKED_TO_OAK_IN_KANTO
	end

OaksAssistant2Script:
	jumptextfaceplayer OaksAssistant2Text

OaksAssistant3Script:
	jumptextfaceplayer OaksAssistant3Text

OaksLabBookshelf:
	jumpstd DifficultBookshelfScript

OaksLabPoster1:
	jumptext OaksLabPoster1Text

OaksLabPoster2:
	jumptext OaksLabPoster2Text

OaksLabTrashcan:
	jumptext OaksLabTrashcanText

OaksLabPC:
	opentext
	checkevent EVENT_ELM_GOT_FUNDING
	iftrue .elmfundingemail
	writetext OaksLabPCText
	waitbutton
	closetext
	end

.elmfundingemail:
	writetext OaksLabPCText2
	closetext
	end

OakGivingBoxText:
	text "..."
	line "..."

	para "Oh, yes now I"
	line "remember, you"

	para "didn't have room"
	line "for your trophy."

	para "..."
	line "..."

	para "I should have it"
	line "around here some-"
	cont "where."

	para "Ah, here it is!"
	line "You earned this."

	para "Well done!"
	done

OakAlreadyGaveBoxText:
	text "..."
	line "..."

	para "Here about your"
	line "trophy?"

	para "I already gave"
	line "to you."

	para "..."
	line "..."

	para "Well, yes, you"
	line "have been busy."

	para "I can see how that"
	line "might slip your"
	cont "mind."
	done

OakComeBackLaterText:
	text "But you haven't"
	line "got room for it."

	para "Come back when"
	line "you have some"
	cont "room!"
	done


WelcomeToKantoUnderBadText:
	text "OAK: Ah, <PLAYER>!"
	line "Good to see"
	cont "you again."

	para "I see your KANTO"
	line "PAPERS are"
	cont "missing."

	para "You earned those"
	line "fair and square."

	para "Without them,"
	line "though, you'll"

	para "have trouble"
	line "travelling in"
	cont "KANTO."

	para "And it would be"
	line "a shame if that"

	para "interfered with"
	line "your #MON"
	cont "research."

	para "Hmm..."
	done

ClearSeviiGuardText:
	text "..."
	line "..."

	para "I see. That guard"
	line "is blocking the"
	cont "SEVII KEY."

	para "That guy is always"
	line "on a power trip."

	para "..."
	line "..."

	para "Yes, the SEVII KEY"
	line "is the only way to"

	para "access the SEVII"
	line "ISLES."

	para "..."
	line "..."

	para "Well, I'll make a"
	line "call, and clear"
	cont "the way." 

	para "Now, let's see if"
	line "I can help you get"
	cont "new KANTO PAPERS."
	done 

MaybeWeCanDoSomethingText:
	text "Let's have a look"
	line "at your #DEX."

	para "Depending on"
	line "what I find,"

	para "I may be able to"
	line "make a few calls."

	para "No promises, of"
	line "course."
	done

WillGiveNewKantoPapers:
	text "<PLAYER>! That's"
	line "quite an"
	cont "achievement."

	para "Over 200 kinds"
	line "of #MON!"

	para "That's a record"
	line "worth noticing."

	para "I can prepare"
	line "replacement"
	cont "KANTO PAPERS."

	para "The documents"
	line "themselves are"

	para "hardly difficult"
	line "to produce."

	para "The difficulty"
	line "is explaining"

	para "to the government"
	line "in SAFFRON why"

	para "you need another"
	line "set."

	para "Fortunately,"
	line "I have a rather"
	cont "good reason now."

	para "Here you are."
	done

FundingGoneToElm:
	text "That's very"
	line "impressive."

	para "Over 151 kinds"
	line "of #MON!"

	para "More than RED"
	line "had recorded"

	para "when he was"
	line "my student."

	para "I'd like to help"
	line "with your papers."

	para "But your success"
	line "has helped me"

	para "secure more"
	line "funding for"
	cont "PROF. ELM."

	para "His work on"
	line "evolution is"

	para "making a good"
	line "case for itself."

	para "I'm afraid the"
	line "money has been"
	cont "committed."

	para "Catch a few more,"
	line "and I'll see what"

	para "I can do about"
	line "new KANTO PAPERS."
	done

MoreWorkRequiredText:
	text "A respectable"
	line "collection."

	para "Over 100 kinds"
	line "of #MON is"

	para "a fine start for"
	line "any trainer."

	para "But it isn't"
	line "quite enough"

	para "to justify more"
	line "funding for ELM,"

	para "let alone the"
	line "cost of new"
	cont "KANTO PAPERS."

	para "Keep at it."

	para "Or, of course,"
	line "you could try"

	para "finding your"
	line "original copy."
	done

ElmShouldBeFiredText:
	text "Not even 100"
	line "kinds of #MON?"

	para "I shall have to"
	line "question ELM's"

	para "judgement in"
	line "taking you on."

	para "A research aide"
	line "ought to have"

	para "some interest in"
	line "the subject."

	para "I'm afraid there"
	line "is no case for"

	para "issuing you new"
	line "KANTO PAPERS."

	para "Not with these"
	line "figures."
	done

ImAshamedToCallyouATrainerText:
	text "Less than 50?"

	para "<PLAYER>, really."

	para "I do wonder what"
	line "you've been doing"

	para "all this time."

	para "I can hardly"
	line "present this"

	para "as a case for"
	line "new KANTO PAPERS."

	para "Do try to make"
	line "a little effort."
	done

OakWelcomeKantoText:
	text "OAK: Ah, <PLAYER>!"
	line "Good to see you."

	para "You've come a"
	line "long way to"
	cont "KANTO."

	para "And what do you"
	line "think of the"

	para "trainers here?"

	para "A strong field,"
	line "wouldn't you say?"
	done

OakLabDexCheckText:
	text "How is your"
	line "#DEX coming?"

	para "Let's see..."
	done

OakLabGoodbyeText:
	text "Well, do keep"
	line "up the good work."

	para "And if you're"
	line "in the area,"

	para "you're always"
	line "welcome here."
	done

OakOpenMtSilverText:
	text "OAK: Excellent!"

	para "All the KANTO"
	line "GYM BADGES."

	para "I thought you"
	line "had it in you."

	para "Tell you what,"
	line "<PLAYER>."

	para "I can arrange"
	line "official access"

	para "to MT.SILVER"
	line "for you."

	para "The area is"
	line "protected, and"

	para "access is normally"
	line "restricted."

	para "There are good"
	line "reasons for that."

	para "But your record"
	line "gives me grounds"

	para "to request an"
	line "exception."

	para "It will take a"
	line "little paperwork,"

	para "but I can see"
	line "to that."

	para "Go to INDIGO"
	line "PLATEAU."

	para "You can reach"
	line "MT.SILVER"
	cont "from there."
	done

OakNoKantoBadgesText:
	text "OAK: Hmm? You're"
	line "not collecting"
	cont "KANTO BADGES?"

	para "The GYM LEADERS"
	line "here are tougher"

	para "than those you"
	line "faced in JOHTO."

	para "It's why we won"
	line "the war."

	para "Naturally, that"
	line "is the official"

	para "assessment."

	para "Still, we wanted"
	line "you here to test"

	para "that assumption"
	line "for yourself."
	done

OakYesKantoBadgesText:
	text "OAK: Ah, you're"
	line "collecting KANTO"
	cont "GYM BADGES."

	para "Not an easy task,"
	line "I imagine."

	para "But the experience"
	line "should prove"

	para "useful, whatever"
	line "you make of it."

	para "Come and see me"
	line "when you have"

	para "collected them"
	line "all."

	para "I may have"
	line "something for you."

	para "Keep at it,"
	line "<PLAYER>."
	done

OaksAssistant2Text:
	text "Thanks to your"
	line "work on the #-"
	cont "DEX, the PROF's"

	para "research is coming"
	line "along great."

	para "PROF.ELM might"
	line "even earn that"
	cont "grant."
	done

OaksAssistant3Text:
	text "Don't tell anyone,"
	line "but PROF.OAK'S"

	para "#MON TALK isn't"
	line "a live broadcast."

	para "..."
	line "..."

	para "Yeah, really."

	para "They record a"
	line "month's worth"

	para "of shows in"
	line "advance."
	done

OaksLabPoster1Text:
	text "Press START to"
	line "open the MENU."
	done

OaksLabPoster2Text:
	text "The SAVE option"
	line "is on the MENU."

	para "Use it in a"
	line "timely manner."
	done

OaksLabTrashcanText:
	text "There's nothing"
	line "in here..."
	done

OaksLabPCText:
	text "There's an e-mail"
	line "message on the PC."

	para "PROF.OAK, I was"
	line "hoping for an"

	para "update on my"
	line "application for"
	cont "more funding."

	para "I've heard that"
	line "<PLAYER> is"

	para "making quite a"
	line "name in KANTO."

	para "Surely that must"
	line "help my case."

	para "ELM in NEW BARK"
	line "TOWN"
	done

OaksLabPCText2:
	text "There's an e-mail"
	line "message on the PC."

	para "PROF.OAK, thank"
	line "you for backing"

	para "my grant"
	line "application."

	para "We've been able"
	line "to hire a new"
	cont "aide!"

	para "Things are"
	line "looking up!"

	para "ELM in NEW BARK"
	line "TOWN"
	done
OaksLab_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 11, PALLET_TOWN, 3
	warp_event  5, 11, PALLET_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  6,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  7,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  8,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  9,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  0,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  1,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  2,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  3,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  6,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  7,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  8,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  9,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  4,  0, BGEVENT_READ, OaksLabPoster1
	bg_event  5,  0, BGEVENT_READ, OaksLabPoster2
	bg_event  9,  3, BGEVENT_READ, OaksLabTrashcan
	bg_event  0,  1, BGEVENT_READ, OaksLabPC

	def_object_events
	object_event  4,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Oak, EVENT_OAK_BACK_IN_LAB
	object_event  8,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant2Script, -1
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant3Script, -1
