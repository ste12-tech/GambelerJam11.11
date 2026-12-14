extends Node

@onready var game_maneger: Node = %GameManeger
@onready var label: Label = $Label
var score = 0
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
func add_point():
	score += 1
	label.text = "You collected " + str(score) + " coins"
	print(score)
	if score == 5:
		get_tree().change_scene_to_file("res://mainMenu.tscn")
