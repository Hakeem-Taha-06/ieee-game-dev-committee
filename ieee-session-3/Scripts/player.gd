class_name Player
extends CharacterBody2D

@export var SPEED: float = 300.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var facing := "down"
var action := "idle"

func _ready() -> void:
	Engine.max_fps = 120

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction*SPEED
	move_and_slide()
	
	_update_facing_direction(direction)
	_update_animation(direction)
	
func _update_facing_direction(dir: Vector2) -> void:
	if dir == Vector2.ZERO:
		return
	
	if dir.y != 0:
		facing = "down" if dir.y > 0 else "up"
	else:
		facing = "right" if dir.x > 0 else "left"

func _update_animation(dir: Vector2) -> void:
	action = "idle" if dir == Vector2.ZERO else "move"
	animated_sprite_2d.play(action+"_"+facing)
