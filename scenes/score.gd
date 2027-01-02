extends Label

var score = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = "Score: " + str(score)


func _on_song_manager_add_score(score_added: int) -> void:
	score += score_added
