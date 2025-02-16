extends RigidBody3D

var one_time = false


# Called when the node enters the scene tree for the first time.
func _ready():
		$meat.freeze = true
		$meat/move.play("up_down")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	show()
	$meat.rotation_degrees.y += 30.0 * delta

func _process(delta: float) -> void:
	if $"..".heal_meat == true and Global.health < 4:
		show()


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
	queue_free()
	Global.health += 1
