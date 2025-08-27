extends AudioStreamPlayer2D
@export var active: type

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(2).timeout
	self.queue_free()
