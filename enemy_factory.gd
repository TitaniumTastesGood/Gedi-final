extends Node

var spawnables = {}

func _ready():
	spawnables.set("alien1", preload("res://alien_1.tscn"))
	spawnables.set("alien2", preload("res://alien_2.tscn"))
	spawnables.set("alien3", preload("res://alien_3.tscn"))
	spawnables.set("alien4", preload("res://alien_4.tscn"))
	spawnables.set("alien5", preload("res://alien_5.tscn"))

func get_spawn(id: String):
	var scene = spawnables[id]
	var instance = scene.instantiate()
	return instance

func add_spawn(id: String, parent: Node):
	var instance = get_spawn(id)
	parent.call_deferred("add_child", instance)
	return instance
