extends BTAction

@export var marker_path: NodePath
@export var target_position: Vector2
func _enter() -> void:
	var marker = scene_root.get_node_or_null(marker_path)
	print("sakhi")
	
	if marker == null: 
		return 
		
	agent.move_to(target_position)
	print("Target position: ", marker.global_position)

	
func _tick(delta: float) -> Status: 
	var navigation_agent = agent.get_node_or_null("NavigationAgent2D")
	print("Agent: ", agent)
	print("Navigation Agent: ", navigation_agent)
	if navigation_agent.is_navigation_finished():
			agent.stop_moving()
			return SUCCESS
			
	return RUNNING
