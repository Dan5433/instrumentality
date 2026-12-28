extends Node2D
class_name FretIndicators


@export var indicator_radius = 5
@onready var instrument: FrettedInstrument = $".."


func _process(delta: float) -> void:
	queue_redraw()
	pass


# show what fret the closest note is
func _draw() -> void:
	var song = instrument.song_manager.song
	
	for string in song.size():
		var proximity_to_beat := 100000.0
		var fret_position: int
		for i in song[string].size():
			var fret = song[string][i]
			for note in fret:
				var proximity = abs(instrument.conductor.beat - note)
				if(proximity < proximity_to_beat):
					fret_position = i
					proximity_to_beat = proximity
					
		draw_fret_indicator(string, fret_position)


func draw_fret_indicator(string: int, fret_position: int):
	var x := instrument.song_manager.calc_indicator_x(fret_position)
	
	var indicator_position = Vector2(x, 407 + string * 31)
	draw_circle(indicator_position, indicator_radius, Color.GRAY)
