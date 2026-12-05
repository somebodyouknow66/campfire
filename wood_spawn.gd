extends Node2D
@onready var timer: Timer = $Timer

@export var wood: PackedScene
@export var spawn_points: Array[Marker2D]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_wood()
	timer.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_wood() -> void:
	var new_wood = wood.instantiate()
	var spawn_point = spawn_points.pick_random()
	
	add_child(new_wood)
	new_wood.global_position = spawn_point.global_position
	print(new_wood.global_position)


func _on_timer_timeout() -> void:
	spawn_wood()
