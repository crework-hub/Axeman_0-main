extends Control





func _ready():
	preload("res://scenes/main_room.tscn")
	Global.location = 0

func _on_start_button_pressed():
		get_tree().change_scene_to_file("res://scenes/main_room.tscn")


func _on_quit_button_pressed():
	get_tree().quit()


func _on_area_2d_mouse_shape_entered(shape_idx):
	$"../button".stream("res://sounds/effect_1.ogg")
