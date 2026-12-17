
extends Node2D

var speed: float = 250
var dead: bool = false

@onready var hitbox: Area2D = $Area2D
@onready var score_area: Area2D = $ScoreArea

var scored: bool = false

func _ready() -> void:
	hitbox.body_entered.connect(_on_body_entered)
	score_area.body_entered.connect(_on_score_area_entered)

func _physics_process(delta: float) -> void:
	position.x -= speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not dead:
		dead = true
		Engine.time_scale = 0.0
		await get_tree().create_timer(1.5, true, false, true).timeout
		Engine.time_scale = 1.0
		get_tree().reload_current_scene()

func _on_score_area_entered(body: Node2D) -> void:
	if body is CharacterBody2D and not scored:
		scored = true
		ScoreManager.add_point()
		score_area.set_deferred("monitoring", false)
