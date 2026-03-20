class_name Box extends AnimatableBody2D

var velocity=Vector2.ZERO
func _physics_process(delta: float) -> void:
	velocity+=get_gravity()*delta
	position+=velocity*delta
