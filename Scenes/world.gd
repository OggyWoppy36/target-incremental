extends Node3D

func _ready() -> void:
	reset_player()

func _process(_delta: float) -> void:
	if ($Player.position.y < -20):
		reset_player()

func reset_player() -> void:
	$Player.position = $PlayerSpawn.position
	$Player.rotation = Vector3.ZERO
	$Player/Head/Camera3D.rotation = Vector3.ZERO
