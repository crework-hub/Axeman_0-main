extends RigidBody3D

var one_time = false


# Called when the node enters the scene tree for the first time.
func _ready():
	$meat.freeze = true
	$meat/move.play("up_down")
	hide()

func _physics_process(delta: float) -> void:
	$meat.rotation_degrees.y += 30.0 * delta

func _process(delta: float) -> void:
	if $"..".is_in_group("kill1") and $"..".heal_meat == true and Global.health != 4:
		show()
		$meat/MeatCubeCell644/Area3D.set_deferred("monitoring", true)
		$meat/MeatCubeCell644/Area3D.set_deferred("monitorable", true)
	if $"..".is_in_group("kill1") and $"..".heal_meat == false and Global.health == 4:
		$meat/MeatCubeCell644/Area3D.set_deferred("monitoring", false)
		$meat/MeatCubeCell644/Area3D.set_deferred("monitorable", false)
		hide()


func _on_area_3d_focused(interactor: Interactor) -> void:
	$meat/MeatCubeCell644/foc_unfoc.play("focus")
	Global.crosshair_interact_people = true
	Global.crosshair_interact = true


func _on_area_3d_unfocused(interactor: Interactor) -> void:
	$meat/MeatCubeCell644/foc_unfoc.play("unfocus")
	Global.crosshair_interact_people = false
	Global.crosshair_interact = false


func _on_area_3d_interacted(interactor: Interactor) -> void:
	$AudioStreamPlayer.play()
	$meat/MeatCubeCell644/Area3D.set_deferred("monitoring", false)
	$meat/MeatCubeCell644/Area3D.set_deferred("monitorable", false)
	hide()
	Global.health += 1
