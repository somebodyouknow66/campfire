extends CharacterBody2D
@onready var health_bar: ProgressBar = $"../UI/Panel/HealthBar"


var speed = 400  # speed in pixels/sec

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	# checking if health is finished.
	if (health_bar.value == 0):
		queue_free()
		
	move_and_slide()
