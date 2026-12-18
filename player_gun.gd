extends Node2D

var chamber_size = 4
var bullet_objs = []

func _ready() -> void:
	for x in chamber_size:
		var bullet = load("res://player_shot.tscn").instantiate()
		add_child(bullet)
		bullet_objs.append(bullet)

func _process(delta: float) -> void:
	pass
