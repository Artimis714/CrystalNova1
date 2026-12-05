GetAutomaticBattleWeather:
	; Apply forced battle weather, then clear the pending value.
	ld a, [wForcedBattleWeather]
	ld [wBattleWeather], a

	ld a, WEATHER_NONE
	ld [wForcedBattleWeather], a

	; If forced weather was set, preserve it.
	ld a, [wBattleWeather]
	cp WEATHER_NONE
	ret nz

	; Determine which weather slot to use.
	ld a, [wTimeOfDay]
	cp MORN_F
	ld d, 0
	jr z, .time_ready
	cp DAY_F
	jr z, .day
	cp NITE_F
	jr z, .nite
	xor a
	ret

.day
	ld d, 1
	jr .time_ready

.nite
	ld d, 2

.time_ready
	ld hl, AutomaticWeatherMaps

	; Current map ID.
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a

.loop
	ld a, [hli]
	cp -1
	ret z

	cp b
	jr nz, .wrong_group

	ld a, [hli]
	cp c
	jr nz, .wrong_map

	; HL points to morning's weather.
	ld a, d
	and a
	jr z, .get_weather
	inc hl
	dec a
	jr z, .get_weather
	inc hl

.get_weather
	ld a, [hl]
	ld [wBattleWeather], a
	ret

.wrong_group
	; Skip map number and all three weather slots.
	inc hl
	inc hl
	inc hl
	inc hl
	jr .loop

.wrong_map
	; Skip the three weather slots.
	inc hl
	inc hl
	inc hl
	jr .loop

INCLUDE "data/battle/automatic_weather.asm"


RainWeatherTypeModifier:
	ld a, 0
	ld [wWeatherStatModifier], a

	ld hl, wBattleMonType1
	ldh a, [hBattleTurn]
	and a
	jr z, .gotmon
	ld hl, wEnemyMonType1

.gotmon
	; Check type 1
	ld a, [hli]
	call .CheckRainType

	; Check type 2
	ld a, [hl]
	call .CheckRainType
	ret

.CheckRainType
	; Buffed types
	cp WATER
	jr z, .AddModifier
	cp ELECTRIC
	jr z, .AddModifier
	cp GRASS
	jr z, .AddModifier
	cp BUG
	jr z, .AddModifier

	; Nerfed types
	cp FIRE
	jr z, .SubtractModifier
	cp GROUND
	jr z, .SubtractModifier
	cp FLYING
	jr z, .SubtractModifier
	cp STEEL
	jr z, .SubtractModifier

	ret

.AddModifier
	ld a, [wWeatherStatModifier]
	inc a
	ld [wWeatherStatModifier], a
	ret

.SubtractModifier
	ld a, [wWeatherStatModifier]
	dec a
	ld [wWeatherStatModifier], a
	ret

SunWeatherTypeModifier:
	ld a, 0
	ld [wWeatherStatModifier], a

	ld hl, wBattleMonType1
	ldh a, [hBattleTurn]
	and a
	jr z, .gotmon
	ld hl, wEnemyMonType1

.gotmon
	; Check type 1
	ld a, [hli]
	call .CheckSunType

	; Check type 2
	ld a, [hl]
	call .CheckSunType
	ret

.CheckSunType
	; Buffed types: Fire, Grass, Ground, Bug
	cp FIRE
	jr z, .AddModifier
	cp GRASS
	jr z, .AddModifier
	cp GROUND
	jr z, .AddModifier
	cp BUG
	jr z, .AddModifier

	; Nerfed types: Water, Ice, Ghost, Dark
	cp WATER
	jr z, .SubtractModifier
	cp ICE
	jr z, .SubtractModifier
	cp GHOST
	jr z, .SubtractModifier
	cp DARK
	jr z, .SubtractModifier

	; Neutral type
	ret

.AddModifier
	ld a, [wWeatherStatModifier]
	inc a
	ld [wWeatherStatModifier], a
	ret

.SubtractModifier
	ld a, [wWeatherStatModifier]
	dec a
	ld [wWeatherStatModifier], a
	ret

