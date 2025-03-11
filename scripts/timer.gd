extends Control

var one_time = false
var one_time2 = false
var one_time3 = false

var timer = 0

func _ready() -> void:
	Reset_timer()
	$timer.visible = false
	$end.play("RESET")
	$timer.text="[b][shake level=1 rate=20][fill][color=darkred][outline_size=5] "+str(minutes)+":"+str(seconds)


var seconds = 0
var minutes = 0
var Dseconds = 15
var Dminutes = 0

func _process(delta: float) -> void:
	if minutes == 0 and seconds == 0 and one_time2 == false:
		$Timer.stop()
		$end.play("vis_off")
		Global.timer = false
		$start.play()
		one_time2 = true
	if Global.anyact_victims >= 2 and one_time == false:
		await get_tree().create_timer(1.0, false).timeout
		Global.timer = true
		$timer.visible = true
		$Timer.start()
		one_time = true

func _on_timer_timeout() -> void:
	if seconds == 0:
		if minutes > 0:
			minutes -= 1
			seconds = 60
	seconds -= 1
	$timer.text="[b][shake level=1 rate=20][fill][color=darkred][outline_size=5] "+str(minutes)+":"+str(seconds)
	
func Reset_timer():
	seconds = Dseconds
	minutes = Dminutes
