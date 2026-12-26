extends ColorRect

func _ready() -> void:
	var shape = RectangleShape2D.new()
	shape.size = size
	var collision = CollisionShape2D.new()
	collision.shape = shape
	collision.position = size / 2
	var area = Area2D.new()
	area.set_script(preload("res://hazard.gd"))
	area.add_child(collision)
	add_child(area)
