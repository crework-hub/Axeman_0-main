extends Node3D

var one_time = false

func _process(delta):
	if Global.rotting_room == 0:
		hide()
	if Global.rotting_room == 1 and one_time == false:
		remove_from_group("cassete_num2_2")
		one_time = true

func cassete_2():
	Global.cassete_level = 1
	Global.cassete_level2 = 1
	add_to_group("cassete_num2_2")

func cassete_2_2():
	Global.cassete_anim2 = 2
