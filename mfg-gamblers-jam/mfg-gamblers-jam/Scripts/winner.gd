extends Control


func _ready() -> void:
	$win.play()

func _on_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
