extends CharacterBody2D
@onready var health_bar: ProgressBar = $"../UI/Panel/HealthBar"
@onready var character: AnimatedSprite2D = $AnimatedSprite2D


var last_direction = "front" # so animations can stay in sync 
var speed = 400  # speed in pixels/sec

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	
	if direction != Vector2.ZERO:
		
		if abs(direction.x) > abs(direction.y):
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
		
	
	# checking if health is finished.
	if (health_bar.value == 0):
		queue_free()
		
	move_and_slide()


func _on_trust_view_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy") or body.is_in_group("friend"):
		body.set_in_player_view(true)
		print("trusting")
		
	


func _on_trust_view_body_exited(body: Node2D) -> void:
	if body.is_in_group("enemy") or body.is_in_group("friend"):
		body.set_in_player_view(false)
		print("debuggin like srsly some nonsense for debugging sakes")
