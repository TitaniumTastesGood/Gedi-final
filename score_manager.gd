extends Node

var text
var score = 0

func _ready() -> void:
	text = get_node("/root/Root/Score_Label")

func listen_to_enemy(enemy):
	enemy.alien_died.connect(_on_alien_died)

func _on_alien_died(_deceased):
	gain_score(100)

func reset_score():
	score = 0
	text.text = str(score).pad_zeros(7)

func gain_score(amount:int):
	score += amount
	text.text = str(score).pad_zeros(7)
