extends Node

@onready var player = $other/player


func _ready():
	Global.player_axe_interact = true
	Global.player_axe = true
	Global.player_blocking = true
	Global.monster_move = false
	Global.player_blocking = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	$other/player/wake_up.play("stay")
	$other/player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("always")
	
func _input(event):
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
