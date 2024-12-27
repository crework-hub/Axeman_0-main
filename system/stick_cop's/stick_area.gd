extends Kick

@export var player: CharacterBody3D

var cached_closest: Kicking

func _ready() -> void:
	controller = player

func _physics_process(_delta: float) -> void:
	var new_closest: Kicking = get_closest_kicking()
	if new_closest != cached_closest:
		if is_instance_valid(cached_closest):
			not_in_player_area(cached_closest)
		if new_closest:
			in_player_area(new_closest)
		cached_closest = new_closest
		
	

func _on_area_exited(area: Kicking) -> void:
	if cached_closest == area:
		not_in_player_area(area)
