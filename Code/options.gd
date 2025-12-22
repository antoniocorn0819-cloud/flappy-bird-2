extends TextEdit

@export var type = ""
@export var max = false

# Called when the node enters the scene tree for the first time.
func _ready():
	Master.Rebirth.connect(set_master)
	text = str(get_master())

# Called every frame. 'delta' is the elapsed time since the previous frame.

func get_master():
	if type.to_lower() == "speed":
		if max:
			return Master.MAXSPEED
		else:
			return Master.MINSPEED
	elif type.to_lower() == "acceleration":
		if max:
			return Master.MAXACCELERATION
		else:
			return Master.MINACCELERATION
	elif type.to_lower() == "time":
		return Master.SPAWN_TIME
	elif type.to_lower() == "jump":
		return Master.JUMP_VELOCITY
	elif type.to_lower() == "gravity":
		return Master.GRAVITY
	elif type.to_lower() == "drag":
		return Master.DRAG_COEFFICIENT

func set_master():
	if type.to_lower() == "speed":
		if max:
			Master.MAXSPEED = float(text)
		else:
			Master.MINSPEED = float(text)
	elif type.to_lower() == "acceleration":
		if max:
			Master.MAXACCELERATION = float(text)
		else:
			Master.MINACCELERATION = float(text)
	elif type.to_lower() == "time":
		Master.SPAWN_TIME = float(text)
	elif type.to_lower() == "jump":
		Master.JUMP_VELOCITY = float(text)
	elif type.to_lower() == "gravity":
		Master.GRAVITY = float(text)
	elif type.to_lower() == "drag":
		Master.DRAG_COEFFICIENT = float(text)
