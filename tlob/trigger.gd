extends Area2D
var collided = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player1" and collided == false:
		collided = true
		self.owner.get_node("Door").get_node("Collision").set_deferred("disabled", false)
		self.owner.get_node("Door").visible = true
		var camera = self.owner.get_node("Camera2D")
		camera.active = false
		var tween = get_tree().create_tween()
		tween.tween_property(camera, "zoom", Vector2(0.4,0.4), 5)
		tween.parallel().tween_property(camera, "global_position", Vector2(1150, -450), 5)
		body.get_node("BossFight").play()
		self.owner.get_node("gorilla").active = true
		tween.tween_callback(self.queue_free)
		
