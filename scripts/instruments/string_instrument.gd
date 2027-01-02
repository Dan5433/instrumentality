extends Node2D
class_name StringInstrument

const MAX_FRETS := 10

const SHOWCASE := true

@onready var song_manager: SongManager = $"../Song Manager"

@export var indicator_radius = 5
@export var strings = 6

var held_strings: Array[int]
var tuning: Array[int]

@export var sampler: PackedScene
var samplers: Array[Sampler]
var calculator: NoteValueCalculator

var notes = []


func _ready() -> void:
	held_strings.resize(strings)
	tuning.resize(strings)
	
	notes.resize(strings)
	for string in notes.size():
		notes[string] = []
		notes[string].resize(MAX_FRETS + 1)
		
		for fret in notes[string].size():
			notes[string][fret] = []
	
	calculator = get_node("/root/NoteValue")
	tuning[5] = calculator.get_note_value("e",2)
	tuning[4] = calculator.get_note_value("a",2)
	tuning[3] = calculator.get_note_value("d",3)
	tuning[2] = calculator.get_note_value("g",3)
	tuning[1] = calculator.get_note_value("b",3)
	tuning[0] = calculator.get_note_value("e",4)
	for tune in tuning.size():
		tuning[tune]-=1
	
	samplers.resize(strings)
	for i in samplers.size():
		samplers[i] = sampler.instantiate()
		add_child(samplers[i])


func _process(delta: float) -> void:
	for string in held_strings.size():
		var highest = 0
		for i in 10:
			if Input.is_action_pressed("fret"+str(string+1)+"."+str(i+1)):
				highest = i+1
		if highest > held_strings[string] and not Input.is_action_pressed("fret_override"):
			play_string(string)
			#song_manager.handle_strum(string, highest)
		held_strings[string] = highest
	
	queue_redraw()
	
	if notes.is_empty():
		return
	
	for string in notes.size():
		for fret in notes[string].size():
			if notes[string][fret].is_empty():
				continue
			
			if SHOWCASE and notes[string][fret][0] < song_manager.time:
				samplers[string].play_note(calculator.get_note_name(tuning[string] + fret),calculator.get_note_octave(tuning[string] + fret), 5, 0.189)
				notes[string][fret].pop_front()
			
			if not SHOWCASE and notes[string][fret][0] < song_manager.time - song_manager.strum_leniency:
				notes[string][fret].pop_front()
				
	


func _draw() -> void:
	for string in held_strings.size():
		draw_fret_indicator(string, held_strings[string])


func draw_fret_indicator(string: int, fret_position: int):
	var x := song_manager.calc_indicator_x(fret_position)
	
	var indicator_position = Vector2(x, 407 + string * 31)
	draw_circle(indicator_position, indicator_radius, Color.BLACK)


func play_string(string: int):
	var note := tuning[string] + held_strings[string]
	samplers[string].play_note(calculator.get_note_name(note),calculator.get_note_octave(note), 5, 0.189)


func add_note(tone: String, octave: int, time: float):
	var value := calculator.get_note_value(tone, octave)
	for string in notes.size():
		var min_note := tuning[string]
		if value < min_note or value >= min_note + MAX_FRETS:
			continue
			
		var fret := value - min_note
		notes[string][fret].append(time)
		return
