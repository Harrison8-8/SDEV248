extends RigidBody3D

var move_speed = 0.7
var rotation_speed = 1.0

var charge = 0.0
var charging_up = true

const MAX_CHARGE = .1
const MAX_FORCE = 1

func _physics_process(delta):

	var direction = Vector3.ZERO

	if Input.is_action_pressed("move_forward"):
		direction.z -= 1

	if Input.is_action_pressed("move_back"):
		direction.z += 1

	if Input.is_action_pressed("move_left"):
		direction.x -= 1

	if Input.is_action_pressed("move_right"):
		direction.x += 1

	global_position += direction.normalized() * move_speed * delta

	global_position.y = 0.12

	if Input.is_action_pressed("cue_left"):
		rotation.y += rotation_speed * delta

	if Input.is_action_pressed("cue_right"):
		rotation.y -= rotation_speed * delta

	if Input.is_action_pressed("shoot"):
		if charging_up:
			charge += delta
	if Input.is_action_just_released("shoot"):
		var power = charge / MAX_CHARGE
		var force = power * MAX_FORCE

		apply_central_impulse(transform.basis.z * force)

		charge = 0
		charging_up = true

		if charge >= MAX_CHARGE:
				charge = MAX_CHARGE
				charging_up = false
		else:
			charge -= delta

			if charge <= 0:
				charge = 0
				charging_up = true
