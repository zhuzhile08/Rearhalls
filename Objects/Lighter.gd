extends GameObject


#region Scene members and variabels

@export var _animationPlayer : AnimationPlayer = null

var _open : bool = false

#endregion


#region Built-in functions

func _ready() -> void:
	assert(_animationPlayer != null, "Lighter._ready(): AnimationPlayer not assigned!")

	_animationPlayer.play("Close")

#endregion


#region Override functions

func use() -> void:
	if _open:
		_animationPlayer.play("Close")
		_open = false
	else:
		_animationPlayer.play("Open")
		_open = true

#endregion
