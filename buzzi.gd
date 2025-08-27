extends CharacterBody2D
@export var player: Player1
@export var Health: int = 10

var speed = 300

var killedplayer = false

var maxdistance = 450

func _physics_process(delta):
	var distance = self.global_position.distance_to(player.global_position)
	if distance < maxdistance:
		
		var collision = move_and_collide((player.global_position - self.global_position).normalized() * speed * delta)

		if collision:
			collided(collision.get_collider())
		if Health <= 0 and killedplayer == false:
			var splat = $BloodSplat.duplicate()
			splat.visible = true
			splat.global_position = self.global_position
			
			owner.add_child(splat)
			splat.get_node("Died").play(1)
			player.owner.get_node("Camera2D").get_node("GUI").Score += 15
			queue_free()		

		

func collided(body):
	if body.is_in_group("player"):
		body.get_node("Explosion").play(0.5)
		body.get_node("AnimatedSprite2D").visible = false
		body.get_node("BloodSplat").visible = true
		killedplayer = true
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://title screen.tscn")
