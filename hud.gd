extends CanvasLayer

var crystals = 0
var lives = 3
var can_lose_life = true

func update_counter():
	$CrystalCounter.text = "💎 " + str(crystals) + " / 10"

func add_crystal():
	crystals += 1
	update_counter()
func lose_life():
	lives -= 1
	$LifeCounter.text = "❤️ " + str(lives)

	if lives <= 0:
		$LifeCounter.text = "GAME OVER"
		get_tree().paused = true
		get_node("../GameOverScreen").show()
	if lives <= 0:
		$LifeCounter.text = "GAME OVER"
		get_tree().paused = true
func damage_cooldown():
	can_lose_life = false
	await get_tree().create_timer(1.5).timeout
	can_lose_life = true
