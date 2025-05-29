extends AudioStreamPlayer3D

const LITE = preload("res://sounds/door-knock-lite.mp3")
const HARD = preload("res://sounds/door-knock-hard.mp3")
const MAD = preload("res://sounds/door_punch.mp3")

func lite_knock():
	volume_db = 5
	pitch_scale = 1.0
	stream = LITE
	playing = true

func lite_knock2():
	volume_db = 5
	pitch_scale = 0.9
	stream = LITE
	playing = true

func lite_knock3():
	volume_db = 5
	pitch_scale = 0.95
	stream = LITE
	playing = true

func lite_knock4():
	volume_db = 5
	pitch_scale = 0.86
	stream = LITE
	playing = true

func lite_knoc5():
	volume_db = 5
	pitch_scale = 0.80
	stream = LITE
	playing = true

func hard_knock():
	volume_db = 5
	pitch_scale = 0.90
	stream = HARD
	playing = true

func mad_punch():
	volume_db = 50
	pitch_scale = 1.0
	stream = MAD
	playing = true

func mad_punch2():
	volume_db = 80
	pitch_scale = 0.8
	stream = MAD
	playing = true
