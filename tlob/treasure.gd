extends RigidBody2D

@export var Health: int = 5
@export var Player: Player1

var speed = 100
var travelling = speed
var killedplayer = false

var pos = 0
var maxpos = 10000

func _physics_process(delta):
	if Health <= 0 and killedplayer == false:
		var splat = $BloodSplat.duplicate()
		splat.visible = true
		splat.global_position = self.global_position
		
		owner.add_child(splat)
		splat.get_node("Died").play(1)
		Player.owner.get_node("Camera2D").get_node("GUI").Score += 35
		queue_free()
		
