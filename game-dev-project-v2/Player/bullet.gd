extends Area2D

var speed = 1000


func _physics_process(delta: float) -> void:
	#moves bullet in desired direction
	position += transform.x * speed * delta
	

#detects if bullet has had collision
func _on_body_entered(body: Node2D) -> void:
	queue_free()
	
	#runs the take damage command on appropiate objects
	if body.has_method("take_damage"):
		body.take_damage()
