
extends Node2D

func _on_space_ship_body_entered(body):
	if body.name == "player":
		var hud = $HUD

		if hud.crystals >= 10:
			$WinScreen.show()
			get_tree().paused = true
		else:
			var popup = $HUD/CrystalPopup

			popup.show()
			popup.scale = Vector2(0.7, 0.7)

			var tween = create_tween()
			tween.tween_property(
				popup,
				"scale",
				Vector2(1.0, 1.0),
				0.4
			).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

			print("Collect all 10 crystals!")


func _on_popup_close_button_pressed():
	$HUD/CrystalPopup.hide()


func _on_restart_button_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()
