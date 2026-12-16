extends RigidBody3D
class_name GameObject


#region Constants

const ITEM_DROP_DISTANCE : float = 0.5

#endregion


#region Exported variables

@export_group("Game object properties")
@export var description : StringName = &"GameObject"

@export_group("Item properties")
@export var IS_ITEM : bool = false
@export var ITEM_ICON : Texture2D = null

@export_group("Item behavior")
@export var ITEM_POSITION : Vector3 = Vector3.ZERO
@export var ITEM_ROTATION : Vector3 = Vector3.ZERO
@export var ITEM_TWEEN_TIME : float = 0.2

#endregion


#region Public functions 

func pickUp(parent : Node3D) -> void:
	Globals.world.unregisterItem(self, parent)

	var tween := _getDefaultTween()
	tween.tween_property(self, "position", ITEM_POSITION, ITEM_TWEEN_TIME)
	tween.tween_property(self, "rotation", ITEM_ROTATION, ITEM_TWEEN_TIME)

	gravity_scale = 0.0
	freeze = true

func drop() -> void:
	position = Vector3.ZERO
	position.y = -0.5 # Get it out of the camera
	gravity_scale = 1.0
	freeze = false

	Globals.world.registerItem(self)


func raise() -> void:
	_getDefaultTween().tween_property(self, "position", ITEM_POSITION, ITEM_TWEEN_TIME)

func lower() -> void:
	var target := ITEM_POSITION
	target.y -= ITEM_DROP_DISTANCE
	_getDefaultTween().tween_property(self, "position", target, ITEM_TWEEN_TIME)


func use() -> void:
	pass

#endregion


#region Private functions

func _getDefaultTween() -> Tween:
	return create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)

#endregion
