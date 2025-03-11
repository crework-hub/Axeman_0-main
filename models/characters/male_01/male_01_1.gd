extends CharacterBody3D


var one_time = false
var one_time2 = false
var one_time3 = false


var state = "idle"

@onready var ray_cast_3d: RayCast3D = $RayCast3D
@onready var ray_cast_3d_2: RayCast3D = $RayCast3D2
@onready var ray_cast_3d_3: RayCast3D = $RayCast3D3
@onready var ray_cast_3d_4: RayCast3D = $RayCast3D4
@onready var ray_cast_3d_5: RayCast3D = $RayCast3D5

@export var movement_speed: float = 6.0
@onready var navigation_agent: NavigationAgent3D = get_node("NavigationAgent3D")

func _ready() -> void:
	
	$male_01/Armature/Skeleton3D/Character_Male_01/exited.play("RESET")
	await  get_tree().create_timer(2.0, false)
	$RayCast3D.enabled = true
	$RayCast3D2.enabled = true
	$RayCast3D3.enabled = true
	$RayCast3D4.enabled = true
	$RayCast3D5.enabled = true
	navigation_agent.velocity_computed.connect(Callable(_on_velocity_computed))

func set_movement_target(movement_target: Vector3):
	navigation_agent.set_target_position(movement_target)

func _physics_process(delta):
	# Do not query when the map has never synchronized and is empty.
	if NavigationServer3D.map_get_iteration_id(navigation_agent.get_navigation_map()) == 0:
		return
	if navigation_agent.is_navigation_finished():
		return

	var next_path_position: Vector3 = navigation_agent.get_next_path_position()
	var new_velocity: Vector3 = global_position.direction_to(next_path_position) * movement_speed
	if navigation_agent.avoidance_enabled:
		navigation_agent.set_velocity(new_velocity)
	else:
		_on_velocity_computed(new_velocity)
	
	if state == "run":
		look_at(next_path_position, Vector3.UP)
	rotation.x = 0
	move_and_slide()


func _on_velocity_computed(safe_velocity: Vector3):
	velocity = safe_velocity
	move_and_slide()

func _process(delta):
	#обнаружение игрока
	if ray_cast_3d.is_colliding():
		if "player" in ray_cast_3d.get_collider().get_groups() and state !="run":
			look()
			state = "fright"
	if ray_cast_3d_2.is_colliding():
		if "player" in ray_cast_3d_2.get_collider().get_groups() and state !="run":
			look()
			state = "fright"
	if ray_cast_3d_3.is_colliding():
		if "player" in ray_cast_3d_3.get_collider().get_groups() and state !="run":
			look()
			state = "fright"
	if ray_cast_3d_4.is_colliding():
		if "player" in ray_cast_3d_4.get_collider().get_groups() and state !="run":
			look()
			state = "fright"
	if ray_cast_3d_5.is_colliding():
		if "player" in ray_cast_3d_5.get_collider().get_groups() and state !="run":
			look()
			state = "fright"
	#стейт машина
	match state:
		"idle":
			if one_time2 == false:
				idle()
				
				one_time2 = true
		"fright":
			if one_time3 == false:
				fright()
				one_time3 = true
		"run":
			run()
	if state == "run" and one_time == false:
		$scream.play()
		one_time = true

func idle():
	print("idle")
	$male_01/AnimationPlayer.play("idle")
	
func run():
	print("run")
	$male_01/AnimationPlayer.play("Armature_001|mixamo_com|Layer0")
	set_movement_target(Vector3(Global.ex_pos.position))
	recalculate_path()


func fright():
	print("fright")
	$fright.play()
	await get_tree().create_timer(1.5, false).timeout
	state = "run"
	
func look():
	var a = Quaternion(transform.basis)
	var po = Global.player.transform.origin
	po.y = transform.origin.y
	var b = Quaternion(transform.looking_at(po, Vector3.UP).basis)
	var c = a.slerp(b,1.0)
	transform.basis = Basis(c)

func recalculate_path():
	set_movement_target(navigation_agent.target_position)

func _on_entity_focused(visibillity):
	$male_01/AnimationPlayer.stop()
	movement_speed = 0
	$Kill_Area.set_deferred("monitorable",false)
	$Kill_Area.set_deferred("monitoring",false)
	$Area3D.set_deferred("monitoring",false)
	$Area3D.set_deferred("monitorable",false)
	$entity.set_deferred("monitorable",false)
	$entity.set_deferred("monitoring",false)
	one_time2 = false
	state = "idle"
	$male_01/Armature/Skeleton3D/Character_Male_01/exited.play("exited")
	$scream.stop()
	Global.escapes += 1
	Global.anyact_victims += 1
	
