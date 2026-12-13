extends TextureProgressBar

#region Exported variables

@export var _resource : ValueResource = null

#endregion


#region Built-in functions

func _ready() -> void:
	assert(_resource != null, "StaminaBar: Value resource was not set!")

func _physics_process(delta: float) -> void:
	value = _resource.value / _resource.maxValue
	visible = _resource.value != _resource.maxValue

#endregion
