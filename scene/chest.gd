extends Area2D

@onready var animSprite = $AnimatedSprite2D

func _on_body_entered(body: Node2D) -> void:
    if body.is_in_group("player"):
        animSprite.play("chest_open")

func _on_body_exited(body: Node2D) -> void:
    if body.is_in_group("player") && animSprite.animation:
        animSprite.play("chest_close")
