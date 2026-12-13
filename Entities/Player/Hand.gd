extends Node3D
class_name PlayerHand


#region Scene members

@export var items : Array[GameObject] = [ ]

@export_group("Scene members")
@export var _rayCast : RayCast3D = null

#endregion


#region Member variables

var _currentItemIdx : int = 0

#endregion


#region Built-in functions

func _ready() -> void:
	assert(_rayCast != null, "PlayerHand()._ready(): Frontal ray cast not assigned!")

	items[_currentItemIdx] = $Lighter


func _physics_process(delta: float) -> void:
	_processInputs()

#endregion


#region Private functions

func _processInputs() -> void:
	if Input.is_action_just_pressed("Use"):
		var item := items[_currentItemIdx]
		if item != null:
			item.use()

	if Input.is_action_pressed("PickUp"):
		var hit = _rayCast.get_collider()
		if hit is GameObject:
			var object := hit as GameObject
			if object.IS_ITEM:
				_pickUpItem(object)
			else:
				object.use()

	var selectItem := Input.get_axis("Item1", "Item2")
	if selectItem != 0.0:
		_switchItem(int((selectItem + 1.0) / 2))


func _pickUpItem(object : GameObject) -> void:
	var item := items[_currentItemIdx]
	if item != null:
		pass # Drop item

	item = object

func _switchItem(index : int) -> void:
	if index == _currentItemIdx:
		return

	# something something

	_currentItemIdx = index

#endregion
