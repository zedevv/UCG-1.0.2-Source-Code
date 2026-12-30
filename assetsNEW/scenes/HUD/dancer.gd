extends Sprite2D
class_name Dancer
var song_position_in_beats = 0
var last_reported_beat = 0
var master: Master
var currentmusic: AudioStreamPlayer
var bpm
var song_position = 0
var anim_frame = 0

@export var player_override: AudioStreamPlayer
@onready var anim: AnimationPlayer = $AnimationPlayer



var skews = [18.6, 0, -18.6, 0]
var positions = [Vector2(640, 428), Vector2(640, 444), Vector2(640, 428), Vector2(640, 444)]
var scales = [Vector2(0.109, 0.16), Vector2(0.172, 0.089), Vector2(0.109, 0.16), Vector2(0.172, 0.089)]


func _ready() -> void :
	texture = Master.costume.graphic
	material = Master.costume.material



	if player_override != null:
		currentmusic = player_override
	else:
		master = get_parent().get_parent().get_parent() as Master
		currentmusic = master.current_song
	if currentmusic != null and currentmusic.stream != null:
		if currentmusic.stream is AudioStreamSynchronized:
			bpm = currentmusic.stream.get_sync_stream(0).get_bpm()
		else:
			bpm = currentmusic.stream.get_bpm()
		bpm *= 2


func _process(delta: float) -> void :
	if currentmusic != null and currentmusic.stream != null:
		song_position = currentmusic.get_playback_position() + AudioServer.get_time_since_last_mix()
		song_position -= AudioServer.get_output_latency()
		song_position_in_beats = song_position / (60 / bpm)
		song_position_in_beats += 0.5
		report_beat()

func report_beat():
	if currentmusic != null and currentmusic.stream != null:

		if !currentmusic.stream_paused:
			if last_reported_beat != round(song_position_in_beats):
				last_reported_beat = round(song_position_in_beats)
				anim_frame += 1
				if anim_frame == 4:
					anim_frame = 0
				anim.seek(0.2 * (anim_frame - 1), true)
