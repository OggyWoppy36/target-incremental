extends Node3D

var arrow_scene: PackedScene = preload("res://Scenes/arrow.tscn")

func _ready() -> void:
	reset_player()

func _process(_delta: float) -> void:
	if ($Player.position.y < -20):
		reset_player()

func reset_player() -> void:
	$Player.position = $PlayerSpawn.position
	$Player.rotation = Vector3.ZERO
	$Player/Head/Camera3D.rotation = Vector3.ZERO


func _on_player_shoot_arrow(pos: Variant, dir: Variant) -> void:
	print("arrow")
	var arrow = arrow_scene.instantiate()
	arrow.position = pos
	arrow.rotation = dir
	#arrow.rotation.y += PI
	$Projectiles.add_child(arrow)
