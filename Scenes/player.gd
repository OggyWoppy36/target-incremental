extends CharacterBody3D

const SPEED := 5.0
const MOUSE_SENSITIVITY := 0.0025

signal shoot_arrow(pos,dir)
@onready var head: Node3D = $Head
@onready var shoot_ray: RayCast3D = $Head/Camera3D/ShootRay
@onready var arrow_spawn: Node3D = $Head/Camera3D/Bow/ArrowSpawn

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		return

	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event.is_action_pressed("interact"):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			get_viewport().set_input_as_handled()
		return

	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		head.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))

	if event.is_action_pressed("shoot"):
		var pos = arrow_spawn.global_position
		#var dir = shoot_ray.global_rotation
		var target_pos: Vector3 = shoot_ray.to_global(shoot_ray.target_position)
		if shoot_ray.is_colliding():
			target_pos = shoot_ray.get_collision_point()
		shoot_arrow.emit(pos,target_pos)




func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()

	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0.0, SPEED)
		velocity.z = move_toward(velocity.z, 0.0, SPEED)

	move_and_slide()
