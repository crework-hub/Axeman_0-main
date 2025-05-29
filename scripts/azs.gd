extends Node3D

var one_time = false

func _ready():
	$exit/Area3D.set_deferred("monitoring",false)
	$exit/Area3D.set_deferred("monitorable",false)
	Global.escapes = 0
	Global.anyact_victims = 0
	Global.stamina = true
	$player/head/eyes/shake_camera/Camera3D/crosshair/Task.show()
	$player/head/eyes/shake_camera/Camera3D/crosshair/kills.show()
	Global.kills = 0
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	Global.player_blocking = true
	Global.player_kill = false
	Global.location = 3
	Global.tv_player = false
	Global.cassete_anim = 0
	Global.cassete_anim2 = 0
	Global.cassete_level = 0
	Global.cassete_level2 = 0
	Global.cassete_scene = 0
	Global.camera_move2 = false
	Global.camera_move = false
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer/crosshair1.show()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("always")
	$player/wake_up.play("stay")
	vhs_next()
	$wind.play()

func vhs_next():
	print("vhs_next")
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer.hide()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/vhs_next.show()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/SubViewport/VideoStreamPlayer.play()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/vhs_next/AnimationPlayer.play("play")
	await get_tree().create_timer(1.5, false).timeout
	spawn()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/vhs_next/AnimationPlayer.play("stop")
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/SubViewport/VideoStreamPlayer.stop()
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer.show()
	$song.play()
	task()

func spawn():
	print("vhs_next")
	$player.position.x = 0.842
	$player.position.y = 3.912
	$player.position.z = -43.09
	$player.rotation.y = deg_to_rad(180)

func task():
	$player/head/eyes/shake_camera/Camera3D/crosshair/kills/AnimationPlayer.play("show")
	$player/head/eyes/shake_camera/Camera3D/crosshair/Task/Tasktext2/AnimationPlayer.play("show")
	Global.player_axe_interact = true
	Global.player_axe = true
	$player/head/eyes/shake_camera/Camera3D/crosshair/task2.show()
	$player/head/eyes/shake_camera/Camera3D/crosshair/task2/Task/AnimationPlayer.play("enter")
	Global.player_blocking = false

func _process(delta: float) -> void:
	if Global.timer == false:
		$exit/Area3D.set_deferred("monitoring",false)
		$exit/Area3D.set_deferred("monitorable",false)
	if Global.timer == true and Global.escapes == 2:
		$exit/Area3D.set_deferred("monitoring",true)
		$exit/Area3D.set_deferred("monitorable",true)


func _on_area_3d_interacted(interactor: Interactor) -> void:
	Global.player_blocking = true
	get_tree().change_scene_to_file("res://models/room_nightmare/room_nightmare.tscn")


func _on_area_3d_focused(interactor: Interactor) -> void:
	Global.crosshair_interact = true

func _on_area_3d_unfocused(interactor: Interactor) -> void:
	Global.crosshair_interact = false
