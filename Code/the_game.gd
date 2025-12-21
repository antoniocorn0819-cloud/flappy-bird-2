extends Node2D

@onready var UI = $"The UI"

@onready var physics = preload("res://Scenes/the_physics.tscn")

signal Rally


func _ready():
	Master.Death.connect(_on_character_death)
	
	await Rally
	Master.Rebirth.emit()
	UI.hide()
	
	await get_tree().create_timer(0.05).timeout
	UI.queue_free()
	
	var new_physics = physics.instantiate()
	add_child(new_physics)


func _input(event):
	if event.is_action_pressed("ui_accept"):
		Rally.emit()


func _on_character_death():
	if Master.time > Master.best_time:
		Master.best_time = round(Master.time * 100)/100
	
	if !Master.QUICKSTART:
		get_tree().paused = true
		await Rally
		get_tree().paused = false
	
	get_tree().reload_current_scene()
