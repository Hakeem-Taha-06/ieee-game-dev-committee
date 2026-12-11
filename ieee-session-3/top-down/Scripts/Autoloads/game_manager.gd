extends Node

var current_level := 0

var levels := [
	"res://Scenes/level1.tscn",
	"res://Scenes/level2.tscn",
	"res://Scenes/level3.tscn"
]

func _ready() -> void:
	EventBus.finish_area_entered.connect(_on_finish_area_entered)

func _on_finish_area_entered(body: Node2D):
	if body is Player:
		current_level += 1
		if current_level >= levels.size():
			print("YOU WON THE GAME!!!! WOOOOOO")
			current_level = 0
		get_tree().change_scene_to_file.call_deferred(levels[current_level])
