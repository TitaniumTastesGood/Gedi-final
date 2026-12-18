extends CharacterBody2D

var player_gun
const SPEED = 360.0

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		if player_gun == null:
			player_gun = get_node("Gun")
		player_gun.shoot()

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
