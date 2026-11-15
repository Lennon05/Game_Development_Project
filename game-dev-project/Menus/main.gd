extends Window

const Game = preload("res://Levels/Main_Game.tscn")

func _on_start_pressed() -> void:
	#may cause error in debugger: Condition "!is_inside_tree()" is true
	#as of now, error unsolved, but it hasn't stopped game from running
	#will continue to work on fixing it
	get_tree().change_scene_to_packed(Game)
