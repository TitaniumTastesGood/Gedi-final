extends CharacterBody2D

var player_gun
var shoot_cooldown = 0.3
var shoot_timer = 8
var dead = false
const SPEED = 360.0

func _process(_delta: float) -> void:
	if Input.is_action_pressed("shoot"):
		if !dead:
			if player_gun == null:
				player_gun = get_node("/root/Root/Player_Gun")
			if shoot_timer >= shoot_cooldown:
				player_gun.shoot()
				shoot_timer = 0
	if Input.is_action_just_pressed("shoot"):
		if dead:
			get_node("/root/Root/You_Died_Text").visible = false
			visible = true
			dead = false
			position = Vector2(576, 550)
			get_node("/root/ScoreManager").reset_score()
			get_node("/root/WaveManager").reset()

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	
	if shoot_timer <= shoot_cooldown:
		shoot_timer += delta

func die_painfully():
	get_node("/root/Root/You_Died_Text").visible = true
	dead = true
	visible = false

func _on_area_2d_area_entered(area: Area2D) -> void:
	if !area.get_parent().get("kills_enemies"):
		die_painfully()
