extends CharacterBody2D

@export var Health: int = 5
@export var Player: Player1

var speed = 100
var travelling = speed
var killedplayer = false

var pos = 0
var maxpos = 10000

func _physics_process(delta):
	var collision = move_and_collide(transform.x * travelling * delta)
	pos += travelling
	if pos > maxpos:
		travelling = -speed
	if pos < -maxpos:
		travelling = speed
	if collision:
		collided(collision.get_collider())
	if Health <= 0 and killedplayer == false:
		var splat = $BloodSplat.duplicate()
		splat.visible = true
		splat.global_position = self.global_position
		
		owner.add_child(splat)
		splat.get_node("Died").play(1)
		Player.owner.get_node("Camera2D").get_node("GUI").Score += 5
		queue_free()
		

func collided(body):
	if body.is_in_group("player"):
		body.get_node("Explosion").play(0.5)
		body.get_node("AnimatedSprite2D").visible = false
		body.get_node("BloodSplat").visible = true
		killedplayer = true
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://title screen.tscn")
