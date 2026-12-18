extends Node

var score_man
var enemy_gun
var move_time = 0
var time_until_move = 1.5
var shoot_time = 0
var time_until_shot = 0.2
var enemies_left = 0
var enemy_list = []
var next_dir = Vector2.RIGHT
var swap_to_dir
var moves_before_changing = 25

signal alien_move

func _ready() -> void:
	score_man = get_node("/root/ScoreManager")
	enemy_gun = get_node("/root/Root/Alien_Gun")

func _process(delta: float) -> void:
	move_time += delta
	shoot_time += delta
	if move_time >= time_until_move:
		alien_move.emit(next_dir)
		move_time = 0
		moves_before_changing -= 1
		if moves_before_changing == 0:
			if next_dir == Vector2.LEFT or next_dir == Vector2.RIGHT:
				swap_to_dir = Vector2.ZERO - next_dir
				next_dir = Vector2.DOWN
				moves_before_changing = 1
			else:
				next_dir = swap_to_dir
				moves_before_changing = 26
	if shoot_time >= time_until_shot:
		shoot_time = 0
		if enemies_left > 0:
			enemy_gun.shoot(enemy_list[randi() % enemies_left])

func register_enemy(enemy):
	enemies_left += 1
	enemy_list.append(enemy)
	enemy.alien_died.connect(_on_alien_died)
	score_man.listen_to_enemy(enemy)

func kill_them_all():
	for guy in enemy_list:
		guy.queue_free()
	enemies_left = 0
	enemy_list.clear()
	next_dir = Vector2.RIGHT
	moves_before_changing = 25
	move_time = 0
	shoot_time = 0
	time_until_move = 1.5

func _on_alien_died(deceased):
	enemies_left -= 1
	enemy_list.erase(deceased)
	if enemies_left % 5 == 0:
		time_until_move -= 0.1
	if enemies_left == 0:
		next_dir = Vector2.RIGHT
		moves_before_changing = 25
		move_time = 0
		shoot_time = 0
		time_until_move = 1.5
		get_node("/root/WaveManager").summon_wave()
