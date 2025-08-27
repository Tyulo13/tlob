extends Area2D
var collected = false




func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player1" and collected == false:
		collected = true
		var Player = body
		Player.owner.get_node("Camera2D").get_node("GUI").Score += 1
		$Pickup.play()
		self.visible = false
		await get_tree().create_timer(1.5).timeout
		queue_free()
