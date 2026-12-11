extends Area2D

@export var RADIUS := 128

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		EventBus.pressure_plate_pressed.emit(position, RADIUS)

func _draw() -> void:
	draw_circle(Vector2.ZERO, RADIUS, Color.RED, false, 2, false)
