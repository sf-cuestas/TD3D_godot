class_name Player

extends CharacterBody3D

@export var  speed: float
@export var rotation_speed: float = 5.0
@onready var anim_tree: AnimationTree = $"Model/AnimationTree"

@onready var model: KenneyCharacter = $"Model"
@onready var joyStick: TouchJoystick = $'../HUD/Joystick'

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var movement_input: Vector2 = read_direction()
	handle_direction(movement_input, delta)
	velocity = Vector3(movement_input.x, 0, movement_input.y)*speed
	handle_anim()
	move_and_slide()
	pass
	
func read_direction() -> Vector2:
	var movement: Vector2 = Input.get_vector("move_left","move_right","move_forward","move_back")
	if joyStick and joyStick.direction != Vector2.ZERO:
		movement = joyStick.direction
	return movement
	pass

func handle_direction(direction: Vector2, delta: float) -> void:
	var final_rotation_rad: float = atan2(direction.x, direction.y)
	var new_rotation: float = rad_to_deg(lerp_angle(model.rotation.y, final_rotation_rad,rotation_speed*delta))
	model.rotation_degrees.y = new_rotation
	pass
	
func handle_anim() -> void:
	var isRunning: bool = velocity != Vector3.ZERO
	anim_tree.set("parameters/conditions/idle", not isRunning)
	anim_tree.set("parameters/conditions/running", isRunning)
	pass
	
func handle_jump()->void:
	pass
