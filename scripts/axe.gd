extends Node3D



func _on_area_3d_interacted(interactor):
	Global.player_axe_interact = true
	Global.player_axe = true
	hide()
	position.z = 100


func _on_area_3d_focused(interactor):
	Global.crosshair_interact = true
	Global.crosshair_interact_people = true


func _on_area_3d_unfocused(interactor):
	Global.crosshair_interact_people = false
	Global.crosshair_interact = false
