extends Area3D

@export var init_speed: float = 25
@export var grav: float = 9.8

var velocity: Vector3 = Vector3.ZERO
var hit: bool = false
var target_points = 0
var despawn = false

func shoot(pos,target_pos):
	global_position = pos
	look_at(target_pos,Vector3.UP)
	rotation.z += PI/2
	velocity = -global_transform.basis.z * init_speed


func _physics_process(delta: float) -> void:
	if hit:
		return
	
	velocity.y -= grav*delta
	
	if (velocity.length_squared() > 0):
		look_at(global_position + velocity)
		rotation.z += PI/2
	
	global_position += velocity * delta

func _process(_delta: float) -> void:
	if global_position.y < -20:
		queue_free()
	if despawn:
		queue_free()

func _on_despawn_timer_timeout() -> void:
	despawn = true
	


func _on_body_entered(body: Node3D) -> void:
	if not hit:
		hit = true
		velocity = Vector3.ZERO
		$DespawnTimer.start()
	else:
		return
		
	if body.is_in_group("Targets"):
		if body.is_in_group("Rings0"):
			target_points = 20
		elif body.is_in_group("Rings1"):
			target_points = 10
		elif body.is_in_group("Rings2"):
			target_points = 5
		elif body.is_in_group("Rings3"):
			target_points = 2
		
