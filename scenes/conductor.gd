extends AudioStreamPlayer

@export var bpm := 120
var beat := 0.0


func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	beat = get_playback_position() * bpm / 60
