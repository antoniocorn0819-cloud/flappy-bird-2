extends Node2D

@onready var MAXSPEED = Master.MAXSPEED
@onready var MINSPEED = Master.MINSPEED

@onready var MAXACCELERATION = Master.MAXACCELERATION
@onready var MINACCELERATION = Master.MINACCELERATION

@onready var SPAWN_TIME = Master.SPAWN_TIME

@onready var object: PackedScene = preload("res://Scenes/Pipe.tscn")
# Called when the node enters the scene tree for the first time.
func _ready():
	get_child(0).wait_time = SPAWN_TIME
	
func _on_timer_timeout():
	var new_object = object.instantiate()
	new_object.INITIALSPEED = randi_range(MINSPEED, MAXSPEED)
	new_object.ACCELERATION = randi_range(MINACCELERATION, MAXACCELERATION)
	new_object.position.y = randi_range(-510, 510)
	add_child(new_object)
