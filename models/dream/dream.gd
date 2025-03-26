extends Node3D



func _ready() -> void:
	Global.anyact_victims = 0
	Global.after_killing = false
	Global.player_axe = false
	Global.player_kill = false
	Global.player_axe_interact = false
	$player_pos/player.current_speed = 1.5
	$player_pos/player.walking_speed = 2.1
	$player_pos/player.sprinting_speed = 3.6
	$player_pos/player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer/crosshair1.show()
	$player_pos/player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("always")
	$player_pos/player/wake_up.play("stay")
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	Global.player_blocking = true
	SimpleGrass.set_interactive(true)
	Global.stamina = false
	Global.player_ctsn = false
	Global.stamina_sprint = false
	$player_pos/player/head/eyes/shake_camera/Camera3D/crosshair/black/black.show()
	$player_pos/player/head/eyes/shake_camera/Camera3D/crosshair/black/black/anim2.play("show")
	$player_pos/AnimationPlayer.play("wake_up")

func start():
	$ocullusion/ambient.play()

func play():
	Global.player_blocking = false

func _process(delta: float) -> void:
	pass
