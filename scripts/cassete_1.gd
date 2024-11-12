extends Node3D

var one_time = false

func _process(delta):
	if Global.rotting_room == 1 and one_time == false:
		remove_from_group("cassete_num1_2")
		one_time = true

func cassete_1():
	Global.cassete_level = 1
	Global.cassete_level2 = 1
	add_to_group("cassete_num1_2")

func cassete_1_2():
	Global.cassete_anim = 2
