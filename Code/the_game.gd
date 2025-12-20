extends Node2D

func _on_character_death():
	get_tree().paused = true
	
	await get_tree().create_timer(0.5).timeout
	
	print(get_tree())
	
	while true:
		await get_tree().create_timer(0.05).timeout
		if Input.is_action_pressed("ui_accept"):
			break
	
	get_tree().paused = false
	get_tree().reload_current_scene()
	
