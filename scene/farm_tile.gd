# FarmTile.gd
extends Area2D

var planted := false
var plant_scene = preload("res://scene/Plant.tscn") # pastikan path benar

func _input_event(viewport, event, shape_idx):
    if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
        print("Farm tile clicked")
        if not planted:
            plant_seed()

func plant_seed():
    planted = true
    var plant = plant_scene.instantiate()
    add_child(plant)
    plant.position = Vector2.ZERO # sesuaikan jika sprite perlu offset

func reset():
    planted = false
