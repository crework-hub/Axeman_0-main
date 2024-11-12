extends Area3D

func _on_body_entered(body: CharacterBody3D):
	get_tree().quit()
