extends Node2D

const speed = 30

var direction = 1

@onready var left: RayCast2D = $Left
@onready var right: RayCast2D = $Right
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _process(delta):
	if left.is_colliding():
		direction = 1
		animated_sprite_2d.flip_h = false
	if right.is_colliding():
		direction = -1
		animated_sprite_2d.flip_h = true
	animated_sprite_2d.position.x += speed * direction * delta
	
