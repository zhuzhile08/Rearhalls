extends Label


@export var _hand : PlayerHand = null


func _ready() -> void:
	assert(_hand != null, "Description._ready(): Hand not assigned!")


func _physics_process(_delta: float) -> void:
	var obj := _hand.getSeenGameObject()
	if obj != null:
		text = obj.description
	else:
		text = ""
