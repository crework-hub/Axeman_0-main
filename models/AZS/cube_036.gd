extends MeshInstance3D

var angle = deg_to_rad(0)

const OPEN = preload("res://sounds/jg-032316-sfx-door-lock-locking_6U7rdkap.mp3")
const CLOSE = preload("res://sounds/jg-032316-sfx-door-lock-locking_6U7rdkap.mp3")

var door_sound = 0
var one_time = false
var one_time1 = false
@onready var sound = $AudioStreamPlayer3D

func _ready():
	$focus_unfocus.play("unfocus")


func _process(delta):
	if door_sound == 1 and one_time == false:
		sound.stream = OPEN
		sound.play()
		one_time = true
		one_time1 = false
	if door_sound == 2 and one_time1 == false:
		sound.stream = CLOSE
		sound.pitch_scale = 0.9
		sound.play()
		one_time1 = true
		one_time = false
	rotation.x = lerp(rotation.x, angle, delta * 3)

func open_or_close():
	if !angle:
		door_sound = 1
		angle = deg_to_rad(-90)
	else:
		door_sound = 2
		angle = deg_to_rad(0)

func _on_area_3d_interacted(interactor):
	open_or_close()


func _on_area_3d_focused(interactor):
	Global.crosshair_interact = true
	$focus_unfocus.play("focus")


func _on_area_3d_unfocused(interactor):
	Global.crosshair_interact = false
	$focus_unfocus.play("unfocus")
