extends ColorRect

func _on_link_button_pressed() -> void:
	Global.lives = 3 
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
