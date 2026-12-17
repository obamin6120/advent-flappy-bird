extends Node2D

@export var spike_scene: PackedScene

const SPAWN_INTERVAL = 2.0

var timer = 0.0

func _ready() -> void:
	timer = 0.0
	ScoreManager.reset_score()

func _process(delta: float) -> void:
	timer += delta

	if timer >= SPAWN_INTERVAL:
		timer = 0.0
		spawn_spike()

func spawn_spike() -> void:
	var spike = spike_scene.instantiate()
	get_parent().add_child(spike)

	spike.position = Vector2(1200, randf_range(-200, 200))
