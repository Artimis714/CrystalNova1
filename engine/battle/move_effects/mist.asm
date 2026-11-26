BattleCommand_Mist:
; startmist
	ld a, [wBattleWeather]
	cp WEATHER_MIST
	jr z, .failed

	ld a, WEATHER_MIST
	ld [wBattleWeather], a
	ld a, 5
	ld [wWeatherCount], a
	call AnimateCurrentMove
	ld hl, BattleText_MistStartBattleText
	jp StdBattleTextbox

.failed
	call AnimateFailedMove
	jp PrintButItFailed
