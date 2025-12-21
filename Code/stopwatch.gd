extends Label

# Called when the node enters the scene tree for the first time.
func _ready():
	Master.time = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	Master.time += delta
	text = str(round(Master.time * 100)/100)
