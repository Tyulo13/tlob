extends Area2D
@export var active: bool = false
var speed = 2000


func _physics_process(delta):
	if active:
		position += transform.x * speed * delta
	
		




func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and active:
		active = false
		body.get_node("Explosion").play(0.5)
		body.get_node("AnimatedSprite2D").visible = false
		body.get_node("BloodSplat").visible = true
		await get_tree().create_timer(1.5).timeout
		get_tree().reload_current_scene()
