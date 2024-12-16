extends CharacterBody3D

class_name Player

@onready var stamina: TextureProgressBar = $head/eyes/Camera3D/crosshair/CanvasLayer/Stamina
@onready var head = $head
@onready var eyes = $head/eyes
@onready var hands = $head/eyes/Hands
@onready var camera_3d = $head/eyes/Camera3D
@onready var arms = $head/eyes/Hands/arms

var hands_sway_amount: float = 0.1
var hands_rotation_amount: float = 0.01

var one_time = false

var current_speed = 5.0
var mouse_input: Vector2

const walking_speed = 7.0
var sprinting_speed = 12.0

const mouse_sens = 0.25

var lerp_speed = 10.0
var player_blocking = false

var direction = Vector3.ZERO
var walking = false
var sprinting = false

const head_bobbing_sprinting_speed = 22.0
const head_bobbing_walking_speed = 14.0


const head_bobbing_sprinting_intensity = 0.1
const head_bobbing_walking_intensity = 0.05

const axe_bobbing_sprinting_intensity = 0.01
const axe_bobbing_walking_intensity = 0.005

var head_bobbing_vector = Vector2.ZERO
var head_bobbing_index = 0.0
var head_bobbing_current_intensity = 0.0
var axe_bobbing_current_intensity = 0.0

func _ready():
	$head/eyes/Camera3D/crosshair/Task.hide()
	$head/eyes/Camera3D/crosshair/kills.hide()
	$head/eyes/Camera3D/crosshair/task2.hide()
	$madness.play()
	$madness.volume_db = -80
	Global.player = self
	one_time = false
	$head/eyes/Camera3D/crosshair/CanvasLayer2/vhs_next.hide()
	$head/eyes/Camera3D/crosshair/black/black.hide()
	$head/eyes/Camera3D/crosshair/text.hide()

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _input(event):
	if Global.player_blocking == false:
		if event is InputEventMouseMotion:
			rotate_y(deg_to_rad(-event.relative.x * mouse_sens))
			head.rotate_x(deg_to_rad(-event.relative.y * mouse_sens))
			head.rotation.x = clamp(head.rotation.x, deg_to_rad(-89), deg_to_rad(89))
			mouse_input = event.relative

func Animation_end():
	Global.player_blocking = false
 
func _process(delta):
	if Global.kills == 1:
		$madness.volume_db = -35
	if Global.kills == 2:
		$madness.volume_db = -25
	if Global.kills == 3:
		$madness.volume_db = -20
	if Global.kills == 4:
		$madness.volume_db = -10
	if Global.kills == 5:
		$madness.volume_db = 0
	if Global.after_killing == true:
		$head/eyes/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("kill")
		await get_tree().create_timer(1.0, false).timeout
		Global.after_killing = false
	if $head/eyes/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.is_playing() and Global.after_killing == true:
		$head/eyes/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.stop()
		$head/eyes/Camera3D/crosshair/CanvasLayer2/ColorRect/kill.play("kill")


func _physics_process(delta):
	if Global.player_blocking == false:
		if Input.is_action_pressed("sprint") and stamina.value !=0:
			walking = false
			sprinting = true
			current_speed = sprinting_speed
		else:
			current_speed = walking_speed
			sprinting = false
			walking = true
			

	if sprinting: 
		head_bobbing_current_intensity = head_bobbing_sprinting_intensity
		head_bobbing_index += head_bobbing_sprinting_speed*delta
		axe_bobbing_current_intensity = axe_bobbing_sprinting_intensity
	elif walking:
		head_bobbing_index += head_bobbing_walking_speed*delta
		head_bobbing_current_intensity = head_bobbing_walking_intensity
		axe_bobbing_current_intensity = axe_bobbing_walking_intensity
	
	if not is_on_floor():
		velocity.y -= gravity * delta * 5



	if Global.player_blocking == false:
		var input_dir = Input.get_vector("left", "right", "forward", "backward")
		direction = lerp(direction,(transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized(), delta*lerp_speed)
		if direction:
			velocity.x = direction.x * current_speed
			velocity.z = direction.z * current_speed
			
		else:
			velocity.x = move_toward(velocity.x, 0, current_speed)
			velocity.z = move_toward(velocity.z, 0, current_speed)
			
	
		if is_on_floor() && input_dir != Vector2.ZERO:
			head_bobbing_vector.y = sin(head_bobbing_index)
			head_bobbing_vector.x = sin(head_bobbing_index/2)+0.5
			eyes.position.y = lerp(eyes.position.y, head_bobbing_vector.y*(head_bobbing_current_intensity/2.0),delta*lerp_speed)
			eyes.position.x = lerp(eyes.position.x, head_bobbing_vector.x*head_bobbing_current_intensity,delta*lerp_speed)
		else:
			eyes.position.y = lerp(eyes.position.y, 0.0,delta*lerp_speed)
			eyes.position.x = lerp(eyes.position.x, 0.0,delta*lerp_speed)
			
		if is_on_floor() && input_dir != Vector2.ZERO:
			head_bobbing_vector.y = sin(head_bobbing_index)
			head_bobbing_vector.x = sin(head_bobbing_index/2)+0.5
			hands.position.y = lerp(hands.position.y, head_bobbing_vector.y*(axe_bobbing_current_intensity/2.0),delta*lerp_speed)
			hands.position.x = lerp(hands.position.x, head_bobbing_vector.x*axe_bobbing_current_intensity,delta*lerp_speed)
		else:
			hands.position.y = lerp(hands.position.y, 0.0,delta*lerp_speed)
			hands.position.x = lerp(hands.position.x, 0.0,delta*lerp_speed)

	mouse_input = lerp(mouse_input, Vector2.ZERO, 10 * delta)
	arms.rotation.y = lerp(arms.rotation.y, mouse_input.y * hands_rotation_amount, 10 * delta)
	arms.rotation.x = lerp(arms.rotation.x, mouse_input.x * hands_rotation_amount, 10 * delta)
	
	if Global.player_blocking == true:
		velocity.x = 0
		velocity.z = 0


	move_and_slide()
