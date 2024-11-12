extends AnimationPlayer


func kill():
	Global.player_kill = true
	await get_tree().create_timer(1.0, false).timeout
	Global.player_kill = false

func kill_1():
	Global.axe_shape = true



func kill_2():
	Global.axe_shape = false
