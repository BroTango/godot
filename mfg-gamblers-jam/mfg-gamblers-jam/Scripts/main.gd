extends Control

@onready var b2: Button = $Button2


func _on_button_button_down() -> void:
	Game.night = 1
	get_tree().change_scene_to_file("res://Scenes/game.tscn")


func _on_button_2_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/game.tscn")

func _ready() -> void:
	if Game.night >= 2:
		b2.visible = true
		b2.disabled = false
	else:
		b2.visible = false
		b2.disabled = true
