// https://github.com/Divine-Comedy-Studios/Project-Polearm/blob/demo-v1.0.0/Components/NumericResource/ValueResource.gd

extends Resource
class_name ValueResource


#region Signals

signal valueChanged(newVal : float)
signal maxValueChanged(newMax : float)

#endregion


#region Exported variables

@export var recoveryEnabled : bool = false
@export var recoverySpeed : float = 0.0

#endregion


#region Member variables

@export var locked = false

@export var maxValue : float = 100.0:
	set(newMax):
		maxValue = newMax
		maxValueChanged.emit(newMax)

@export var value : float = 0.0:
	get:
		return value
	set(newVal):
		if not locked:
			value = clampf(newVal, 0.0, maxValue)
			valueChanged.emit(newVal)


@export var recoveryTimer : float = 0.0

#endregion


#region Built-in functions

func tick(delta : float) -> void:
	if recoveryEnabled && value != maxValue:
		if recoveryTimer >= 0.0:
			recoveryTimer -= delta
		else:
			value += recoverySpeed * delta

#endregoin


#region Public functions

func reset(fullHeal : bool = true) -> void:
	locked = false

	if fullHeal:
		value = maxValue
	else:
		reset_state()

#endregion
