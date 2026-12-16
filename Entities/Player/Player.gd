extends CharacterBody3D
class_name Player


#region Enums

enum State {
	none,
	walking,
	sprinting,
	sneaking,
	locked,
}

#endregion


#region Exported variables

@export_group("Movement config")
@export var WALK_SPEED : float = 4.0
@export var SPRINT_SPEED : float = 6.0
@export var SNEAK_SPEED : float = 2
@export var ACCELERATION : float = 2.0
@export var GRAVITY : float = 20.0

@export_group("Character config")
@export var STANDING_HEIGHT : float = 2.0
@export var SNEAKING_HEIGHT_DIFF : float = 1.0

@export_group("Camera config")
@export var CAMERA_SENS : float = 0.01
@export var INVERT_CAMERA : float = 1.0
@export var CAMERA_MAX_TILT : float = 0.9
@export var CAMERA_MIN_TILT : float = -1.5
@export var CAMERA_FOV : float = 70
@export var SPRINTING_FOV : float = 75

@export_group("Sprint config")
@export var SPRINT_ENERGY : float = 20
@export var SPRINT_RECOVERY : float = 15
@export var SPRINT_RECOVERY_SPEED_PENALTY : float = 0.6

@export_group("Health config")
@export var HEALTH_RECOVERY : float = 6.0

@export_group("Resources")
@export var _health : ValueResource
@export var _stamina : ValueResource

#endregion


#region Scene Members

@export_group("Scene members")
@export var _head : PlayerHead = null
@export var _hand : Node3D = null
@export var _collisionShape : CollisionShape3D = null
@export var _staminaBar : TextureProgressBar = null

#endregion


#region Member variables

var _halfSneakHeight : float = 0.0

var _state : State = State.none

var _recoveringStamina : bool = false

#endregion


#region Built-in functions

func _ready() -> void:
	assert(_head != null, "Player._ready(): Head pivot was not assigned!")
	assert(_hand != null, "Player._ready(): Hand was not assigned!")
	assert(_collisionShape != null, "Player._ready(): Collision shape was not assigned!")
	assert(_staminaBar != null, "Player._ready(): Stamina bar was not assigned!")
	
	_halfSneakHeight = SNEAKING_HEIGHT_DIFF / 2
	
	_stand()
	_health.reset()
	_stamina.reset()


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("Left", "Right", "Forwards", "Backwards")
	
	_processStates(delta, _inputToState(direction))
	_processMovement(delta, direction)
	_processVisuals()
	
	# TODO
	if Input.is_action_pressed("ui_accept"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif Input.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	if not is_on_floor():
		velocity.y -= GRAVITY * delta

	move_and_slide()


func _input(event : InputEvent) -> void:
	if event is InputEventMouseMotion && Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var e := event as InputEventMouseMotion

		rotation.y -= e.relative.x * CAMERA_SENS
		_head.rotation.x = clamp(_head.rotation.x - e.relative.y * CAMERA_SENS * INVERT_CAMERA, CAMERA_MIN_TILT, CAMERA_MAX_TILT)

#endregion


#region Private functions

func _inputToState(direction : Vector2) -> State:
	if Input.is_action_pressed("Sneak"):
		return State.sneaking
	elif direction.is_zero_approx():
		return State.none
	elif Input.is_action_pressed("Sprint") && !is_zero_approx(_stamina.value) && !_recoveringStamina:
		return State.sprinting
	else:
		return State.walking


func _processStates(delta : float, state : State) -> void:
	if state == State.sprinting:
		if not velocity.is_zero_approx():
			_stamina.value -= SPRINT_ENERGY * delta
			if _stamina.value <= 0.0:
				_recoveringStamina = true
	else:
		_stamina.value += SPRINT_RECOVERY * delta
		if _stamina.value == _stamina.maxValue:
			_recoveringStamina = false

	if _state != State.sneaking && state == State.sneaking:
		_sneak()
	elif _state == State.sneaking && state != State.sneaking:
		_stand()

	_state = state

func _processMovement(delta : float, direction : Vector2) -> void:
	if not direction.is_zero_approx():
		# https://github.com/Divine-Comedy-Studios/Project-Polearm/blob/main/Entities/Player/Input/PlayerInputManager.gd
		var forward := Vector2(transform.basis.z.x, transform.basis.z.z).normalized()
		direction = (direction * forward.y + Vector2(direction.y, -direction.x) * forward.x).normalized()

		match _state:
			State.walking:
				direction *= WALK_SPEED
			State.sprinting:
				direction *= SPRINT_SPEED
			State.sneaking:
				direction *= SNEAK_SPEED
			_:
				direction *= 0

		if _recoveringStamina:
			direction *= SPRINT_RECOVERY_SPEED_PENALTY

	velocity.x = move_toward(velocity.x, direction.x, ACCELERATION * delta)
	velocity.z = move_toward(velocity.z, direction.y, ACCELERATION * delta)

func _processVisuals() -> void: # TODO: use velocity instead of state
	if not velocity.is_zero_approx():
		match _state:
				State.walking:
					_head.bob(10, 0.07)
				State.sprinting:
					_head.bob(16, 0.12)
				State.sneaking:
					_head.bob(7, 0.04)
	else:
		_head.bob(3, 0.02)


func _sneak() -> void:
	_head.setHeadHeight(-SNEAKING_HEIGHT_DIFF)
	_collisionShape.position.y = -_halfSneakHeight
	(_collisionShape.shape as CapsuleShape3D).height = STANDING_HEIGHT - SNEAKING_HEIGHT_DIFF

func _stand() -> void:
	_head.setHeadHeight()
	_collisionShape.position.y = 0
	(_collisionShape.shape as CapsuleShape3D).height = STANDING_HEIGHT

#endregion
