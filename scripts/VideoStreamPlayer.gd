extends VideoStreamPlayer

var uslovie = false

func _process(delta):
	if Global.cassete_scene == 1:
		if uslovie == false:
			play()
			uslovie = true
