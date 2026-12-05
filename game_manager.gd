extends Node

var wood = 0
var health_bar: ProgressBar 
var health = 100.0
var bottle = preload("res://health_bottle.tscn").instantiate()
signal wood_collected
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func add_wood() -> void:
	wood += 1
	wood_collected.emit()
	print("wood has been collected")
	

	
