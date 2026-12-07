extends Node2D

@export var indicator_radius = 5
@export var indicator_spacing = 100

@onready var conductor: AudioStreamPlayer = $"../Conductor"
@onready var song_manager: Node2D = $"../Song Manager"


func _process(delta: float) -> void:
	queue_redraw()
	pass


func _draw() -> void:
	var song = song_manager.song
	
	for string in song.size():
		for i in song[string].size():
			var fret = song[string][i]
			for note in fret:
				draw_note_indicator(string, i,note)


func draw_note_indicator(string: int,fret_position: int, beat):
	var x = 365
	for i in fret_position:
		x += 120 - i * 5.75
		
	x += indicator_spacing * (beat - conductor.beat)
	
	var indicator_position = Vector2(x, 407 + string * 31)
	draw_circle(indicator_position, indicator_radius, Color.DARK_CYAN)
