extends Node3D

@onready var knock: AudioStreamPlayer3D = $monster_with_skeleton/knock
@onready var view: RayCast3D = $player/head/view
@onready var camera: Camera3D = $player/head/eyes/shake_camera/Camera3D

var ot = false
var ot2 = false

var view_monster = 0

func _ready() -> void:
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
	$monster_with_skeleton.set_deferred("visible", true)

func _physics_process(delta: float) -> void:
	if camera.is_position_in_frustum(Vector3(10.647, 4.474, -0.803)):
		view_monster = 1
	else:
		view_monster = 0

func _process(delta: float) -> void:
	if view_monster == 1 and ot == false:
		$monster_with_skeleton/AnimationPlayer.play("monster_peek")
		ot = true
		ot2 = false
	if view_monster == 0 and ot2 == false:
		$monster_with_skeleton/AnimationPlayer.play_backwards("monster_peek")
		ot2 = true
		ot = false


func _on_timer_timeout() -> void:
	knock.playing = true
