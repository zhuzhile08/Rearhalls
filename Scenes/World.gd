extends Node3D
class_name World


#region Member variables

var _gameObjects : Array[GameObject] = [ ]

#endregion


#region Built-in functions

func _ready() -> void:
	if Globals.world != null:
		push_error("World._ready(): World should only be initialized once!")
		return

	Globals.world = self

	for child : Node in get_children():
		if child is GameObject:
			_gameObjects.append(child as GameObject)

#endregion


#region Public functions

func registerItem(item : GameObject) -> void:
	item.reparent(self)
	_gameObjects.append(item)

func unregisterItem(item : GameObject, newParent : Node3D) -> void:
	var idx := _gameObjects.find(item)
	if idx != -1:
		item.reparent(newParent)
		_gameObjects.remove_at(idx)

#endregion
