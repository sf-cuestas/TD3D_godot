class_name Enemy
extends CharacterBody3D

@export var  follow_speed: float = 2
@export var rotation_speed: float = 5.0
@export var damage: int = 1
@export var begin_scale: Vector3 = Vector3.ZERO
@export var final_scale: Vector3 = Vector3.ONE
@export var spawn_time: float = 1.0
@export var can_follow: bool = false
@export var spawn_fx: PackedScene
@export var max_hp: int = 3
@export var orbe_fx: PackedScene 


@onready var anim_tree: AnimationTree = $"Model/AnimationTree"
@onready var model: KenneyCharacter = $"Model"
var player: Player
var current_hp :int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var fx: Node3D = spawn_fx.instantiate()
	fx.global_position = global_position
	get_tree().current_scene.add_child(fx)
	player = get_tree().get_first_node_in_group("player")
	var scale_tween: Tween = create_tween()
	model.scale = begin_scale
	scale_tween.tween_property(model, "scale", final_scale, spawn_time).set_trans(Tween.TRANS_BACK)
	scale_tween.tween_callback(on_end_spawn)
	current_hp = max_hp
	pass # Replace with function body.

func on_end_spawn() -> void:
	can_follow = true
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if can_follow:
		var direction: Vector3 = player.global_position - global_position
		direction.y = 0
		direction = direction.normalized()
		velocity = direction * follow_speed
		handle_rotation(Vector2(direction.x, direction.z), delta)
		handle_anim()
		move_and_slide()
	pass

func handle_rotation(direction: Vector2, delta: float) -> void:
	var final_rotation_rad: float = atan2(direction.x, direction.y)
	var new_rotation: float = rad_to_deg(lerp_angle(model.rotation.y, final_rotation_rad,rotation_speed*delta))
	model.rotation_degrees.y = new_rotation
	pass
	
func handle_anim() -> void:
	var isRunning: bool = velocity != Vector3.ZERO
	anim_tree.set("parameters/conditions/idle", not isRunning)
	anim_tree.set("parameters/conditions/running", isRunning)
	pass

func _on_hitbox_body_entered(body: Node3D) -> void:
	if body is Player:
		body.take_damage(damage, body.global_position)
		queue_free()
		pass
	pass # Replace with function body.

func take_damage(damage: int, source_position: Vector3) -> void:
	current_hp -= damage
	if current_hp <= 0:
		queue_free()
		var orbe_fx_instance: Node3D = orbe_fx.instantiate()
		orbe_fx_instance.global_position = source_position
		get_tree().current_scene.add_child(orbe_fx_instance)
	pass
