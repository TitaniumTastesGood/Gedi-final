extends Node

var chamber_size = 8
var bullet_objs = []

func _ready() -> void:
	for x in chamber_size:
		var bullet = load("res://player_shot.tscn").instantiate()
		add_child(bullet)
		bullet_objs.append(bullet)

func shoot():
	var bul = bullet_objs.pop_front()
	bul.spawn()
	bullet_objs.append(bul)

func despawn_all():
	for bullet in bullet_objs:
		bullet.despawn()
