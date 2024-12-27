extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if is_in_group("kill1") and Global.player_kill == true:
		$police.hide()
		$"../Timer".stop()
		$"..".movement_speed = 0
		$"..".state = "idle"
		$"../arm_stick".enabled = false
		$"../RayCast3D".enabled = false
		$"../Kill_Area".set_deferred("monitorable",false)
		$"../Kill_Area".set_deferred("monitoring",false)
		$"../Area3D".set_deferred("monitoring",false)
		$"../Area3D".set_deferred("monitorable",false)
	if is_in_group("kill1") and Global.player_kill == false:
		remove_from_group("kill1")

func _on_area_3d_unfocused(interactor):
	Global.crosshair_interact_people = false
	Global.crosshair_interact = false


func _on_area_3d_focused(interactor):
	Global.crosshair_interact_people = true
	Global.crosshair_interact = true


func _on_kill_area_killing_axe(kill):
	print("add_to_group")
	add_to_group("kill1")
