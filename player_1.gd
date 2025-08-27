class_name Player1 extends CharacterBody2D


var mspeed : float = 20

func _ready():
	pass
	
func _process(delta: float):
	var direction: Vector2 = Vector2.ZERO
	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	
	
	
	
	var weight = 0.03 # float should be HIGHER at LOWER speeds
	var spd = velocity.length()
	velocity = velocity.lerp(direction * mspeed, 0.03) 
	
	
	
	velocity = velocity.clamp(Vector2(-15,-15), Vector2(15,15)) 
	$AnimatedSprite2D.scale.x = lerp($AnimatedSprite2D.scale.x, 0.5, 0.1)
	$AnimatedSprite2D.scale.y = lerp($AnimatedSprite2D.scale.y, 0.5, 0.1)
	pass
	
func _physics_process(delta: float):
	var collision = move_and_collide(velocity)
	if collision:
		$Splat.pitch_scale = randfn(1, 0.3)
		$Splat.play()
		var normal = collision.get_normal()
		
		$AnimatedSprite2D.scale.y = 0.5 + abs(normal.x)/5
		$AnimatedSprite2D.scale.x = 0.5 + abs(normal.y)/5
		velocity = velocity.bounce(normal)
		
	
