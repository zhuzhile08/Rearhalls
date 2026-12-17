extends Button
class_name HotbarSlot


@export_group("DEBUG")
@export var item : GameObject = null:
	set(value):
		item = value
		
		if value != null:
			icon = value.ITEM_ICON
		else:
			icon = null

@export var index : int:
	set(value):
		$Label.text = str(value + 1)
