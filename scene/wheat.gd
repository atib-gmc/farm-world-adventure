extends Area2D


var target_position: Vector2
var is_moving := false

func _on_body_entered(body: Node2D) -> void:
    target_position = body.global_position
    is_moving = true


func _physics_process(delta):
    if is_moving:
        global_position = global_position.move_toward(target_position, 100 * delta)

        if global_position.distance_to(target_position) < 1:
            is_moving = false
        if global_position.distance_to(target_position) < 2:
            queue_free()
