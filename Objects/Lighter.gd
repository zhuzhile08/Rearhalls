extends GameObject


#region Scene members and variabels

@export var _animationPlayer : AnimationPlayer = null

var _opened : bool = false

#endregion


#region Built-in functions

func _ready() -> void:
	super._ready()

	assert(_animationPlayer != null, "Lighter._ready(): AnimationPlayer not assigned!")

	_animationPlayer.play("Close")

#endregion


#region Override functions

func use() -> void:
	if _opened:
		_close()
	else:
		_open()

func lower() -> void:
	super.lower()

	if _opened:
		_close()

#endregion


#region Private functions

func _open() -> void:
	_animationPlayer.play("Open")
	_opened = true

func _close() -> void:
	_animationPlayer.play("Close")
	_opened = false

#endregion
