extends CharacterBody2D

@export var speed: float =  100.0
@export var marker: NodePath
@onready var agent: NavigationAgent2D = $NavigationAgent2D
@onready var character: AnimatedSprite2D = $AnimatedSprite2D
@onready var trust_bar: ProgressBar = $TrustBar
@onready var trust_timer: Timer = $TrustTimer
@onready var sabotage_timer: Timer = $SabotageTimer
@export var health_bottle: PackedScene 
@onready var bottle_spawn: Marker2D = $BottleSpawn

@export var trust: float = 100.0 
@export var trust_loss: float = 5.0
var in_player_view: bool = false

var moving: bool = false
var last_direction: String = "front"
var player_interactable = false

func move_to(target: Vector2) -> void:
	agent.target_position = target
	moving = true
	
func stop_moving() -> void:
	moving = false 
	velocity = Vector2.ZERO
	
	update_animation(Vector2.ZERO)
	
	
	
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
		
	
	

func _on_speech_detection_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_interactable = true
		print("stupid")


func _on_speech_detection_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_interactable = false

func set_in_player_view(view: bool) -> void:
	in_player_view = view 
	
	if view: 
		trust_timer.start()
		sabotage_timer.stop()
	if not view:
		trust_timer.stop()
		sabotage_timer.start()
	

		
func _process(delta: float) -> void:
	if player_interactable and Input.is_action_just_pressed("speech"):
		print("ahhh")
		var layout = Dialogic.start("enemy_speech")
		layout.register_character(load("res://characters/enemy.dch"), $SpeechBubble )
	trust_bar.value = trust
	if in_player_view and trust_timer.is_stopped():
		trust -= trust_loss * delta
	if trust <= 0.0:
		print("trust broken dammit")
		queue_free()
	

func spawn_health() -> void:
	var new_health = health_bottle.instantiate()
	var spawn_point = bottle_spawn
	
	add_child(new_health)
	new_health.global_position = spawn_point.global_position


func _on_trust_timer_timeout() -> void:
	trust_timer.stop()
	
	

func _on_sabotage_timer_timeout() -> void:
	var choice = randi_range(0, 1)
	if choice == 0:
		spawn_health()
	else:
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
