extends Area2D

var speed = 700

func _physics_process(delta: float) -> void:
	#moves bullet in desired direction
	position += transform.x * speed * delta
