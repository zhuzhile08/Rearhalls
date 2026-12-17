extends VBoxContainer


#region Constants

const HotbarSlotScene := preload("res://Interfaces/HUD/HotbarSlot.tscn")

#endregion


#region Scene members

@export var _hand : PlayerHand = null

#endregion


#region Member variables

var _slots : Array[HotbarSlot] = [ ]

#endregion


#region Built-in functions

func _ready() -> void:
	assert(_hand != null, "Hotbar._ready(): Player hand not assigned!")

	for i : int in _hand.items.size():
		var slot := HotbarSlotScene.instantiate()
		slot.index = i

		_slots.push_back(slot)
		add_child(slot)

	_hand.itemSelected.connect(_selectSlot)
	_hand.itemPickedUp.connect(_slotItem)
	_slots[0].grab_focus()

#endregion


#region Private functions

func _selectSlot(idx : int) -> void:
	_slots[idx].grab_focus()

func _slotItem(idx : int, item : GameObject) -> void:
	_slots[idx].item = item

#endregion
