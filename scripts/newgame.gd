extends LinkButton
@export var scene_to_load: String

func _on_pressed() -> void:
	get_tree().change_scene_to_file(str("res://scenes/" + scene_to_load + ".tscn"))


func _on_stageselect_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/StageSelect.tscn")
