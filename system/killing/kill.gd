extends Area3D

class_name Kill

var controller: Node3D

func in_axe_shape(killing: Killing) -> void:
	killing.killing_axe.emit(self)

func not_in_axe_shape(killing: Killing) -> void:
	killing.not_killing_axe.emit(self)

func get_closest_killing() -> Killing:
	var list: Array[Area3D] = get_overlapping_areas()
	var distance: float
	var closest_distance: float = INF
	var closest: Killing = null

	for killing in list:
		distance = killing.global_position.distance_to(global_position)

		if distance < closest_distance:
			closest = killing as Killing
			closest_distance = distance

	return closest
