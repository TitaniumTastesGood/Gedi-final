extends Node

var spawnables = {}

func _ready():
	spawnables.set("alien1", preload("res://alien_1.tscn"))

func get_spawn(id: String):
	var scene = spawnables[id]
	var instance = scene.instantiate()
	return instance

func add_spawn(id: String, parent: Node):
	var instance = get_spawn(id)
	parent.add_child(instance)
	return instance
