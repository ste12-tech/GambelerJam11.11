extends Area2D
@onready var timer: Timer = $Timer



func _on_body_entered(body: Node2D) -> void:
	print("working")
	if Global.hearts == 0:
		print("You died!")
		Engine.time_scale = 0.5
		body.get_node("CollisionShape2D").queue_free()
		timer.start()
		
	#else:



func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
	Global.hearts = 2


func _on_body_exited(body: Node2D) -> void:
	Global.hearts -= 1
