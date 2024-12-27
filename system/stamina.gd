extends TextureProgressBar

@onready var player: Player = $"../../../../../../.."


var axe_value
var axe_kick
var one_time = false
var one_time2 = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	value = 2500
	axe_value = 0
	visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input_dir = Input.get_vector("left", "right", "forward", "backward")
	if Global.player_blocking == false or Global.stamina == true:
		value -= axe_value
		if Input.is_action_pressed("sprint") and input_dir != Vector2.ZERO and player.contusion == false and Global.tv_player == false: 
			value -= 2
			if value == 0:
				player.current_speed = player.walking_speed

		if value <= 2000 and (!Input.is_action_pressed("sprint") or input_dir == Vector2.ZERO):
			value += 1
	
		if (Input.is_action_pressed("sprint") and input_dir != Vector2.ZERO) or (Input.is_action_pressed("sprint") and input_dir == Vector2.ZERO):
			visible = true
			if one_time == false:
				$showhide.play("show")
				one_time2 = false
				one_time = true
		if !Input.is_action_pressed("sprint"):
			if one_time2 == false:
				$showhide.play_backwards("show")
				one_time = false
				one_time2 = true
		if value <= 300:
			axe_kick = false
		if value >= 300:
			axe_kick = true
		if $"../../../../../Hands".axe_kick_start == true:
			axe_value = 4
		else:
			axe_value = 0
	if Global.stamina == false:
		if Global.stamina_sprint == true:
			value = 2000
		if Global.stamina_sprint == false:
			value = 0

func _on_timer_timeout() -> void:
	$"../../../../../Hands".axe_kick_start = false
