extends Control
@onready var title: Label = $Title
@onready var buttons: BoxContainer = $Buttons
@onready var settings_panel: Panel = $SettingsPanel


## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass


func _on_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
	Global.level += 1

func _on_settings_pressed() -> void:
	title.visible = false
	buttons.visible = false
	settings_panel.visible = true
	

func _on_exit_pressed() -> void:
	title.visible = true
	buttons.visible = true
	settings_panel.visible = false


func _on_quit_pressed() -> void:
	print("exit")
	get_tree().quit()
