extends CharacterBody3D

@export_range(10, 20) var speed: float = 14.0

# Get the gravity from the project settings to be used for UI/gameplay behavior.
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _physics_process(delta: float) -> void:
	# 1. Add gravity so the character stays grounded
	if not is_on_floor():
		velocity.y -= gravity * delta

	# 2. Get input vector. Double-check these match your Input Map EXACTLY!
	var input_dir := Input.get_vector("Left", "Right", "Forward", "Reverse")
	
	# 3. Calculate direction relative to the character's rotation
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	# 4. Apply movement
	if direction != Vector3.ZERO:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		# move_toward needs a deceleration step value. 
		# Using 'speed * delta * 10' gives a smooth stop instead of an instant hard stop.
		velocity.x = move_toward(velocity.x, 0, speed * delta * 10)
		velocity.z = move_toward(velocity.z, 0, speed * delta * 10)

	# 5. Move the character using the velocity vector
	move_and_slide()
