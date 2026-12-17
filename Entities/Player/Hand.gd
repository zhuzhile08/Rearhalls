extends Node3D
class_name PlayerHand


#region Scene members

@export var items : Array[GameObject] = [ ]

@export_group("Scene members")
@export var _rayCast : RayCast3D = null

#endregion


#region Signals

signal itemSelected(index : int)
signal itemPickedUp(index : int, item : GameObject)

#endregion


#region Member variables

var _currentItemIdx : int = 0

#endregion


#region Built-in functions

func _ready() -> void:
	assert(_rayCast != null, "PlayerHand()._ready(): Frontal ray cast not assigned!")

func _physics_process(delta: float) -> void:
	_processInputs()

#endregion


#region Public functions

func getSeenGameObject() -> GameObject:
	var hit = _rayCast.get_collider()
	if hit is GameObject:
		return hit as GameObject
	return null

#endregion


#region Private functions

func _processInputs() -> void:
	if Input.is_action_just_pressed("Use"):
		var item := items[_currentItemIdx]
		if item != null:
			item.use()

	if Input.is_action_just_pressed("Interact"):
		var object := getSeenGameObject()
		if object != null:
			if object.IS_ITEM:
				_pickUpItem(object)
			else:
				object.use()

	if Input.is_action_just_pressed("Drop"):
		_dropCurrentItem()

		itemPickedUp.emit(_currentItemIdx, null)

	var selectItem := Input.get_axis("Item1", "Item2")
	if selectItem != 0.0:
		_switchItem(int((selectItem + 1.0) / 2))


func _pickUpItem(object : GameObject) -> void:
	_dropCurrentItem()

	object.pickUp(self)
	items[_currentItemIdx] = object
	itemPickedUp.emit(_currentItemIdx, object)

func _switchItem(index : int) -> void:
	if index == _currentItemIdx:
		return

	var currentItem := items[_currentItemIdx]
	if currentItem != null:
		currentItem.lower()

	var nextItem := items[index]
	if nextItem != null:
		nextItem.raise()

	_currentItemIdx = index
	itemSelected.emit(_currentItemIdx)


func _dropCurrentItem() -> void:
	var item := items[_currentItemIdx]
	if item != null:
		item.drop()
		items[_currentItemIdx] = null

#endregion
