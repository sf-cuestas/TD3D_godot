class_name GameCamera
extends Camera3D

@export var player: Player
@export var follow_speed: float = 4.0
var camera_initial_direction: Vector3;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	camera_initial_direction = global_position - player.global_position
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var target_position: Vector3 = player.global_position + camera_initial_direction
	var new_position: Vector3 = lerp(global_position, target_position, follow_speed * delta )
	global_position = new_position
	
	pass
