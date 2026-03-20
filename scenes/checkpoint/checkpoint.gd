class_name Checkpoint extends Node2D
#var active = true
#
#func _ready() -> void:
	#if position.y<-2600:
		#$PointLight2D.remove_from_group("ReduceLight")
		#$PointLight2D.enabled=false

func _on_body_entered(player):
	if(player.checkpoint!=self):
		if player.checkpoint is Checkpoint:
			player.checkpoint.disable()
		player.checkpoint = self
		#active = false
		#print(position)
		$AnimatedSprite2D.play("Up")
		#$GPUParticles2D.emitting=true
		#$PointLight2D.texture_scale=1.5
		player.get_node("Camera2D").add_trauma(0.2)
 
func disable():
	$AnimatedSprite2D.play("default")
	#$PointLight2D.texture_scale=0.5
