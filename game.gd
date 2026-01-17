extends Node2D


var frame := 0
var recording = false

func _process(_delta):
	if recording:
		record()
	if Input.is_action_just_pressed("record"):
		recording = !recording
	pass


func record():
	var img = get_viewport().get_texture().get_image()
	img.save_png("res://frames/frame_%03d.png" % frame)
	frame += 1
