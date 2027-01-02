extends HSlider


func _value_changed(new_value: float) -> void:
	Engine.time_scale = new_value
