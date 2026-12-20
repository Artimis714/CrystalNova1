	object_const_def
	const SILVERCAVEPOKECENTER1F_NURSE
	const SILVERCAVEPOKECENTER1F_GRANNY

SilverCavePokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

SilverCavePokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

SilverCavePokecenter1FGrannyScript:
	jumptextfaceplayer SilverCavePokecenter1FGrannyText

SilverCavePokecenter1FGrannyText:
	text "Hm. You again."

	para "..."
	para "..."

	para "There's something"
	line "familiar about"
	cont "you."

	para "..."
	line "..."

	para "I know we've met"
	line "before. Not that."
	cont "Never mind."

	para "..."
	line "..."

	para "I was once a"
	line "member of the"
	cont "ELITE FOUR."

	para "AGATHA, of KANTO."

	para "I made my name"
	line "by beating that"
	cont "old coot PROF.OAK!"

	para "..."
	line "..."

	para "I'm looking for"
	line "RED."

	para "He's alive."
	line "I'm certain of it."

	para "I believe he's"
	line "hiding somewhere"
	cont "in THE SACRED"
	cont "SILVER MTS."
	done

SilverCavePokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, SILVER_CAVE_OUTSIDE, 1
	warp_event  4,  7, SILVER_CAVE_OUTSIDE, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCavePokecenter1FNurseScript, -1
	object_event  1,  5, SPRITE_AGATHA, SPRITEMOVEDATA_STANDING_LEFT, 2, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SilverCavePokecenter1FGrannyScript, EVENT_AGATHA_SILVER_POKECENTER
