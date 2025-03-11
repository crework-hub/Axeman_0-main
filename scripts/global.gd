extends Node3D

var player
var ex_pos

var player_blocking = true
var crosshair_interact: bool
var crosshair_interact_people: bool
var cassete_level = 0
var cassete_anim = 0
var cassete_scene = 0
var tv_player = false
var camera_move = false
var location = null
var player_axe_interact = false
var player_arm_axe_stay = false
var player_axe = false
var player_kill = false
var axe_shape = false
var after_killing = false
var go_to_nightmare = 0
var monster_move = false
var rotting_room = 0
var cassete_anim2 = 0
var cassete_level2 = 0
var camera_move2 = false
var location_end = 0
var kills = 0
var escapes = 0
var peple_kill = false
var anyact_victims = 0
var stamina
var stamina_sprint
var health = 4
var player_ctsn
var timer

func people_kill():
	peple_kill = true
	Global.kills += 1
	Global.anyact_victims += 1

func _ready():
	pass

func _process(delta):
	clamp(health, 0, 4)
	if health == 0:
		get_tree().reload_current_scene()
		health = 4
	if location == 1:
		if cassete_scene == 0 and cassete_anim != 3 or cassete_anim2 != 3:
			if Input.is_action_just_pressed("escape"):
				if tv_player == false and player_blocking == false:
					get_tree().quit()
	else:
		if Input.is_action_just_pressed("escape"):
			get_tree().quit()
