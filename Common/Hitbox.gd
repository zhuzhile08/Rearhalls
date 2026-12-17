extends Area3D
class_name Hitbox


@export var DAMAGE : float = 10.0


func _onBodyEntered(body : Node3D) -> void:
	print("shit")
	if body is Player:
		(body as Player).takeDamage(DAMAGE)
