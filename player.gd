extends CharacterBody2D
@onready var health_bar: ProgressBar = $"../UI/Panel/HealthBar"
@onready var character: AnimatedSprite2D = $AnimatedSprite2D


var speed = 400  # speed in pixels/sec

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	
	
	if direction.y > 0:
		character.play("idle_front")
	
	if direction.y < 0:
		character.play("idle_back")
		
	if direction.x < 0:
		character.flip_h = true
		character.play("idle_side")
	
	if direction.x > 0: 
		character.flip_h = false
		character.play("idle_side")
	
	# checking if health is finished.
	if (health_bar.value == 0):
		queue_free()
		
	move_and_slide()
