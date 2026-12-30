MACRO unownwall
	for n, CHARLEN(\1)
		DEF x = CHARSUB(\1, n + 1)
		if x == "-"
			db $64
		elif x >= "Y"
			db 2 * (x - "Y") + $60
		elif x >= "Q"
			db 2 * (x - "Q") + $40
		elif x >= "I"
			db 2 * (x - "I") + $20
		else
			db 2 * (x - "A")
		endc
	endr
	db -1 ; end
ENDM

UnownWalls:
; UNOWNWORDS_ESCAPE
	; db $08, $44, $04, $00, $2e, $08, -1
	unownwall "ESCAPE"
; UNOWNWORDS_LIGHT
	; db $26, $20, $0c, $0e, $46, -1
	unownwall "LIGHT"
; UNOWNWORDS_WATER
	; db $4c, $00, $46, $08, $42, -1
	unownwall "WATER"
; UNOWNWORDS_TIME
	unownwall "TIME"
; UNOWNWORDS_THREE
	unownwall "THREE"
; UNOWNWORDS_ISLES
	unownwall "ISLES"
; UNOWNWORDS_ILEX
	unownwall "ILEX"
; UNOWNWORDS_WHIRL
	unownwall "WHIRL"
; UNOWNWORDS_HO_OH
	unownwall "HO-OH"
; UNOWNWORDS_MAINO
	unownwall "MAINO"
; UNOWNWORDS_KASA
	unownwall "KASA"

MenuHeaders_UnownWalls:
; UNOWNWORDS_ESCAPE
	db MENU_BACKUP_TILES
	menu_coords 3, 4, 16, 9
; UNOWNWORDS_LIGHT
	db MENU_BACKUP_TILES
	menu_coords 4, 4, 15, 9
; UNOWNWORDS_WATER
	db MENU_BACKUP_TILES
	menu_coords 4, 4, 15, 9
; UNOWNWORDS_TIME
	db MENU_BACKUP_TILES
	menu_coords 5, 4, 15, 9
; UNOWNWORDS_THREE
	db MENU_BACKUP_TILES
	menu_coords 4, 4, 15, 9
; UNOWNWORDS_ISLES
	db MENU_BACKUP_TILES
	menu_coords 4, 4, 15, 9
; UNOWNWORDS_ILEX
	db MENU_BACKUP_TILES
	menu_coords 5, 4, 15, 9
; UNOWNWORDS_WHIRL
	db MENU_BACKUP_TILES
	menu_coords 4, 4, 15, 9
; UNOWNWORDS_HO_OH
	db MENU_BACKUP_TILES
	menu_coords 4, 4, 15, 9
; UNOWNWORDS_MAINO
	db MENU_BACKUP_TILES
	menu_coords 4, 4, 15, 9
; UNOWNWORDS_KASA
	db MENU_BACKUP_TILES
	menu_coords 5, 4, 15, 9
