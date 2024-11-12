extends Visibility

@export var player: CharacterBody3D

var cached_closest: Entity

func _ready() -> void:
	controller = player

func _physics_process(_delta: float) -> void:
	var new_closest: Entity = get_closest_focus()
	if new_closest != cached_closest:
		if is_instance_valid(cached_closest):
			unfocus(cached_closest)
		if new_closest:
			focus(new_closest)
		cached_closest = new_closest
		
		

func _on_area_exited(area: Entity) -> void:
	if cached_closest == area:
		unfocus(area)
