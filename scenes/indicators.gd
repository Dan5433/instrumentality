extends Node2D

@export var indicator_radius = 5

var song = [
	[[1,6],[2],[3],[4],[5],[],[],[],[],[]],
	[[1],[2],[3],[4],[5],[],[],[],[],[]],
	[[1],[2],[3],[4],[5],[],[],[],[],[]],
	[[1],[2],[3],[4],[5],[],[],[],[],[]],
	[[1],[2],[3],[4],[5],[],[],[],[],[]],
	[[1],[2],[3],[4],[5],[],[],[],[],[]],
]


func _process(delta: float) -> void:
	queue_redraw()
	pass


func _draw() -> void:
	for string in song.size():
		var proximity_to_beat := 100000.0
		var fret_position: int
		for i in song[string].size():
			var fret = song[string][i]
			for note in fret:
				var proximity = abs($"../Conductor".beat - note)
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
