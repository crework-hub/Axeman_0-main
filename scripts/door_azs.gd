extends Node3D

const OPEN = preload("res://sounds/door_azs_opeb.mp3")
const CLOSE = preload("res://sounds/door_azs_close.mp3")

var door_sound = 0
var one_time = false
var one_time1 = false

@onready var sound = $sound

func _ready():
	$AnimationPlayer.play("unfocus")

var angle = deg_to_rad(0)

func _process(delta):
	if door_sound == 1 and one_time == false:
		sound.stream = OPEN
		sound.play()
		one_time = true
		one_time1 = false
	if door_sound == 2 and one_time1 == false:
		sound.stream = CLOSE
		sound.play()
		one_time1 = true
		one_time = false
	rotation.y = lerp(rotation.y, angle, delta * 3)

func open_or_close():
	if !angle:
		door_sound = 1
		angle = deg_to_rad(95)
	else:
		door_sound = 2
		angle = deg_to_rad(0)


func _on_area_3d_interacted(interactor):
	open_or_close()



func _on_area_3d_focused(interactor):
	Global.crosshair_interact = true
	$AnimationPlayer.play("focus")


func _on_area_3d_unfocused(interactor):
	Global.crosshair_interact = false
	$AnimationPlayer.play("unfocus")
