extends AudioStreamPlayer
class_name Conductor

@export var bpm := 120

@export var start_offset := 5.0
var beat := 0.0


func _ready() -> void:
	beat = -start_offset


func _process(delta: float) -> void:
	if playing:
		beat = get_playback_position() * bpm / 60
	else:
		beat += bpm / 60.0 * delta
		if beat >= 0:
			play()
