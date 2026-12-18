extends Node2D

@onready var enemy = preload("res://Enemies/zombie.tscn")



func _on_timer_timeout() -> void:
	var newEnemy = enemy.instantiate()
	newEnemy.position = position
	get_parent().get_parent().add_child(newEnemy)
