extends CharacterBody2D

@export var speed: float =  100.0
@export var marker: NodePath
@onready var agent: NavigationAgent2D = $NavigationAgent2D
@onready var character: AnimatedSprite2D = $AnimatedSprite2D

var moving: bool = false
var last_direction: String = "front"

func move_to(target: Vector2) -> void:
	agent.target_position = target
	moving = true
	
func stop_moving() -> void:
	moving = false 
	velocity = Vector2.ZERO
	
	update_animation(Vector2.ZERO)
	
	move_and_slide()
	
	
func _physics_process(delta: float) -> void:
	if not moving: 
		return
		
	if agent.is_navigation_finished():
		stop_moving()
		return
		
	var next_position = agent.get_next_path_position()
	var direction = global_position.direction_to(next_position)
	
	velocity = direction * speed
	
	move_and_slide()
	
	update_animation(direction)
	
func update_animation(direction: Vector2) -> void: 
	
	if direction.length_squared() > 0.001:
		
		if abs(direction.x) > abs(direction.y):
			last_direction = "side"
			character.flip_h = direction.x < 0
			
			if direction.x > 0:
				last_direction = "right"
			else:
				last_direction = "left"
		else:
			if direction.y > 0:
				last_direction = "front"
			else: 
				last_direction = "back"
				
	#running animations
		match last_direction:
			"front":
				character.play("running_front")
			"back":
				character.play("running_back")
			"left":
				character.flip_h = true
				character.play("running_side")
			"right": 
				character.flip_h = false
				character.play("running_side")
			
	else:
		match last_direction:
			"front":
				character.play("idle_front")
			"back":
				character.play("idle_back")
			"left":
				character.flip_h = true
				character.play("idle_side")
			"right": 
				character.flip_h = false
				character.play("idle_side")
		
	
