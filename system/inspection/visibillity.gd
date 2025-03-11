extends Area3D

class_name Visibility

var controller: Node3D
	
func focus(entity: Entity) -> void:
	entity.focused.emit(self)

func unfocus(entity: Entity) -> void:
	entity.unfocused.emit(self)

func get_closest_focus() -> Entity:
	var list: Array[Area3D] = get_overlapping_areas()
	var distance: float
	var closest_distance: float = INF
	var closest: Entity = null
	
	for entity in list:
		distance = entity.global_position.distance_to(global_position)

		if distance < closest_distance:
			closest = entity as Entity
			closest_distance = distance

	return closest
