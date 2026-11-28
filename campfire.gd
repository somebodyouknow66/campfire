extends Area2D
@onready var campfire_intensity: ProgressBar = $CampfireIntensity
var intensity = 100.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	intensity -= 0.3 * delta
	intensity = max(intensity, 0.0)
	campfire_intensity.value = snappedf(intensity, 0.3)
