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
@export var ITEM_POSITION : Vector3 = Vector3.ZERO
@export var ITEM_ROTATION : Vector3 = Vector3.ZERO
@export var ITEM_GROUND_SCALE : Vector3 = Vector3(2.0, 2.0, 2.0)
@export var ITEM_TWEEN_TIME : float = 0.2

#endregion


#region Public functions

func _ready() -> void:
	var parent := get_parent()
	if parent != null and parent is PlayerHand:
		position = ITEM_POSITION
		rotation = ITEM_ROTATION
		scale = Vector3(1.0, 1.0, 1.0)

	scale = ITEM_GROUND_SCALE

#endregion


#region Public functions 

func pickUp(parent : Node3D) -> void:
	Globals.world.unregisterItem(self, parent)

	_getDefaultTween().tween_property(self, "position", ITEM_POSITION, ITEM_TWEEN_TIME)
	_getDefaultTween().tween_property(self, "rotation", ITEM_ROTATION, ITEM_TWEEN_TIME)
	_getDefaultTween().tween_property(self, "scale", Vector3(1.0, 1.0, 1.0), ITEM_TWEEN_TIME)

	freeze = true

func drop() -> void:
	position = Vector3.ZERO
	position.y = -0.5 # Get it out of the camera
	scale = ITEM_GROUND_SCALE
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
