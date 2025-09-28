# Player.gd
extends CharacterBody2D

@export var speed: float = 200.0

func _physics_process(delta):
	var direction = Vector2.ZERO

	# Movement input
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	# Normalize direction so diagonal isn't faster
	direction = direction.normalized()

	velocity = direction * speed
	move_and_slide()
