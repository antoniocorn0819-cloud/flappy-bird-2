extends StaticBody2D

var speed = 0

@export var INITIALSPEED = 0
@export var	ACCELERATION = 0

var DEATHCONST = 5000 

# Called when the node enters the scene tree for the first time.
func _ready():
	speed = INITIALSPEED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	position.x += speed * delta
	speed += ACCELERATION
	check_death()



func check_death():
	if abs(position.x) >= DEATHCONST:
		queue_free()
	
