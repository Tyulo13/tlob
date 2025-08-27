extends CharacterBody2D

var speed = 1000

func _physics_process(delta):
	var collision = move_and_collide(transform.x * speed * delta)
	if collision:
		collided(collision.get_collider())
		

func collided(body):
	if body.is_in_group("mobs"):
		body.Health -= 1
		body.get_node("Hurt").play(0.05)
	queue_free()
