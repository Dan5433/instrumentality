extends Node2D

@onready var manager: Node2D = $"../Song Manager"
@export var indicator_radius = 5

var held_frets = [
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
	[false,false,false,false,false,false,false,false,false,false],
]

func _process(delta: float) -> void:
	var previous_held_frets = held_frets.duplicate(true)
	
	for fret in held_frets.size():
		for note in held_frets[fret].size():
			held_frets[fret][note] = false
	
	if(Input.is_action_pressed("guitar1.1")):
		held_frets[0][0] = true
	if(Input.is_action_pressed("guitar1.2")):
		held_frets[0][1] = true
	if(Input.is_action_pressed("guitar1.3")):
		held_frets[0][2] = true
	if(Input.is_action_pressed("guitar1.4")):
		held_frets[0][3] = true
	if(Input.is_action_pressed("guitar1.5")):
		held_frets[0][4] = true
	if(Input.is_action_pressed("guitar1.6")):
		held_frets[0][5] = true
	if(Input.is_action_pressed("guitar1.7")):
		held_frets[0][6] = true
	if(Input.is_action_pressed("guitar1.8")):
		held_frets[0][7] = true
	if(Input.is_action_pressed("guitar1.9")):
		held_frets[0][8] = true
	if(Input.is_action_pressed("guitar1.10")):
		held_frets[0][9] = true
	
	if(Input.is_action_pressed("guitar2.1")):
		held_frets[1][0] = true
	if(Input.is_action_pressed("guitar2.2")):
		held_frets[1][1] = true
	if(Input.is_action_pressed("guitar2.3")):
		held_frets[1][2] = true
	if(Input.is_action_pressed("guitar2.4")):
		held_frets[1][3] = true
	if(Input.is_action_pressed("guitar2.5")):
		held_frets[1][4] = true
	if(Input.is_action_pressed("guitar2.6")):
		held_frets[1][5] = true
	if(Input.is_action_pressed("guitar2.7")):
		held_frets[1][6] = true
	if(Input.is_action_pressed("guitar2.8")):
		held_frets[1][7] = true
	if(Input.is_action_pressed("guitar2.9")):
		held_frets[1][8] = true
	if(Input.is_action_pressed("guitar2.10")):
		held_frets[1][9] = true
	
	if(Input.is_action_pressed("guitar3.1")):
		held_frets[2][0] = true
	if(Input.is_action_pressed("guitar3.2")):
		held_frets[2][1] = true
	if(Input.is_action_pressed("guitar3.3")):
		held_frets[2][2] = true
	if(Input.is_action_pressed("guitar3.4")):
		held_frets[2][3] = true
	if(Input.is_action_pressed("guitar3.5")):
		held_frets[2][4] = true
	if(Input.is_action_pressed("guitar3.6")):
		held_frets[2][5] = true
	if(Input.is_action_pressed("guitar3.7")):
		held_frets[2][6] = true
	if(Input.is_action_pressed("guitar3.8")):
		held_frets[2][7] = true
	if(Input.is_action_pressed("guitar3.9")):
		held_frets[2][8] = true
	if(Input.is_action_pressed("guitar3.10")):
		held_frets[2][9] = true
	
	if(Input.is_action_pressed("guitar4.1")):
		held_frets[3][0] = true
	if(Input.is_action_pressed("guitar4.2")):
		held_frets[3][1] = true
	if(Input.is_action_pressed("guitar4.3")):
		held_frets[3][2] = true
	if(Input.is_action_pressed("guitar4.4")):
		held_frets[3][3] = true
	if(Input.is_action_pressed("guitar4.5")):
		held_frets[3][4] = true
	if(Input.is_action_pressed("guitar4.6")):
		held_frets[3][5] = true
	if(Input.is_action_pressed("guitar4.7")):
		held_frets[3][6] = true
	if(Input.is_action_pressed("guitar4.8")):
		held_frets[3][7] = true
	if(Input.is_action_pressed("guitar4.9")):
		held_frets[3][8] = true
	if(Input.is_action_pressed("guitar4.10")):
		held_frets[3][9] = true
	
	if(Input.is_action_pressed("guitar5.1")):
		held_frets[4][0] = true
	if(Input.is_action_pressed("guitar5.2")):
		held_frets[4][1] = true
	if(Input.is_action_pressed("guitar5.3")):
		held_frets[4][2] = true
	if(Input.is_action_pressed("guitar5.4")):
		held_frets[4][3] = true
	if(Input.is_action_pressed("guitar5.5")):
		held_frets[4][4] = true
	if(Input.is_action_pressed("guitar5.6")):
		held_frets[4][5] = true
	if(Input.is_action_pressed("guitar5.7")):
		held_frets[4][6] = true
	if(Input.is_action_pressed("guitar5.8")):
		held_frets[4][7] = true
	if(Input.is_action_pressed("guitar5.9")):
		held_frets[4][8] = true
	if(Input.is_action_pressed("guitar5.10")):
		held_frets[4][9] = true
	
	if(Input.is_action_pressed("guitar6.1")):
		held_frets[5][0] = true
	if(Input.is_action_pressed("guitar6.2")):
		held_frets[5][1] = true
	if(Input.is_action_pressed("guitar6.3")):
		held_frets[5][2] = true
	if(Input.is_action_pressed("guitar6.4")):
		held_frets[5][3] = true
	if(Input.is_action_pressed("guitar6.5")):
		held_frets[5][4] = true
	if(Input.is_action_pressed("guitar6.6")):
		held_frets[5][5] = true
	if(Input.is_action_pressed("guitar6.7")):
		held_frets[5][6] = true
	if(Input.is_action_pressed("guitar6.8")):
		held_frets[5][7] = true
	if(Input.is_action_pressed("guitar6.9")):
		held_frets[5][8] = true
	if(Input.is_action_pressed("guitar6.10")):
		held_frets[5][9] = true
	
	queue_redraw()
	
	for fret in held_frets.size():
		var highest_fretted = -1
		for note in previous_held_frets[fret].size():
			if(previous_held_frets[fret][note]):
				highest_fretted = note
		for note in held_frets[fret].size():
			if(note > highest_fretted and held_frets[fret][note] and not previous_held_frets[fret][note]):
				manager.handle_strum(fret, highest_fretted)


func _draw() -> void:
	for fret in held_frets.size():
		for note in held_frets[fret].size():
			if held_frets[fret][note]:
				draw_fret_indicator(fret,note)


func draw_fret_indicator(string: int, fret_position: int):
	var x = 365
	for i in fret_position:
		x += 120 - i * 5.75
	var indicator_position = Vector2(x, 407 + string * 31)
	draw_circle(indicator_position, indicator_radius, Color.BLACK)
