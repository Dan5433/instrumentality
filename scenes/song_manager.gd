extends Node2D

@export var strum_leniency = 0.5
@onready var conductor: AudioStreamPlayer = $"../Conductor"
@onready var score: Label = $"../Score"

var song = [
	[[1],[],[],[],[],[],[],[],[],[]],
	[[],[2],[],[],[],[],[],[],[],[]],
	[[],[],[3],[],[],[],[],[],[],[]],
	[[],[2],[],[],[],[],[],[],[],[]],
	[[],[],[],[4],[],[],[],[],[],[]],
	[[],[],[],[],[5],[],[],[],[],[]],
]


func _process(delta: float) -> void:
	for string in song:
		for notes in string:
			while not notes.is_empty():
				if notes[0] < conductor.beat - strum_leniency:
					notes.pop_front()
				else:
					break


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
	
