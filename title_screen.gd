extends Control
var cd = false

func _ready():
	$AudioStreamPlayer2D.play()

func pressed() -> void:
	if cd == false:
		cd = true
		$thwomp.play()
		$AudioStreamPlayer2D.stop()
		await get_tree().create_timer(1.5).timeout
		cd = false
		get_tree().change_scene_to_file("res://level1.tscn")
		
	
