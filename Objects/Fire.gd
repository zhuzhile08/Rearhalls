extends MeshInstance3D


@export var _attachment : BoneAttachment3D = null


func _ready():
	assert(_attachment != null, "Fire._ready(): Bone attachment was null!")

func _physics_process(_delta):
	global_position = _attachment.global_position
	scale = _attachment.scale

	global_rotation.x = 0.0
	global_rotation.z = 0.0
	global_rotation.y = _attachment.global_rotation.y + PI/2
