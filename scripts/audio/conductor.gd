extends AudioStreamPlayer
class_name Conductor


@export var start_offset := 5.0

var midi: MidiFileParser
var bpm: int
var time_division: int

var beat := 0.0
@onready var guitar_string: SamplerInstrument = $"../Guitar String"


func _ready() -> void:
	beat = -start_offset
	return
	midi = MidiFileParser.load_file("res://songs/DontForget.mid")
	time_division = midi.header.time_division
	
	var prev_ticks := 0
	for event in midi.tracks[0].events:
		if event is MidiFileParser.Meta:
			if event.type == MidiFileParser.Meta.Type.SET_TEMPO:
				bpm = event.bpm
		if not event is MidiFileParser.Midi:
			continue
			
		event = event as MidiFileParser.Midi
		if event.status != MidiFileParser.Midi.Status.NOTE_ON:
			continue
		
		var wait := (event.absolute_ticks - prev_ticks) * 60.0 / (bpm * time_division)
		prev_ticks = event.absolute_ticks
		await get_tree().create_timer(wait).timeout
		guitar_string.play_note(event.key,event.octave)
		

func _process(delta: float) -> void:
	beat += bpm / 60.0 * delta
