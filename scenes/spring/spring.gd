extends Area2D

@export var strength:float=-300

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.velocity.y=min(strength*(1.5 if Input.is_action_pressed("jump") else 1.0),body.velocity.y)
	$AnimatedSprite2D.play()
