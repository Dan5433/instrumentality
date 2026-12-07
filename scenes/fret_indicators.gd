extends Node2D

@export var indicator_radius = 5

@onready var conductor: AudioStreamPlayer = $"../Conductor"
@onready var song_manager: Node2D = $"../Song Manager"


func _process(delta: float) -> void:
	queue_redraw()
	pass


func _draw() -> void:
	var song = song_manager.song
	
	for string in song.size():
		var proximity_to_beat := 100000.0
		var fret_position: int
		for i in song[string].size():
			var fret = song[string][i]
			for note in fret:
				var proximity = abs(conductor.beat - note)
				if(proximity < proximity_to_beat):
					fret_position = i
					proximity_to_beat = proximity
					
		draw_fret_indicator(string, fret_position)


func draw_fret_indicator(string: int, fret_position: int):
	var x = 365
	for i in fret_position:
		x += 120 - i * 5.75
	var indicator_position = Vector2(x, 407 + string * 31)
	draw_circle(indicator_position, indicator_radius, Color.GRAY)
