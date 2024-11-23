extends Control

var one_time_1 = false

func _ready():
	$CanvasLayer/crosshair1/crosshair1.play("normal")
	$CanvasLayer/crosshair2.hide()
	$CanvasLayer2/vhs_next.hide()


func _process(delta):
	if Global.location == 2 and one_time_1 == false:
		Global.tv_player = false
		one_time_1 = true
		
	if Global.crosshair_interact == true:
		$CanvasLayer/crosshair1/crosshair1.play("interact")
		$CanvasLayer/crosshair2.show()
		if Global.crosshair_interact_people == true:
			$CanvasLayer/crosshair2/crosshair2.play("pupil")
		if Global.crosshair_interact_people == false:
			$CanvasLayer/crosshair2/crosshair2.play("pupil2")
	else:
		$CanvasLayer/crosshair1/crosshair1.play("normal")
		$CanvasLayer/crosshair2.hide()
	
	if Global.tv_player == true:
		$CanvasLayer/crosshair1.hide()
		$CanvasLayer/crosshair2.hide()
	if Global.tv_player == false:
		$CanvasLayer/crosshair1.show()
	
	
