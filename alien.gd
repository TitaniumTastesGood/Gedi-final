extends Node2D

signal alien_died

func _ready() -> void:
	get_node("/root/Root/Enemy_Hivemind").alien_move.connect(_on_alien_move)

func _on_alien_move(move_dir):
	position += 25 * move_dir

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent().get("kills_enemies"):
		area.get_parent().despawn()
		alien_died.emit(self)
		queue_free()
