extends CharacterBody2D

@onready var GRAVITY = Master.GRAVITY
@onready var JUMP_VELOCITY = Master.JUMP_VELOCITY
@onready var DRAG_COEFFICIENT = Master.DRAG_COEFFICIENT

signal Death

func _physics_process(delta):
	# Add the gravity.
	velocity.y += GRAVITY * delta
	# Handle jump.
	if Input.is_action_pressed("ui_accept"):
		velocity.y += JUMP_VELOCITY * delta
	
	velocity.y -= DRAG_COEFFICIENT * (velocity.y ** 2) * delta * sign(velocity.y)
	
	if get_slide_collision_count() > 0:
		death()
	
	move_and_slide()

func death():
	Death.emit()
