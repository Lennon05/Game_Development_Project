extends Node2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#gets mouse postion
	var cursor_postion = get_global_mouse_position()
	
	#rotates Aim anchor, and thus pistol, to mouse postion
	var rotation_angle = global_position.angle_to_point(cursor_postion)
	rotation = rotation_angle
