# Plant.gd
extends Node2D
 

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
var max_stage := 3 # jumlah stage terakhir (0..4 => total 5 frame)
var frame_size := Vector2(16, 16) # ukuran frame dalam sprite sheet
var stage_time := 3.0 # detik tiap stage (ubah sesuai keinginan)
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

func farmed():
	return
# Klik/panen
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if growth_stage == max_stage:
			# di sini bisa panggil fungsi untuk memberi item ke player
			print("Harvested crop")
			queue_free()
