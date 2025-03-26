extends Node3D

@onready var player = $player
@onready var zone = $"1"


var angle = deg_to_rad(0)


func _ready():
	$monster/Area3D.set_deferred("monitoring", false)
	Global.cassete_anim = 0
	Global.cassete_level = 0
	Global.cassete_scene = 0
	$player/wake_up.play("stay")
	Global.player_blocking = true
	Global.location = 3
	$Camera3D/black/anim.play("hide")
	$AudioStreamPlayer3D2.play()
	$Camera3D.current = true
	$Camera3D/AnimationPlayer.play("camera_move")
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer.hide()
	Global.player_axe = false
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("always")
	$monster.hide()
	$light2.hide()
	zone.monitoring = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	

func _process(delta):
	pass

func anim_end():
	player.position = Vector3(78.136, 3.416, -11.3)
	player.rotation.y = deg_to_rad(127.2)
	zone.monitoring = true
	$player/head/eyes/shake_camera/Camera3D.current = true
	$Camera3D.current = false
	Global.player_blocking = false
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer.show()

func _on__body_entered(body: CharacterBody3D):
	$tv.hide()
	$Table.hide()
	$AudioStreamPlayer3D2.stop()
	$light3.hide()
	$lighttv_sound.play()
	$light4.hide()
	$light1_sound.play()
	$"1".queue_free()
	set_deferred("monitoring" , false)
	$AudioStreamPlayer.stop()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer.hide()
	await get_tree().create_timer(1.0, false).timeout
	Global.player_blocking = true
	player.velocity = Vector3(0, 0, 0)
	player.position = Vector3(3.54, 0.0, 1.5)
	player.rotation.y = deg_to_rad(90)
	$player/head.rotation.x = deg_to_rad(0)
	await get_tree().create_timer(3.0, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("screamer")
	$player/head/eyes/shake_camera/Camera3D/headmove.play("screamer")
	$monstr.play()
	$monster.show()
	$light2.show()
	$monstr/white_noise.play()
	await get_tree().create_timer(6.0, false).timeout
	$monstr/text.play()
	$player/head/eyes/shake_camera/Camera3D/crosshair/text.show()
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/kill_them.show()
	await get_tree().create_timer(2.0, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/kill_them.hide()
	await get_tree().create_timer(1.5, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/eat_them.show()
	$monstr/text.play()
	await get_tree().create_timer(2.0, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/eat_them.hide()
	await get_tree().create_timer(1.5, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/more_kills.show()
	$monstr/text.play()
	await get_tree().create_timer(2.0, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/more_kills.hide()
	await get_tree().create_timer(1.5, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/more.show()
	$monstr/text.play()
	await get_tree().create_timer(1.5, false).timeout
	$player/head/eyes/shake_camera/Camera3D/headmove.play("always")
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/more.hide()
	$player/head/eyes/shake_camera/Camera3D/crosshair/black/black.show()
	$player/head/eyes/shake_camera/Camera3D/crosshair/black/black/anim.play("show2")
	player.rotation.y = 0
	$monstr.stop()
	$monstr/white_noise.stop()
	$player/pulse.stop()
	player.sprinting_speed = 16.0
	player.position = Vector3(-175.23, 3.362, -50.84)
	$monster.position = Vector3(-175.23, 0, -59.64)
	await get_tree().create_timer(4.5, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/black/black.hide()
	$nightmare_run/light.show()
	await get_tree().create_timer(0.1, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/kill_yourself.show()
	$monstr/text2.play()
	$monster/voice.play()
	$player/Run_monster.play("RUN")
	$monstr/running.play()
	await get_tree().create_timer(1.5, false).timeout
	$player/head/eyes/shake_camera/Camera3D/crosshair/text/kill_yourself.hide()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer.show()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("always")
	Global.player_blocking = false
	Global.monster_move = true
	Global.stamina = false
	$nightmare_run/light5.hide()
	await get_tree().create_timer(1.0, false).timeout
	$monster/Area3D.set_deferred("monitoring", true)
	
	
