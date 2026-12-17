extends ColorRect


@export var _health : ValueResource = null


func _ready() -> void:
	assert(_health != null, "BloodOverlay._ready(): Health resource not assigned!")


func _physics_process(_delta: float) -> void:
	material.set_shader_parameter("size", 1.0 - _health.value / _health.maxValue)
