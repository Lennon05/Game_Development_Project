extends CharacterBody2D


const JUMP_VELOCITY = -650.0
var player = null
var run_speed = 100
var health = 3

func _physics_process(delta: float) -> void:
	
	#changes movement if player is close enough to the zombie
	if player:
		#moves zombie towards player
		velocity.x = position.direction_to(player.position).x * run_speed
		#if player is above zombie, jump when on ground
		if self.position.y > player.position.y + 5 and is_on_floor():
			velocity.y = JUMP_VELOCITY
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	move_and_slide()


#detects if player has entered the deteciton radius
func _on_detect_area_body_entered(body: Node2D) -> void:
	player = body

#detects if a player has exited the detection radius
func _on_detect_area_body_exited(_body: Node2D) -> void:
	player = null
	
#having zombie take damage on hit, and killing zombie when health = 0
func take_damage():
	health = health - 1
	if health == 0:
		queue_free()
		get_parent().increment_kill_counter()

#damages objects (particularly the player) when contact is made with the zombies hurtbox
func _on_hurt_area_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage()
