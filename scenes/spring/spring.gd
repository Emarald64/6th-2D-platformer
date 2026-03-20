extends Area2D

@export var strength:float=-300

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D or body is Box:
		body.velocity.y=min(strength*(1.5 if Input.is_action_pressed("jump") and (body is Player) else 1.0),body.velocity.y)
	#elif body is RigidBody2D:
		#body.apply_impulse(Vector2(0,strength-max(0,body.linear_velocity.y)),global_position-body.global_position)
	$AnimatedSprite2D.play()
