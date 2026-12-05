extends Area2D

@onready var campfire_intensity: ProgressBar = $CampfireIntensity
var intensity = 25.0
var wood = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.wood_collected.connect(_on_wood_collected)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	intensity -= 0.3 * delta
	intensity = max(intensity, 0.0)
	campfire_intensity.value = snappedf(intensity, 0.3)



func _on_wood_collected() -> void:
		intensity += 10.0
		print("campfire knows")
		print(campfire_intensity.value)
		print(wood)
		
