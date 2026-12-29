extends Node2D
class_name SongManager


@onready var sampler: SamplerInstrument = $"../Instrument/Sampler"

@export var strum_leniency := 0.5
@onready var conductor: Conductor = $"../Conductor"
@onready var score: Label = $"../Score"

@export var beat_indicator_spacing = 100.0
@export var beat_indicator_radius = 100.0

var song = [
	[[0],[],[],[],[],[],[],[],[],[],[]],
	[[],[],[],[],[],[],[],[],[],[],[]],
	[[0],[],[],[],[],[],[],[],[],[],[]],
	[[],[],[],[],[],[],[],[],[],[],[]],
	[[],[],[],[],[],[],[],[],[],[],[]],
	[[],[],[],[],[],[],[],[],[],[],[]],
]


func _process(delta: float) -> void:
	var prev_beat := 0.0
	for string in song:
		for notes in string:
			while not notes.is_empty():
				if notes[0] < conductor.beat - strum_leniency:
					notes.pop_front()
				else:
					break
	prev_beat = conductor.beat
	
	


func handle_strum(string: int, note: int):
	var notes: Array = song[string][note]
	if(notes.is_empty()):
		return
		
	var beat_difference = abs(conductor.beat - notes[0])
	if beat_difference >= strum_leniency:
		return
	
	notes.pop_front()
	var accuracy: int = round((1 - (beat_difference / strum_leniency)) * 100.0)
	score.score += accuracy


func calc_indicator_x(fret_position: int) -> float:
	if fret_position == 0:
		return 275
	
	var x := 245.0
	for i in fret_position:
		x += 120 - i * 4.5
	return x
