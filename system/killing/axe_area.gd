extends Kill

@export var player: CharacterBody3D

var cached_closest: Killing

func _ready() -> void:
	controller = player

func _physics_process(_delta: float) -> void:
	var new_closest: Killing = get_closest_killing()
	if new_closest != cached_closest:
		if is_instance_valid(cached_closest):
			not_in_axe_shape(cached_closest)
		if new_closest:
			in_axe_shape(new_closest)
		cached_closest = new_closest
		
	

func _on_area_exited(area: Killing) -> void:
	if cached_closest == area:
		not_in_axe_shape(area)
