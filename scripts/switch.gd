extends Node3D

var light_count: float

@onready var sound = $AudioStreamPlayer3D

const SWITCH_ON = preload("res://sounds/zvuk-vklyucheniya.ogg")
const SWITCH_OFF = preload("res://sounds/zvuk-vyiklyucheniya.ogg")

func _ready():
	$focus_unfocus.play("unfocus")

func _process(delta):
	if light_count == 1:
		$AnimationPlayer.play("on")
	if light_count == 0:
		$AnimationPlayer.play("off")
	if light_count > 1:
		light_count = 0 


func _on_area_3d_focused(interactor):
	Global.crosshair_interact = true
	$focus_unfocus.play("focus")


func _on_area_3d_interacted(interactor):
	light_count += 1
	sound.pitch_scale = 1.0 + randf_range(-0.1, 0.1)
	sound.play()

func _on_area_3d_unfocused(interactor):
	Global.crosshair_interact = false
	$focus_unfocus.play("unfocus")
