function _CreateToneSound(_freq1, _freq2, _dur_sec, _vol, _wave_type) {
	var _rate = 22050;
	var _samples = max(1, floor(_rate * _dur_sec));
	var _buf = buffer_create(_samples * 2, buffer_fixed, 2);

	for (var i = 0; i < _samples; i++) {
		var _t = i / _rate;
		var _prog = i / _samples;
		var _freq = lerp(_freq1, _freq2, _prog);
		var _env = (1 - _prog) * min(1, _prog * 20);
		var _phase = _t * _freq * 2 * pi;

		var _val = 0;
		if (_wave_type == "square") {
			_val = (sin(_phase) >= 0) ? 1 : -1;
		} else if (_wave_type == "tri") {
			_val = (2 / pi) * arcsin(sin(_phase));
		} else {
			_val = sin(_phase);
		}

		var _s = clamp(round(_val * _env * _vol * 32767), -32767, 32767);
		buffer_write(_buf, buffer_s16, _s);
	}

	return audio_create_buffer_sound(_buf, buffer_s16, _rate, 0, _samples * 2, audio_mono);
}

function _CreateAmbientBGMSound() {
	var _rate = 22050;
	var _dur_sec = 8.0;
	var _samples = floor(_rate * _dur_sec);
	var _buf = buffer_create(_samples * 2, buffer_fixed, 2);

	// Notas pentatonicas suaves (C4, E4, G4, A4, D4, G4, E4, C4)
	var _notes = [261.63, 329.63, 392.00, 440.00, 293.66, 392.00, 329.63, 261.63];
	var _note_len = _samples / array_length(_notes);

	for (var i = 0; i < _samples; i++) {
		var _idx = min(array_length(_notes) - 1, floor(i / _note_len));
		var _local = (i - (_idx * _note_len)) / _note_len;
		var _t = i / _rate;

		var _f = _notes[_idx];
		var _pad = _notes[(_idx + 2) % array_length(_notes)] * 0.5;
		var _env = sin(_local * pi); // Fade suave em cada nota
		var _wave = (sin(_t * _f * 2 * pi) * 0.65) + (sin(_t * _pad * 2 * pi) * 0.35);

		var _s = clamp(round(_wave * _env * 0.22 * 32767), -32767, 32767);
		buffer_write(_buf, buffer_s16, _s);
	}

	return audio_create_buffer_sound(_buf, buffer_s16, _rate, 0, _samples * 2, audio_mono);
}

function AudioInit() {
	if (!variable_global_exists("sfx_volume")) global.sfx_volume = 0.7;
	if (!variable_global_exists("bgm_volume")) global.bgm_volume = 0.45;

	if (variable_global_exists("audio_ready") && global.audio_ready) {
		return;
	}
	global.audio_ready = true;

	global.snd_place = _CreateToneSound(340, 220, 0.06, 0.45, "tri");
	global.snd_rotate = _CreateToneSound(520, 680, 0.04, 0.35, "sine");
	global.snd_remove = _CreateToneSound(260, 140, 0.08, 0.4, "tri");
	global.snd_deliver = _CreateToneSound(587, 880, 0.14, 0.45, "sine");
	global.snd_dispatch = _CreateToneSound(392, 440, 0.12, 0.3, "tri");
	global.snd_alert = _CreateToneSound(440, 330, 0.15, 0.35, "square");
	global.snd_click = _CreateToneSound(600, 720, 0.04, 0.35, "sine");
	global.snd_bgm = _CreateAmbientBGMSound();

	global.bgm_inst = audio_play_sound(global.snd_bgm, 0, true);
	audio_sound_gain(global.bgm_inst, global.bgm_volume, 0);
}

function PlaySFX(_snd, _pitch) {
	if (!variable_global_exists("audio_ready") || !global.audio_ready) return;
	if (global.sfx_volume <= 0.01) return;

	var _inst = audio_play_sound(_snd, 1, false);
	audio_sound_gain(_inst, global.sfx_volume, 0);
	if (!is_undefined(_pitch)) {
		audio_sound_pitch(_inst, _pitch);
	}
}

function UpdateBGMVolume() {
	if (variable_global_exists("bgm_inst") && audio_exists(global.bgm_inst)) {
		audio_sound_gain(global.bgm_inst, global.bgm_volume, 0);
	}
}
