extends Node2D
class_name BeatIndicators

@export var change_start_time := .5
@onready var instrument: StringInstrument = $".."


func _process(delta: float) -> void:
	queue_redraw()


# show when to hit notes
func _draw() -> void:
	var song = instrument.notes
	
	for string in song.size():
		var closest_frets: Array[int]
		var lowest_proximity := 100000.0
		
		for fret in song[string].size():
			if song[string][fret].is_empty():
				continue
				
			var time: float = song[string][fret][0]
			var proximity := absf(instrument.song_manager.time - time)
			if proximity > lowest_proximity:
				continue
				
			if proximity < lowest_proximity:
				closest_frets.clear()
			lowest_proximity = proximity
			closest_frets.append(fret)
				
		for fret in closest_frets:
			draw_note_indicator(string, fret, song[string][fret][0])


func draw_note_indicator(string: int,fret_position: int, time: float):
	var x := instrument.song_manager.calc_indicator_x(fret_position)
	
	var indicator_position = Vector2(x, 407 + string * 31)
	
	var weight := minf(absf(time - instrument.song_manager.time) / change_start_time, 1)
	var color := Color.WEB_GREEN.lerp(Color.WEB_GRAY, weight)
	draw_circle(indicator_position, 2 * instrument.indicator_radius, color)
