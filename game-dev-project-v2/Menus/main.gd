extends Window

const Game = preload("res://Levels/Main_Game.tscn")

func _on_start_pressed() -> void:
	#changes to game scene on button press
	get_viewport().set_input_as_handled()
	get_tree().change_scene_to_packed(Game)
