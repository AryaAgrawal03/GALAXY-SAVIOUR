extends Area2D

func _on_body_entered(body):
	if body.name == "player":
		get_node("../HUD").add_crystal()
		queue_free()
