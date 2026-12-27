extends CharacterBody2D
var sprint = 100
var airjump = 1
const SPEED = 50
const JUMP_VELOCITY = -300
@onready var animations: AnimatedSprite2D = $Animations
@onready var heart: Sprite2D = $Heart
@onready var heart_2: Sprite2D = $Heart2
@onready var heart_3: Sprite2D = $Heart3
@onready var area_2d: Area2D = $"../Area2D"
var offset = Vector2(-8, 0)
var offset2 = Vector2(-8, 4)
var offset3 = Vector2(-8, 8)

func _ready() -> void:
	print(get_tree())
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * 1.5
		
	if Input.is_action_just_pressed("Pause"):
		get_tree().change_scene_to_file("res://mainMenu.tscn")

	heart.position = area_2d.position + offset
	heart_2.position = area_2d.position + offset2
	heart_3.position = area_2d.position + offset3
	
	if Global.hearts == 1:
		heart.visible = false
	elif Global.hearts == 0:
		heart_2.visible = false
	elif Global.hearts == -1:
		heart_3.visible = false
		
		
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and airjump > 0:
		velocity.y = JUMP_VELOCITY
		airjump += -1
	if is_on_floor():
		airjump = 1
	
	var direction := Input.get_axis("Left", "Right")
	
	if direction > 0:
		animations.flip_h = false
	elif direction < 0:
		animations.flip_h = true
	#play animation
	if is_on_floor():
		if direction == 0:
			animations.play("Idle")
		else:
			animations.play("Run")
	else:
		animations.play("Jump")
		
	if Input.is_action_just_pressed("Pause"):
		pause()

	if direction:
		velocity.x = direction * SPEED
		if Input.is_action_pressed("Run"):
			velocity.x = direction * sprint
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	

func pause() -> void:
	var tree = get_tree()

	if tree != null:
		print("Changing scene...")
		tree.call_deferred("change_scene_to_file", "res://mainMenu.tscn")
	else:
		print("Scene tree is NULL!")
