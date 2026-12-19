extends CharacterBody2D

const SPEED = 80.0
const GRAVITY = 980.0

var LEFT_LIMIT
var RIGHT_LIMIT

func _ready():
	LEFT_LIMIT = global_position.x - 200
	RIGHT_LIMIT = global_position.x + 200
var direction = -1

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	velocity.x = direction * SPEED

	if global_position.x >= RIGHT_LIMIT:
		direction = -1
		$Sprite2D.flip_h = true
	elif global_position.x <= LEFT_LIMIT:
		direction = 1
		$Sprite2D.flip_h = false

	move_and_slide()

func _on_damage_area_body_entered(body: Node2D) -> void:
	if body.name == "player":
		var hud = get_node("../HUD")
		if hud.can_lose_life:
			hud.lose_life()
			hud.damage_cooldown()
