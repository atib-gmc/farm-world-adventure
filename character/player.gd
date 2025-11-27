extends CharacterBody2D


@export var speed = 70
@onready var animation_sprite2d = $AnimatedSprite2D
var animation_dir := "down"
var animation_state := ""


func update_sprite_direction(input: Vector2):
	match input:
		Vector2.DOWN:
			animation_dir = "down"
		Vector2.UP:
			animation_dir = "up"
		Vector2.LEFT:
			animation_dir = "left"
		Vector2.RIGHT:
			animation_dir = "right"
		
		
func update_sprite():
	if velocity.length() > 0:
		animation_state = "move_"
	else:
		animation_state = "idle_"
	return


func movement():
	var dir = Input.get_vector("left", "right", "up", "down").normalized()
	velocity = dir * speed
	
	update_sprite_direction(dir)
	update_sprite()
	if velocity.x < 0:
		animation_sprite2d.flip_h = true
		animation_dir = "right"
	if velocity.x > 0:
		animation_sprite2d.flip_h = false

	animation_sprite2d.play(animation_state + animation_dir)

func _physics_process(delta: float) -> void:
	movement()
	move_and_slide()
