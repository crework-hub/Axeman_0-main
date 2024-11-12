extends AnimationPlayer

var one_time_1 = true
var one_time_2 = true
var one_time_3 = true
var one_time_4 = true
var one_time_5 = false

# Called when the node enters the scene tree for the first time.
func _ready():
	play("lay")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Global.rotting_room == 1 and one_time_5 == false:
		one_time_1 = true
		one_time_2 = true
		one_time_3 = true
		one_time_4 = true
		one_time_5 = true
		Global.camera_move = false
	if Global.location == 1:
		if Global.tv_player == true:
			if Global.cassete_level == 1 and one_time_1 == true:
				play("choise")
				Global.cassete_anim = 1
				one_time_1 = false
				one_time_2 = true
			if Global.cassete_scene == 0:
				if Input.is_action_just_pressed("escape"):
					if one_time_2 == true:
						if Global.tv_player == true and Global.cassete_anim == 1:
							play("not_choise")
							Global.cassete_level = 0
							one_time_2 = false
							one_time_1 = true
			if Global.cassete_anim == 2 and one_time_3 == true:
				play("insert_1")
				Global.cassete_anim = 3
				one_time_3 = false
			if Global.camera_move == true and one_time_4 == true:
				$"../../camera_tv/move".play("move_to_tv")
				one_time_4 = false

func animation_end_1():
	Global.cassete_scene = 1
	$"../../ambient".stop()

func move_camera():
	Global.camera_move = true
	
func next_location():
	Global.cassete_anim = 4
