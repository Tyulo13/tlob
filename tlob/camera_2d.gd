extends Camera2D
@export var player: Player1
@export var active: bool = true

@onready var size: Vector2i = get_viewport_rect().size
# Called when the node enters the scene tree for the first time.


func _ready() -> void:
	update_position()

func _physics_process(delta: float) -> void:
	if active:
		update_position()
	
	
func update_position() -> void:
	var currentcell: Vector2i = Vector2i(player.global_position) / size

	global_position = currentcell * size
