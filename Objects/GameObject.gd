extends Node3D
class_name GameObject


#region Exported variables

@export var NAME : StringName = &"GameObject"
@export var IS_ITEM : bool = false
@export var ITEM_POSITION : Vector3 = Vector3.ZERO
@export var ITEM_ROTATION : Vector3 = Vector3.ZERO

#endregion



func use() -> void:
	pass
