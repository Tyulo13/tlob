extends AnimatedSprite2D
@export var Bullet : PackedScene
var cd = false
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	if Input.is_action_just_pressed("fire"):
		shoot()
		
func shoot():
	if cd == false and owner.visible == true:
		cd = true
		self.play("fire")
		$gunshot.pitch_scale = randfn(1, 0.1)
		$gunshot.play()
		
		
		var b = Bullet.instantiate()
		owner.owner.add_child(b)
		b.global_position = $Muzzle.global_position
		b.global_rotation = $Muzzle.global_rotation	
		await get_tree().create_timer(0.08).timeout
		
		cd = false
		
