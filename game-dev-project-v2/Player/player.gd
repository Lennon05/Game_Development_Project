extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -600.0
const Bullet = preload("res://Player/bullet.tscn")
@onready var barrel_exit: Marker2D = $"Aim anchor/Pistol/Barrel exit"
@onready var aim_anchor: Node2D = $"Aim anchor"
var health = 3


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	#detects input, then runs the shoot command
	if Input.is_action_just_pressed("fire"):
		shoot()
		

func shoot():
	#creates bullet instance
	var bullet = Bullet.instantiate()
	
	#adds bullet instance to game based on pistol's rotation
	bullet.rotation = aim_anchor.rotation
	bullet.global_position = barrel_exit.global_position
	get_parent().add_child(bullet)
	
#function for taking player damage, and killing player when health = 0
func take_damage():
	health = health - 1
	if health == 0:
		queue_free()
		get_parent().end_game()
