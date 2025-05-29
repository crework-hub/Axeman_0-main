extends RichTextLabel


func _process(delta):
	if Global.peple_kill == true:
		text = "[b][fill][color=darkred][outline_size=5]УБИЙСТВА: %s" % Global.kills
		Global.peple_kill = false
