extends CharacterBody2D

@export var SPEED: float = 300.0

func _ready() -> void:
	Engine.max_fps = 120

func _process(delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	position += direction*SPEED*delta
