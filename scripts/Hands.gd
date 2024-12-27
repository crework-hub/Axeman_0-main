extends Node3D

var axe_kick_start = false
var one_time_1 = false
var one_time_2 = false
@onready var hands = $"."
@onready var stamina: TextureProgressBar = $"../shake_camera/Camera3D/crosshair/CanvasLayer/Stamina"



var def_hands_pos: Vector3

func _ready():
	def_hands_pos = hands.position
	hide()
	$arms/axe2/axe/Axe_Area/CollisionShape3D
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Global.player_axe_interact == true and Global.player_arm_axe_stay == false and one_time_1 == false:
		$arms/AnimationPlayer.play("interact_arms")
		$arms/axe2/AnimationPlayer.play("interact_axe")
		$"../shake_camera/Camera3D/headmove".play("pick_up_axe")
		one_time_1 = true
	if Global.axe_shape == true:
		$arms/axe2/axe/Axe_Area/CollisionShape3D.disabled = false
	if Global.axe_shape == false:
		$arms/axe2/axe/Axe_Area/CollisionShape3D.disabled = true
	if Global.player_axe:
		if Input.is_action_just_pressed("left_click") and Global.player_blocking == false and stamina.axe_kick == true and $"../../..".contusion == false:
			fight()


func fight():
	$arms/AnimationPlayer.play("fight_arms")
	$arms/axe2/AnimationPlayer.play("fight_axe")
	$"../shake_camera/Camera3D/headmove".play("fight_with_axe")
	
func show_axe():
	$".".show()

func anim_end():
	Global.player_blocking = false
	Global.player_axe_interact = false
	
func stamina_axe():
	$"../shake_camera/Camera3D/crosshair/CanvasLayer/Stamina/Timer".start()
	axe_kick_start = true
