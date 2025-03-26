extends Node3D

var sound_holodos = false
var one_time = false
var number = 0
var one_time2 = false

func _ready():
	Global.player_blocking = true
	Global.stamina = true
	$wake_up.play()
	$player/head/eyes/shake_camera/Camera3D/crosshair/black.hide()
	Global.location = 1
	Global.cassete_anim = 0
	Global.cassete_level = 0
	Global.cassete_scene = 0
	$switch.light_count = 1
	if Global.location == 1:
		$player/wake_up.play("wake_up_player")
		$player/head/eyes/shake_camera/Camera3D/headmove.play("headmove")
		$player/head/eyes/shake_camera/Camera3D.current = true
		$camera_tv.current = false
	
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("wake_up")
	
func _process(delta):
	if Global.rotting_room == 1 and one_time2 == false:
		Global.location_end = 0
		Global.cassete_anim = 0
		Global.cassete_anim2 = 0
		Global.cassete_level = 0
		Global.cassete_level2 = 0
		Global.cassete_scene = 0
		Global.camera_move2 = false
		Global.camera_move = false
		Global.tv_player = false
		$cassete_2.show()
		one_time2 = true
	if Global.rotting_room == 0:
		$cassete_2.show()
		$MeshInstance3D.show()
		$Cube_002/rotting.play("0")
	if Global.rotting_room == 1:
		$Cube_002/rotting.play("1")
		$MeshInstance3D.hide()
	if $switch.light_count == 0:
		$OmniLight3D.hide()
		$Cube_010/switch.play("off")
	if $switch.light_count == 1:
		$OmniLight3D.show()
		$Cube_010/switch.play("on")
	if Global.location == 1:
		if Global.tv_player == true:
			$camera_tv.current = true
			$player/head/eyes/shake_camera/Camera3D.current = false
		if Input.is_action_just_pressed("escape"):
			if Global.cassete_scene == 0 and Global.cassete_anim != 3:
				if Global.tv_player == true and Global.cassete_level == 0:
					Global.tv_player = false
					Global.player_blocking = false
					$player/head/eyes/shake_camera/Camera3D.current = true
					$camera_tv.current = false
				else:
					if Global.tv_player == true:
						Global.cassete_level = 0
	if Global.tv_player == true:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	if $holodos/door_holod_up.door_sound == 1 or $holodos/door_holod_down.door_sound == 1:
		sound_holodos = true
	if sound_holodos == true and one_time == false:
		$holodos/sound/sound.play("on")
		$holodos/sound.play()
		one_time = true
	if sound_holodos == false:
		$holodos/sound/sound.play("off")
		await get_tree().create_timer(1.0, false).timeout
		$holodos/sound.stop()
		one_time = false
	if $holodos/door_holod_up.door_sound == 2 or $holodos/door_holod_down.door_sound == 2:
		sound_holodos = false
	if $holodos/door_holod_up.door_sound == 0 or $holodos/door_holod_down.door_sound == 0:
		sound_holodos = false
