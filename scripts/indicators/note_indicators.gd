extends Node2D
class_name BeatIndicators


@export var indicator_max_multiplier := 2.0
@onready var instrument: StringInstrument = $".."


func _process(delta: float) -> void:
	queue_redraw()


# show when to hit notes
#func _draw() -> void:
#	var song = instrument.notes
#	
#	for string in song.size():
#		for i in song[string].size():
#			var fret = song[string][i]
#			for note in fret:
#				draw_note_indicator(string, i,note)


#func draw_note_indicator(string: int,fret_position: int, beat):
#	var x := song_manager.calc_indicator_x(fret_position)
#	x += indicator_spacing * (beat - conductor.beat)
#	
#	var indicator_position = Vector2(x, 407 + string * 31)
#	draw_circle(indicator_position, indicator_radius, Color.DARK_CYAN)
