extends CharacterBody2D
signal hit

@export var speed = 30 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
var velocity = Vector2.ZERO

func _ready():
	screen_size = get_viewport_rect().size
func _process(delta):
	var weight = (1500 - velocity.length())/1500
	print(weight)
	velocity = velocity.lerp(Vector2.ZERO, 0.05 * weight) # The player's movement vector.
	if velocity.length() < 20:
		velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x += 1 * speed
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1 * speed
	if Input.is_action_pressed("move_down"):
		velocity.y += 1 * speed
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1 * speed

	if velocity.length() > 0:
		$AnimatedSprite2D.animation = "Moving"
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.animation = "Idle"
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)


func _on_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
