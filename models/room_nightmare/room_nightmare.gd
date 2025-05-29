extends Node3D

@onready var knock: AudioStreamPlayer3D = $monster_with_skeleton/knock
@onready var camera: Camera3D = $player/head/eyes/shake_camera/Camera3D

var ot = false
var ot2 = false
var ot3 = false

var view_monster = 0
var window = 0
var timer_timeout = 0

func _ready() -> void:
	$TV/TV/screen/switch.play("off")
	$environment_light/OmniLight3D/dark.play("good")
	$player/head/eyes/shake_camera/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("wake_up")
	Global.player_blocking = true
	Global.stamina = true
	Global.player_ctsn = true
	Global.stamina_sprint = true
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	Global.anyact_victims = 0
	Global.after_killing = false
	Global.player_axe = false
	Global.player_kill = false
	Global.player_axe_interact = false
	$player/wake_up.play("wake_up_player")
	$player/head/eyes/shake_camera/Camera3D/headmove.play("headmove")
	$player/head/eyes/shake_camera/Camera3D.current = true
	$monster_with_skeleton/AnimationPlayer.play("monster_peek")

func _physics_process(delta: float) -> void:
	if window == 1:
		$monster_with_skeleton.set_deferred("visible", true)
		if camera.is_position_in_frustum(Vector3(10.647, 4.474, -0.803)):
			view_monster = 1
		else:
			view_monster = 0
	else: $monster_with_skeleton.set_deferred("visible", false)

func _process(delta: float) -> void:
	if timer_timeout == 1 and camera.is_position_behind(Vector3(10.647, 4.474, -0.803)) and ot3 == false:
		window = 1
		view_monster = 0
		knock.playing = true
		ot3 = true
	if view_monster == 1 and ot == false:
		$monster_with_skeleton/AnimationPlayer.play("monster_peek")
		$monster_with_skeleton/hide_m.play("hide_m")
		$horror_sound.playing = true
		ot = true
		ot2 = false
	if view_monster == 0 and ot2 == false:
		if timer_timeout == 0:
			$monster_with_skeleton/AnimationPlayer.play_backwards("monster_peek")
			ot2 = true
			ot = false


func _on_timer_timeout() -> void:
	timer_timeout = 1
	
func hide_m():
	window = 0

func hide_m_dark():
	$environment_light/OmniLight3D/dark.play("DARK")

func kick_window():
	await get_tree().create_timer(8.0, false).timeout
	$TV/attention.play("video")
	$TV/sound.playing = true
	$TV/TV/screen/switch.play("on")
	$TV/Control/SubViewport/VideoStreamPlayer.play()

func darkness():
	$darkness.playing = true

func off():
	$TV/TV/screen/switch.play("off")

func try_open_door():
	$try_open_door.playing = true

func dark_end():
	$environment_light/OmniLight3D/dark.play_backwards("DARK_2")

func after_video():
	$after_video.play("events_after_video")

func lite_door_knock():
	$knock_door.lite_knock()

func hard_door_knock():
	$knock_door.hard_knock()

func amb_after_vid():
	$ambient_after.playing = true

func shake1_camera():
	$player.trauma = true

func break_door():
	$door/AnimationPlayer.play("break")
	$player/head/eyes/shake_camera/Camera3D/headmove.play("monster_open_door")
