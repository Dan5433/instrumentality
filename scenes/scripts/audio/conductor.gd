extends AudioStreamPlayer
class_name Conductor

@export var start_offset := 5.

var midi: MidiFileParser
var bpm: int
var time_division: int
@onready var sampler: SamplerInstrument = $"../Instrument/Sampler"

var beat := 0.0

func _ready() -> void:
	beat = -start_offset
	
	midi = MidiFileParser.load_file("res://songs/DontForget.mid")
	time_division = midi.header.time_division
	
	for event in midi.tracks[0].events:
		if event is MidiFileParser.Meta:
			if event.type == MidiFileParser.Meta.Type.SET_TEMPO:
				bpm = event.bpm
		if not event is MidiFileParser.Midi:
			continue
			
		event = event as MidiFileParser.Midi
		if event.status != MidiFileParser.Midi.Status.NOTE_ON:
			continue
		
		var wait := event.absolute_ticks * 60.0 / (bpm * time_division)
		play_note(event.key,event.octave,wait)

	
func play_note(note: String, octave: int, wait: float):
	if wait > 0:
		await get_tree().create_timer(wait).timeout
	sampler.play_note(note,octave)

func _process(delta: float) -> void:
	beat += bpm / 60.0 * delta
