extends CharacterBody2D

@export var speed: float = 100.0
var direction: Vector2 = Vector2.ZERO

func _ready() -> void:
	pick_random_direction()


func _process(delta: float) -> void:
	velocity = direction * speed
	move_and_slide()

func pick_random_direction() -> void:
	var angle := randf_range(0.0, TAU)
	direction = Vector2.RIGHT.rotated(angle)


func _on_timer_timeout() -> void:
	pick_random_direction()
