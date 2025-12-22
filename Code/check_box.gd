extends CheckBox


# Called when the node enters the scene tree for the first time.
func _ready():
	button_pressed = Master.QUICKSTART
	Master.Rebirth.connect(set_master)

func set_master():
	Master.QUICKSTART = button_pressed
