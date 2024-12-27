extends Node3D



func _ready() -> void:
	$objects/player.current_speed = 1.5
	$objects/player.walking_speed = 2.1
	$objects/player.sprinting_speed = 3.6
	$objects/player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer/crosshair1.show()
	$objects/player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("always")
	$objects/player/wake_up.play("stay")
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	Global.player_blocking = false
	SimpleGrass.set_interactive(true)
	Global.stamina = false
	Global.player_ctsn = false
	Global.stamina_sprint = false

func _process(delta: float) -> void:
	pass
