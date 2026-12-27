extends Node
var hearts = 2
var level = 1
var difficulty = 30
var currentScene = "res://Scenes/level_1.tscn"
func _physics_process(delta: float) -> void:
	if level == 1:
		currentScene = "res://Scenes/level_1.tscn"
	elif level == 2:
		pass
