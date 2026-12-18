extends Node2D

var active = false

func _ready() -> void:
	visible = false

func spawn(spawn_pos):
	active = true
	visible = true
	position = spawn_pos.position

func despawn():
	active = false
	visible = false

func _process(_delta: float) -> void:
	if active:
		position.y += 7
		if position.y >= 800:
			despawn()
