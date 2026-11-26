
BattleCommand_BeatUp:
	; Apply critical damage first.
	; Critical is determined at impact.
	ld a, [wCriticalHit]
	and a
	jr z, .GetTargetTypes

	; Double the 16-bit damage.
	ld hl, wCurDamage + 1
	ld a, [hl]
	add a
	ld [hli], a
	ld a, [hl]
	rla
	ld [hl], a
	jr nc, .GetTargetTypes

	; Cap at $ffff.
	ld a, $ff
	ld [hli], a
	ld [hl], a

.GetTargetTypes:
	; Get the defending Pokemon's current types.
	ld hl, wEnemyMonType1
	ldh a, [hBattleTurn]
	and a
	jr z, .GotTargetTypes
	ld hl, wBattleMonType1

.GotTargetTypes:
	; Calculate Psychic effectiveness.
	ld a, PSYCHIC_TYPE
	call CheckTypeMatchup

	; Pass effectiveness to the normal message system.
	ld a, [wTypeMatchup]
	ld [wTypeModifier], a

	; No need to multiply if normally effective.
	ld a, [wTypeMatchup]
	cp EFFECTIVE
	ret z

	; Prepare the 16-bit damage as a 3-byte multiplicand.
	xor a
	ldh [hDividend + 0], a
	ldh [hMultiplicand + 0], a

	ld a, [wCurDamage]
	ldh [hMultiplicand + 1], a

	ld a, [wCurDamage + 1]
	ldh [hMultiplicand + 2], a

	; Multiply damage by the type modifier.
	ld a, [wTypeMatchup]
	ldh [hMultiplier], a
	call Multiply

	; Divide the product by 10.
	ld a, 10
	ldh [hDivisor], a
	ld b, 4
	call Divide

	; Check whether the result exceeds 16-bit damage.
	ldh a, [hQuotient + 0]
	and a
	jr nz, .MaxDamage

	ldh a, [hQuotient + 1]
	and a
	jr nz, .MaxDamage

	; Store the resulting damage.
	ldh a, [hQuotient + 2]
	ld [wCurDamage], a

	ldh a, [hQuotient + 3]
	ld [wCurDamage + 1], a
	ret

.MaxDamage:
	ld a, $ff
	ld [wCurDamage], a
	ld [wCurDamage + 1], a
	ret

BattleCommand_BeatUpFailText:
	ret
