extends CharacterBody3D
@onready var enemy = $"."
@onready var player = $"../player"

const SPEED = 3.8



func _physics_process(delta):
	look()
	if Global.monster_move == true:
		Global.stamina = false
		Global.stamina_sprint = true
	else:
		Global.stamina = true
		Global.stamina_sprint = false
	var direction = Vector3(0, 0, -SPEED).rotated(Vector3.UP, rotation.y)
	if direction and Global.monster_move == true:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	move_and_slide()

func look():
	var a = Quaternion(transform.basis)
	var po = Global.player.transform.origin
	po.y = transform.origin.y
	var b = Quaternion(transform.looking_at(po, Vector3.UP).basis)
	var c = a.slerp(b,0.1)
	transform.basis = Basis(c)
