extends Node2D

var killCount = 0
@onready var counter: Label = $"Kill Counter"
@onready var spawners: Node2D = $"Spawners"
@onready var game_over_screen: Control = $"Camera2D/Game Over Screen"
@onready var final_kill_count: Label = $"Camera2D/Game Over Screen/Final Kill Count"
const MAIN = preload("res://Menus/Main.tscn")

#increments kill counter (duh)
func increment_kill_counter():
	killCount += 1
	counter.text = "KILLS: " + str(killCount)


#stops enemy spawns and brings up game over screen
func end_game():
	game_over_screen.visible = true
	final_kill_count.text = "Your final kill count was: " + str(killCount)
	spawners.queue_free()
	

#reloads scene, acting as a restart
func _on_Restart_button_pressed() -> void:
	get_viewport().set_input_as_handled()
	get_tree().reload_current_scene()

#quits the game
func _on_quit_button_pressed() -> void:
	get_viewport().set_input_as_handled()
	get_tree().quit()
