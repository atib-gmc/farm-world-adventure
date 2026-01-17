# Plant.gd
extends Node2D
var wheat = preload("res://scene/wheat.tscn")
 

func _on_timer_timeout() -> void:
	print("Growth stage: %d" % growth_stage)
	if growth_stage < max_stage:
		growth_stage += 1
		update_sprite()
		if growth_stage < max_stage:
			timer.start()
		else:
			timer.stop() # sudah matang


	pass # Replace with function body.

# Konfigurasi

var growth_stage := 0
var max_stage = 3 # jumlah stage terakhir (0..4 => total 5 frame)
var frame_size := Vector2(16, 16) # ukuran frame dalam sprite sheet
var stage_time := 1.0 # detik tiap stage (ubah sesuai keinginan)
var isFarmed = false

@onready var sprite: Sprite2D = $Sprite2D
@onready var timer: Timer = $Timer

func _ready():
	# mulai di stage 0
	growth_stage = 0
	update_sprite()
	timer.wait_time = stage_time
	timer.start()

# Pastikan sambungkan sinyal Timer -> timeout -> _on_Timer_timeout
func update_sprite():
	var x = int(growth_stage) * int(frame_size.x)
	sprite.region_rect = Rect2(x, 0, frame_size.x, frame_size.y)


func harvest():
	if growth_stage == max_stage:
		print("Already harvested", wheat)
		var wheat_instance = wheat.instantiate()
		wheat_instance.position = position
		isFarmed = true
		var random_offset = Vector2(
			0,
			randf_range(-0, -20)
    	)
		var tween = get_tree().create_tween()
		tween.tween_property(wheat_instance, "position", wheat_instance.position + random_offset, 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
		tween.tween_property(wheat_instance, "position", wheat_instance.position + Vector2(0, 1), 0.2).set_ease(Tween.EASE_IN)
		get_parent().add_child(wheat_instance)
		wheat_instance.position = position # spawn di posisi player
		get_parent().call("reset")
		queue_free()
	

# Klik/panen
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if growth_stage == max_stage:
			# di sini bisa panggil fungsi untuk memberi item ke player
			print("Harvested crop")
			queue_free()
