extends CharacterBody2D
@onready var health_bar: ProgressBar = $"../UI/Panel/HealthBar"
@onready var character: AnimatedSprite2D = $AnimatedSprite2D


var speed = 400  # speed in pixels/sec

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	
	if direction != Vector2.ZERO:
		
		#running
		if direction.y > 0:
			character.play("running_front")
		elif direction.y < 0:
			character.play("running_back")
		elif direction.x > 0: 
			character.flip_h = false
			character.play("running_side") 
		elif direction.y < 0:
			character.flip_h = true
			character.play("running_side")
			
		
		#idle animations
		else: 
			if character.animation == "running_front":
				character.play("idle_front")
			elif character.animation == "running_back":
				character.play("idle_back")
			elif character.animation == "running_side":
				character.play("idle_side")
		
	
	
	# checking if health is finished.
	if (health_bar.value == 0):
		queue_free()
		
	move_and_slide()
