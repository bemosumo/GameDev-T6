extends ColorRect

func _on_lv_1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Level 1.tscn")

func _on_lv_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Level 2.tscn")

func _on_baack_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
