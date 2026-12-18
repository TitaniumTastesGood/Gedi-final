extends Node

var root_node
var enemy_factory
var hivemind
var enemy_spread = 50

func _ready() -> void:
	await get_tree().create_timer(0.2).timeout
	summon_wave()

func reset():
	get_node("/root/Root/Enemy_Hivemind").kill_them_all()
	get_node("/root/Root/Player_Gun").despawn_all()
	get_node("/root/Root/Alien_Gun").despawn_all()
	summon_wave()

func summon_wave():
	if root_node == null:
		root_node = get_node("/root/Root")
	if enemy_factory == null:
		enemy_factory = get_node("/root/Root/Enemy_Factory")
	if hivemind == null:
		hivemind = get_node("/root/Root/Enemy_Hivemind")
	var alien
	var spawn_pos = Vector2(50, 50)
	var spawn = "alien1"
	for i in range(5):
		spawn_pos.x = 50
		for n in range(10):
			alien = enemy_factory.add_spawn(spawn, root_node)
			alien.position = spawn_pos
			spawn_pos.x += enemy_spread
			hivemind.register_enemy(alien)
		spawn_pos.y += enemy_spread
		spawn = "alien" + str(i + 2)
