extends Area3D

var one_time = false
var one_time2 = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_area_3d_area_entered(area):
	$"../wind/AnimationPlayer".play("enter")


func _on_area_3d_area_exited(area):
	$"../wind/AnimationPlayer".play("exit")
