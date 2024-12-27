extends ColorRect

var one_time1 = false
var one_time2 = false
var one_time3 = false
var outer_radius = material.get("shader_parameter/outerRadius")

func _ready() -> void:
	Global.heal = false
	visible = true

func _process(delta: float) -> void:
	if Global.health == 4:
		$health.play("RESET")
	if Global.health == 3 and one_time1 == false and Global.heal == false:
		$health.play("3")
		one_time1 = true
	if Global.health == 2 and one_time2 == false and Global.heal == false:
		$health.play("2")
		$"../../../../../../../pulse".stop()
		one_time2 = true
	if Global.health == 1 and one_time3 == false and Global.heal == false:
		$health.play("1")
		$"../../../../../../../pulse".play("pulse")
		one_time3 = true
