extends Node3D


@onready var pos = $pos


func _ready():
	Global.ex_pos = self

func _physics_process(delta):
	$EXIT.look_at(Global.player.transform.origin, Vector3.DOWN)
	$EXIT.rotation.x = deg_to_rad(90)
