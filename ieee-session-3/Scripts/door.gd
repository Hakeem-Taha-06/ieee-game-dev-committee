extends StaticBody2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	EventBus.pressure_plate_pressed.connect(_on_pressure_plate_pressed)
	
func _on_pressure_plate_pressed(pos: Vector2, r: float) -> void:
	if (pos - position).length() <= r:
		sprite_2d.visible = false
		collision_shape_2d.set_deferred("disabled", true)
