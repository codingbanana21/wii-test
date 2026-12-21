extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if WiiMote.is_button_just_pressed(0, WiiMote.BUTTON_UP) and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	var direction: int = 0
	if WiiMote.is_button_pressed(0, WiiMote.BUTTON_LEFT):
		direction = -1
	
	if WiiMote.is_button_pressed(0, WiiMote.BUTTON_RIGHT):
		direction = 1
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()
