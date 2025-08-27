extends CharacterBody2D
@export var active: bool = false
@export var player: Player1
@export var Health: int = 100

var killedplayer = false
var jumping = 0
var numjumps: int = 4
var laser = 0
var numlaser: int = 0

var speed = 800
var targetpos


func _process(delta: float) -> void:
	if active:
		if Health <= 0:
			var splat = $BloodSplat.duplicate()
			splat.visible = true
			splat.global_position = self.global_position
			
			owner.add_child(splat)
			splat.get_node("Died").play(1)
			
			await get_tree().create_timer(1.5).timeout
			get_tree().change_scene_to_file("res://ending.tscn")
		if Health < 50:
			speed = 1000
			modulate = Color.RED
		if (numjumps < 4 and Health > 50) or (numjumps < 6):
			numlaser = 0
			jumping += delta
			if jumping > 0.8 or (jumping > 0.3 and Health < 50):
				
				if $AnimatedSprite2D.animation != "smash":
					$Grunt.play()
					$AnimatedSprite2D.play("smash")
			if jumping > 1  or (jumping > 0.5 and Health < 50):
				
				var pos = (player.global_position - self.global_position).normalized()
				if jumping < 1.4  or (jumping > 0.9 and Health < 50):
					targetpos = pos	
				
				
				if jumping > 2  or (jumping > 1.5 and Health < 50):
					$RockSmash.play()
					$AnimatedSprite2D.play("idle")
					jumping = 0
					numjumps += 1
				if jumping < 1.82 or (jumping > 1.53 and Health < 50):
					var collision = move_and_collide(targetpos * speed * delta)
					if collision:
						velocity = velocity.bounce(collision.get_normal())
						if collision:
							var body = collision.get_collider()	
							if body.is_in_group("player"):
								body.get_node("Explosion").play(0.5)
								body.get_node("AnimatedSprite2D").visible = false
								body.get_node("BloodSplat").visible = true
								killedplayer = true
								await get_tree().create_timer(1.5).timeout
								get_tree().reload_current_scene()
		else:
			laser += delta
			if laser > 1  or (laser > 0.05 and Health < 50):
				laser = 0
				numlaser += 1
				
				if numlaser > 4 and Health > 50:
					numjumps = 0
				elif numlaser > 25:
					numjumps = 0
				$AnimatedSprite2D.play("lasers")
				$pew.play(0.2)
				var beam = $Laser.duplicate()
				self.owner.add_child(beam)
				beam.active = true
				beam.visible = true
				
				beam.global_position = $LeftEye.global_position
				beam.look_at(player.global_position + Vector2(randi_range(-200,200), randi_range(-200,200)))
				
				var beam2 = $Laser.duplicate()
				self.owner.add_child(beam2)
				beam2.active = true
				beam2.visible = true
				
				beam2.global_position = $RightEye.global_position
				beam2.look_at(player.global_position + Vector2(randi_range(-200,200), randi_range(-200,200)))
		
	
