extends Node3D

@onready var player = $player
var one_time = false
var one_time2 = false
var one_time3 = false
var one_time4 = false


func _ready():
	preload("res://models/koshmar/room.tscn")
	Global.location = 2
	Global.player_blocking = true
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	$player/wake_up.play("stay")
	vhs_next()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("always")

func _process(delta):
	if Global.go_to_nightmare == 1 and one_time == false and Global.rotting_room == 0 and Global.location_end == 0:
		await get_tree().create_timer(0.8, false).timeout
		$player/head/eyes/shake_camera/Camera3D/crosshair/black/black/anim.play("show")
		$player/head/eyes/shake_camera/Camera3D/crosshair/black/black.show()
		get_tree().change_scene_to_file("res://models/koshmar/room.tscn")
		one_time = true
	if Global.location_end == 1 and Global.go_to_nightmare == 1 and one_time2 == false:
		get_tree().change_scene_to_file("res://scenes/main_room.tscn")
		print("next_loc")
		one_time2 = true
	if Global.after_killing == true and Global.go_to_nightmare == 0 and one_time4 == false:
		$koshmar.play("go_to_nughtmare")
		one_time4 = true
	if Global.after_killing == true and Global.go_to_nightmare == 1 and Global.rotting_room == 1 and one_time3 == false:
		Global.cassete_anim = 0
		Global.cassete_anim2 = 0
		Global.cassete_level = 0
		Global.cassete_level2 = 0
		Global.cassete_scene = 0
		Global.camera_move2 = false
		Global.camera_move = false
		Global.tv_player = false
		$next_level.play("location_end")
		one_time3 = true
	
		
	
	


func vhs_next():
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer.hide()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/vhs_next.show()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/SubViewport/VideoStreamPlayer.play()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/vhs_next/AnimationPlayer.play("play")
	await get_tree().create_timer(1.5, false).timeout
	spawn()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/vhs_next/AnimationPlayer.play("stop")
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/SubViewport/VideoStreamPlayer.stop()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer.show()
	Global.player_blocking = false



func spawn():
	player.position.x = 10.931
	player.position.y = 4.658
	player.position.z = -62.40
	player.rotation.y = rad_to_deg(-180)


func go_to_nightmare():
	Global.go_to_nightmare = 1

func end():
	Global.location_end = 1
