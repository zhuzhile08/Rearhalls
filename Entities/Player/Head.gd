extends Node3D
class_name PlayerHead


#region Exported variables

@export_group("Head config")
@export var HEAD_HEIGHT : float = 1.6
@export var FOLLOW_SPEED : float = 0.3

@export_group("Hand config")
@export var HAND_BOB_FACTOR : float = 0.5
@export var HAND_BOB_STRENGH_FACTOR : float = 0.6
@export var HAND_FOLLOW_SPEED : float = 0.01

#endregion


#region Scene members

@export_group("Scene members")
@export var _hand : Node3D = null

#endregion


#region Member variables

# Head bobbing

var _bobSpeed : float = 0.0
var _bobStrength : float = 0.0

var _handBobSpeed : float = 0.0
var _handBobStrength : float = 0.0

var _bobTimer : float = 0.0


# Head positioning

var _targetHeadHeight : float = 0.0

#endregion


#region Built-in functions

func _ready() -> void:
	assert(_hand != null, "PlayerHead._ready(): Hand not assigned!")

	_targetHeadHeight = HEAD_HEIGHT


func _physics_process(delta: float) -> void:
	position.y = move_toward(position.y, _targetHeadHeight + sin(_bobTimer * _bobSpeed) * _bobStrength, FOLLOW_SPEED)

	var handBobFactor := _bobTimer * _handBobSpeed
	var handBobSin := sin(handBobFactor)
	_hand.position.y = move_toward(_hand.position.y, -handBobSin * handBobSin * _handBobStrength, HAND_FOLLOW_SPEED)
	_hand.position.x = move_toward(_hand.position.x, cos(handBobFactor) * _handBobStrength, HAND_FOLLOW_SPEED)
	
	_bobTimer += delta

#endregion


#region Public functions

func bob(speed : float, strength : float) -> void:
	_bobSpeed = speed
	_bobStrength = strength
	_handBobSpeed = _bobSpeed * HAND_BOB_FACTOR
	_handBobStrength = _bobStrength * HAND_BOB_STRENGH_FACTOR

func setHeadHeight(offset : float = 0.0) -> void:
	_targetHeadHeight = HEAD_HEIGHT + offset

#endregion
