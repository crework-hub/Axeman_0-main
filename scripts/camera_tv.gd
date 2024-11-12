extends Camera3D

@onready var ray_cast_3d = $RayCast3D
var mouse_position: Vector2
var one_time_1 = false
var one_time_2 = false

func _ready():
	Global.location = 1
	if Global.location == 1:
		$move.play("stay")

func _process(delta):
	if Global.location == 1:
		if Global.cassete_anim == 4 and one_time_1 == false:
			get_tree().change_scene_to_file("res://scenes/forest.tscn")
			Global.tv_player == false
			one_time_1 = true
		if Global.cassete_anim2 == 4 and one_time_2 == false:
			get_tree().change_scene_to_file("res://models/AZS/azs.tscn")
			Global.tv_player == false
			one_time_2 = true
		if Global.tv_player == true:
			if Input.is_action_just_pressed("left_click"):
				mouse_position = get_viewport().get_mouse_position()
				ray_cast_3d.target_position = project_local_ray_normal(mouse_position) * 100.0
				ray_cast_3d.force_raycast_update()
		
				if ray_cast_3d.is_colliding():
					print(mouse_position)
					print("colliding")
					print(ray_cast_3d.get_collider().get_parent().get_groups())
					if "cassete_num1" in ray_cast_3d.get_collider().get_parent().get_groups():
						ray_cast_3d.get_collider().get_parent().cassete_1()
					if "cassete_num1_2" in ray_cast_3d.get_collider().get_parent().get_groups():
						ray_cast_3d.get_collider().get_parent().cassete_1_2()
					if "cassete_num2" in ray_cast_3d.get_collider().get_parent().get_groups():
						ray_cast_3d.get_collider().get_parent().cassete_2()
					if "cassete_num2_2" in ray_cast_3d.get_collider().get_parent().get_groups():
						ray_cast_3d.get_collider().get_parent().cassete_2_2()
