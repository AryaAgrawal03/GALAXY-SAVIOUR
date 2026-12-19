
extends CharacterBody2D

const SPEED = 250.0
const JUMP_VELOCITY = -530.0
const GRAVITY = 980.0

func _ready():
	print("PLAYER WORKING")
	$AnimatedSprite2D.hide()
	$Sprite2D.show()

func _physics_process(delta):
	# Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Horizontal movement
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * SPEED

	# Face left or right
	if direction < 0:
		$Sprite2D.flip_h = true
		$AnimatedSprite2D.flip_h = true
	elif direction > 0:
		$Sprite2D.flip_h = false
		$AnimatedSprite2D.flip_h = false

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	move_and_slide()

	# Animation selection
	if not is_on_floor():
		$Sprite2D.hide()
		$AnimatedSprite2D.show()
		$AnimatedSprite2D.play("jump")

	elif direction != 0:
		$Sprite2D.hide()
		$AnimatedSprite2D.show()
		$AnimatedSprite2D.play("run")

	else:
		$AnimatedSprite2D.stop()
		$AnimatedSprite2D.hide()
		$Sprite2D.show()

	# Restart if player falls
	if global_position.y > 900:
		get_tree().reload_current_scene()
