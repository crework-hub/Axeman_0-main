extends Node3D


var one_time = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.anyact_victims >= 2 and one_time == false:
		await get_tree().create_timer(1.0, false).timeout
		$Timer.start()
		one_time = true


func _on_timer_timeout() -> void:
		$".".show()
		$police_siren.play()
		$engine.play()
		$light/flashing_light/change_light.play("change_light")
		$movement.play("arrived")

func cop_out():
	$"../COP".position.x = -4.716
	$"../COP".position.y = 0.666
	$"../COP".position.z = -37.88
	$"../COP".state = "fright"
	$"../COP2".position.x = -11.70
	$"../COP2".position.y = 0.666
	$"../COP2".position.z = -35.25
	$"../COP2".state = "fright"
