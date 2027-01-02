extends Node2D
class_name SongManager


@export var strum_leniency := 0.5
@onready var conductor: Conductor = $"../Conductor"
@onready var score: Label = $"../Score"
@onready var instrument: StringInstrument = $"../Instrument"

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

func _ready() -> void:
	load_midi("res://songs/DontForget.mid")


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


func load_midi(path: String):
	var midi = MidiFileParser.load_file(path)
	if midi.tracks.size() != 1:
		return
	
	var time_division = midi.header.time_division
	var bpm := 120
	
	for event in midi.tracks[0].events:
		if event is MidiFileParser.Meta:
			if event.type == MidiFileParser.Meta.Type.SET_TEMPO:
				bpm = event.bpm
		if not event is MidiFileParser.Midi:
			continue
			
		event = event as MidiFileParser.Midi
		if event.status != MidiFileParser.Midi.Status.NOTE_ON:
			continue
		
		var time: float = event.absolute_ticks * 60.0 / (bpm * time_division)
		instrument.add_note(event.key, event.octave, time)
