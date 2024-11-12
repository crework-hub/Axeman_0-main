extends Area3D

var one_time_1 = true
var one_time_2 = true

func _ready():
	$focus_unfocus.play("unfocus")

func _on_area_3d_focused(interactor):
	Global.crosshair_interact = true
	if Global.tv_player == false and Global.crosshair_interact == true:
		$focus_unfocus.play("focus")

func _on_area_3d_unfocused(interactor):
	Global.crosshair_interact = false
	if Global.tv_player == false:
		$focus_unfocus.play("unfocus")

func _on_area_3d_interacted(interactor):
	Global.tv_player = true
	Global.player_blocking = true


func _process(delta):
	if Global.tv_player == true:
		$focus_unfocus.play("unfocus")
