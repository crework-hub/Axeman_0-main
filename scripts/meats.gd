extends Node3D

var one_time = false
var eatting_meat = false

func _ready():
	show()
	

func _process(delta):
	randomize()
	if $"..".is_in_group("kill1") and one_time == false and Global.player_kill == true:
		$AudioStreamPlayer3D.play()
		$AudioStreamPlayer3D2.play()
		$blood.emitting = true
		$meat.emitting = true
		$spine.emitting = true
		$heart.emitting = true
		$pechen.emitting = true
		Global.after_killing = true
		Global.people_kill()
		one_time = true
		print("kill_male")
