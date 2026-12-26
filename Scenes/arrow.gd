extends Area3D

@export var init_speed: float = 40
@export var grav: float = 9.8

var velocity: Vector3 = Vector3.ZERO
var hit: bool = false
var target_points = 0

func _ready() -> void:
	velocity = -global_transform.basis.z * init_speed

func _physics_process(delta: float) -> void:
	if hit:
		return
	
	velocity.y -= grav*delta
	
	if (velocity.length_squared() > 0):
		look_at(global_position + velocity)
	
	global_position += velocity * delta

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		return
	if not hit:
		hit = true
		
	if body.is_in_group("Targets"):
		if body.is_in_group("Rings0"):
			target_points = 20
		elif body.is_in_group("Rings1"):
			target_points = 10
		elif body.is_in_group("Rings2"):
			target_points = 5
		elif body.is_in_group("Rings3"):
			target_points = 2
		
