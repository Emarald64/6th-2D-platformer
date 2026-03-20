class_name Player extends CharacterBody2D

#const gravity=800
const ACCEL = 800
const maxXSpeed=300
const JUMP_VELOCITY = -250
const maxFallSpeed=1000
const maxJumpTime=0.25
const jump_accel=-500
const stoppingAccelMultiplier=2


var hasJumped:=false
var started_timer:=false
var deaths:=0
var jumpTime:=0.0 

@onready var checkpoint:Node2D=get_node('../StartPos')


var animating:=false

#func _draw():
	#draw_circle(Vector2.ZERO,500,Color.RED,false)

#func  _process(_delta: float) -> void:
	#$Flashlights.rotation=(Input.get_axis("look_up","look_down")*PI/4)*(1 if $Flashlights.scale.x==1 else -1)

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("reset") and not animating:
		respawn()
	
	# Add the gravity.
	if not is_on_floor():
		#if $AnimatedSprite2D.frame==0 or jumpTime<maxJumpTime:$AnimatedSprite2D.frame=2
		if not animating:
			velocity.y=min((get_gravity().y * delta)+velocity.y,maxFallSpeed)
		$AnimatedSprite2D.stop()
		#$AnimatedSprite2D.frame=0
		if not started_timer:
			$coyoteTimer.start()
			started_timer=true
	else:
		#$AnimatedSprite2D.frame=0
		if velocity.x!=0:
			$AnimatedSprite2D.play()
			$AnimatedSprite2D.speed_scale=absf(velocity.x/100)
		else:
			$AnimatedSprite2D.stop()
			$AnimatedSprite2D.frame=0
		hasJumped=false
		started_timer=false
		$coyoteTimer.stop()
			
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y=min(JUMP_VELOCITY,velocity.y)
		$coyoteTimer.stop()
		hasJumped=true
		jumpTime=0
	elif Input.is_action_pressed("jump") and jumpTime<maxJumpTime and hasJumped:
		velocity.y+=jump_accel*delta
		jumpTime+=delta

	# Get the input direction and handle the movement/deceleration.
	if not animating:
		#if not is_on_floor():velocity.y+=Input.get_axis("move_up", "move_down")*200*delta
		var direction := Input.get_axis("move_left", "move_right")
		if direction:
			#get_parent().startTimer()
			$AnimatedSprite2D.flip_h=direction>0
			#$Flashlights.scale.x=signf(direction)
			velocity.x+=direction*ACCEL*delta*(1 if signf(velocity.x)==signf(direction) else stoppingAccelMultiplier)
		else:
			velocity.x-=minf(ACCEL*stoppingAccelMultiplier*delta,abs(velocity.x))*signf(velocity.x)
		velocity.x=clampf(velocity.x,-maxXSpeed,maxXSpeed)
		move_and_slide()
	else:velocity.x=0


func respawn() -> void:
	if not animating:
		# set flag
		animating=true
		# play sfx
		#$SoundPlayer.stream=preload("res://assets/sfx/hurt.wav")
		#$SoundPlayer.play()
		# shake camera
		#$Camera2D.add_trauma(0.3)
		
		# Stop walking animation
		$AnimatedSprite2D.stop()
		
		# Update ending text
		deaths+=1
		#get_node("/root/main/End Area/Deaths").text="Deaths: "+str(deaths)
		
		#if far enough from last checkpoint, blackout
		#if absf(checkpoint.global_position.x-$Camera2D.get_screen_center_position().x)>500:
		get_parent().display_screen_wipe()
		
		
		# move to checkpoint
		position=checkpoint.global_position
		velocity=Vector2.ZERO
		
		# wait for 0.5 seconds
		await get_tree().create_timer(0.5).timeout
		# reset lights
		#get_parent().setModulateBrighness(checkpointModulate)
		#setFlashlightScale(checkpointFlashlightBrightness)
		
		get_tree().call_group("reset on death","reset")
		# reset respawn flag
		animating=false

#func setFlashlightScale(val:float):
	#get_tree().set_group("flashlight","offset",Vector2.ONE*val*32)
	#get_tree().set_group("flashlight","texture_scale",val)
	#$PointLight2D3.texture_scale=val/2

#func playJumpSound()->void:
	#$SoundPlayer.stream=[preload("res://assets/sfx/jump1.wav"),preload("res://assets/sfx/jump2.wav")].pick_random()
	#$SoundPlayer.play()


#func hurtbox_entered(area: Area2D) -> void:
	#if area.get_collision_layer_value(2):
		#respawn()
