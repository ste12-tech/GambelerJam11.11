extends Node
@onready var _11s: Timer = $"11s"
@onready var _11m: Timer = $"11m"

@onready var game_maneger: Node = %GameManeger
@onready var label: Label = $Label
var score = 0
## Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_11s.start()
	_11m.start()


## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
func add_point():
	score += 1
	label.text = "You collected " + str(score) + " coins"
	print(score)
	if score == 5:
		get_tree().change_scene_to_file("res://mainMenu.tscn")
		Global.level += 1



func _on_s_timeout() -> void:
	Global.difficulty = Global.difficulty * 1.1
	_11s.start()
	


func _on_m_timeout() -> void:
	Global.difficulty = Global.difficulty * 11
