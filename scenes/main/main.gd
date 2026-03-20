extends Node2D

func display_screen_wipe():
	$CanvasLayer/Sprite2D.texture=ImageTexture.create_from_image(get_viewport().get_texture().get_image())
	$AnimationPlayer.play("Screen Wipe")
