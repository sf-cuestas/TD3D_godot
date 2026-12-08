class_name Enemy
extends CharacterBody3D

@export var  follow_speed: float = 4
@export var rotation_speed: float = 5.0
@onready var anim_tree: AnimationTree = $"Model/AnimationTree"
@export var player: Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var target_position: Vector3 = player.global_position
	var new_position: Vector3 = lerp(global_position, target_position, follow_speed * delta )
	global_position = new_position
	pass
