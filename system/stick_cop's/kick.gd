extends Area3D

class_name Kick

var controller: Node3D

func in_player_area(kicking: Kicking) -> void:
	kicking.kick_stick.emit(self)

func not_in_player_area(kicking: Kicking) -> void:
	kicking.not_kick_stick.emit(self)

func get_closest_kicking() -> Kicking:
	var list: Array[Area3D] = get_overlapping_areas()
	var distance: float
	var closest_distance: float = INF
	var closest: Kicking = null

	for kicking in list:
		distance = kicking.global_position.distance_to(global_position)

		if distance < closest_distance:
			closest = kicking as Kicking
			closest_distance = distance

	return closest
