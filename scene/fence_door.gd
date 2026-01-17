extends Node2D


func _on_area_2d_body_entered(body: Node2D) -> void:
    $AnimatedSprite2D.play("open_down")
    pass # Replace with function body.


func _on_area_2d_body_exited(body: Node2D) -> void:
    $AnimatedSprite2D.play("close_down")
    pass # Replace with function body.
