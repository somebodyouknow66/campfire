extends Node2D
@onready var timer: Timer = $Timer

@export var enemy: PackedScene
@export var friend: PackedScene
@export var spawn_points: Array[Marker2D] 

var mob: Node2D = null


func _ready() -> void:
	timer.timeout.connect(spawn_timeout)
	GameManager.health_bar = $UI/Panel/HealthBar

func spawn_timeout():
	if is_instance_valid(mob):
		return 

	var selected_mob = PackedScene
	if randf() < 0.5: 
		selected_mob = enemy
	else: 
		selected_mob = friend
	
	var instance = selected_mob.instantiate()
	var spawn = spawn_points.pick_random()
	get_parent().add_child(instance)
	
	mob = instance
	instance.global_position = spawn.global_position
