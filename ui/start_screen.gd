extends Control

const GAME_SCENE := "res://levels/TidePool.tscn"


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		get_viewport().set_input_as_handled()
		get_tree().change_scene_to_file(GAME_SCENE)
