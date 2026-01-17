extends CharacterBody2D


@export var speed = 70
@onready var animation_sprite2d = $AnimatedSprite2D
@onready var animPlay = $AnimationPlayer
var animation_dir := "down"
var animation_state := ""
var action = ""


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
	if action != "":
		animPlay.play(action + animation_dir)
		return

	if velocity.length() > 0:
		animation_state = "move_"
	else:
		animation_state = "idle_"

	print(action)
	animation_sprite2d.play(animation_state + animation_dir)


func setAction(val: String):
	action = val


func movement():
	if action:
		velocity = Vector2.ZERO
		update_sprite()
		return
	var dir = Input.get_vector("left", "right", "up", "down").normalized()
	
	velocity = dir * speed
	if Input.is_action_just_pressed("hoe"):
		action = "hoe_"
	# if Input.is_action_just_pressed("axe"):
	# 	action = "axe_"
		
	update_sprite_direction(dir)
	update_sprite()
	# if velocity.x < 0:
	# 	animation_sprite2d.flip_h = true
	# 	animation_dir = "right"
	# if velocity.x > 0:
	# 	animation_sprite2d.flip_h = false

	if !action:
		animation_sprite2d.play(animation_state + animation_dir)
	# animPlay

func _physics_process(delta: float) -> void:
	movement()
	# print(action + animation_dir)
	move_and_slide()


func _on_harvest(area) -> void:
	if area.is_in_group("plant"):
		if area.has_method("harvest"):
			area.harvest()
			print("Harvestingplant", area.name)
		pass # Replace with function body.
