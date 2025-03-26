extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body: CharacterBody3D):
	$"../light11/light2".play()
	$"../../player/head/eyes/shake_camera/Camera3D/crosshair/black/black".show()
	$"../../monstr/running".stream_paused = true
	$"../light".queue_free()
	$"../light6".hide()
	$"../../player/head/eyes/shake_camera/Camera3D/crosshair/black".show()
	Global.monster_move = false
	Global.rotting_room = 1
	await get_tree().create_timer(2.0, false).timeout
	get_tree().change_scene_to_file("res://scenes/main_room.tscn")
