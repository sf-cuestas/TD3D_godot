class_name Player

extends CharacterBody3D

@export var  speed: float
@export var rotation_speed: float = 5.0
@export var max_hp: int = 3
@export var attack_fx: PackedScene 

@onready var anim_tree: AnimationTree = $"Model/AnimationTree"
@onready var model: KenneyCharacter = $"Model"
@onready var joyStick: TouchJoystick = $'../HUD/Joystick'

var current_hp :int 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_hp = max_hp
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
	
func take_damage(damage: int, source_position: Vector3) -> void:
	current_hp -= damage
	GameManager.player_life_changed.emit(current_hp)
	if current_hp <= 0:
		get_tree().reload_current_scene.call_deferred()
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch and event.is_pressed():
		var camera: Camera3D = get_viewport().get_camera_3d()
		var ray_origin: Vector3 = camera.project_ray_origin(event.position)
		var ray_direction: Vector3 = camera.project_ray_normal(event.position)
		var ray_end: Vector3 = ray_origin + (ray_direction * 100)
		
		var ray_request: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(ray_origin, ray_end, 1 | 4)
		var hits: Dictionary = get_world_3d().direct_space_state.intersect_ray(ray_request)
		if !hits.is_empty():
			var hit_position: Vector3 = hits["position"]
			if hits["collider"] is Enemy:
				hit_position = hits["collider"].global_position
			var attack_fx_instance: Node3D = attack_fx.instantiate()
			attack_fx_instance.global_position = hit_position
			get_tree().current_scene.add_child(attack_fx_instance)
	pass
