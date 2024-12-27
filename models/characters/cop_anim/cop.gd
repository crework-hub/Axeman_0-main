extends CharacterBody3D


var kick_kd = false
var one_time = false
var one_time2 = false
var one_time3 = false
var one_time4 = false
var one_time5 = false

var state = "idle"

@onready var arm_stick: RayCast3D = $arm_stick
@onready var ray_cast_3d = $RayCast3D
@export var movement_speed: float = 5.0
@onready var navigation_agent: NavigationAgent3D = get_node("NavigationAgent3D")

func _ready() -> void:
	$stick_area/CollisionShape3D.disabled = true
	await  get_tree().create_timer(2.0, false)
	$RayCast3D.enabled = true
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
	
	if state == "run_to_player":
		look_at(next_path_position, Vector3.UP)
	rotation.x = 0
	move_and_slide()


func _on_velocity_computed(safe_velocity: Vector3):
	velocity = safe_velocity
	move_and_slide()

func _process(delta):
	#обнаружение игрока для удара
	if arm_stick.is_colliding():
		if "player" in arm_stick.get_collider().get_groups() and state =="run_to_player":
			ray_cast_3d.enabled = false
			if kick_kd == false:
				state = "kick"
			if kick_kd == true:
				state = "not_kick"
	#обнаружение игрока
	if ray_cast_3d.is_colliding():
		if "player" in ray_cast_3d.get_collider().get_groups() and state !="run_to_player":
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
		"run_to_player":
			run()
		"kick":
			if one_time4 == false:
				ray_cast_3d.enabled = false
				kick()
				kick_kd = true
				one_time4 = true
		"not_kick":
			if one_time5 == false:
				ray_cast_3d.enabled = false
				not_kick()
				one_time5 = true
	if state == "run_to_player" and one_time == false:
		
		one_time = true

func idle():
	print("idle")
	$cop_with_stick/AnimationPlayer.set_deferred("speed_scale", 1.0)
	$cop_with_stick/AnimationPlayer.play("idle")
	
func run():
	$cop_with_stick/AnimationPlayer.set_deferred("speed_scale", 1.0)
	$cop_with_stick/AnimationPlayer.play("run")
	set_movement_target(Vector3(Global.player.position))
	movement_speed = 5.0
	recalculate_path()


func fright():
	print("fright")
	await get_tree().create_timer(0.5, false).timeout
	state = "run_to_player"
	
func look():
	var a = Quaternion(transform.basis)
	var po = Global.player.transform.origin
	po.y = transform.origin.y
	var b = Quaternion(transform.looking_at(po, Vector3.UP).basis)
	var c = a.slerp(b,1.0)
	transform.basis = Basis(c)

func recalculate_path():
	set_movement_target(navigation_agent.target_position)

#func _on_entity_focused(visibillity):
	#$RayCast3D.enabled = false
	#movement_speed = 0
	#$Kill_Area.set_deferred("monitorable",false)
	#$Kill_Area.set_deferred("monitoring",false)
	#$Area3D.set_deferred("monitoring",false)
	#$Area3D.set_deferred("monitorable",false)
	#one_time2 = false
	#state = "idle"
	
func kick():
	print("kick")
	$Timer.start()
	movement_speed = 0
	$cop_with_stick/AnimationPlayer.set_deferred("speed_scale", 1.4)
	$cop_with_stick/AnimationPlayer.play("kick")
	look()
	one_time5 = false

func not_kick():
	print("not_kick")
	movement_speed = 0
	$cop_with_stick/AnimationPlayer.play("idle")
	look()

func end_kick():
	ray_cast_3d.enabled = true
	state = "run_to_player"
	one_time4 = false


func _on_timer_timeout() -> void:
	print("timer")
	state = "run_to_player"
	kick_kd = false
	one_time5 = false

func show_coll_stick():
	$stick_area/CollisionShape3D.disabled = false
	
func hide_coll_stick():
	$stick_area/CollisionShape3D.disabled = true
