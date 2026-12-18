extends Node2D

var player_ref
var active = false
var kills_enemies = true

func _ready() -> void:
	visible = false
	player_ref = get_node("/root/Root/Player")

func spawn():
	active = true
	visible = true
	position = player_ref.position

func despawn():
	active = false
	visible = false
	position = Vector2(0, 0)

func _process(_delta: float) -> void:
	if active:
		position.y -= 5
		if position.y <= -10:
			despawn()
