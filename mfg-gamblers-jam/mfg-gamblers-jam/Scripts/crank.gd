extends Area2D

var clevel = 0
var rotspeed = 1.256638
var mouseon = false

@onready var light: AnimatedSprite2D = $"../../light"

func _process(delta: float) -> void:
	if mouseon == true and clevel < 11:
		var prerot = rotation
		rotation = fposmod(rotation + rotspeed * delta, TAU)
		if rotation < prerot:
			clevel += 1
			%CLabel._update_text(clevel)
			if clevel == 11:
				%CLabel._update_text(clevel)
				light.play("Open")
				
				if Game.night != 3:
					Game.night += 1
					get_tree().change_scene_to_file("res://Scenes/main.tscn")
				else:
					get_tree().change_scene_to_file("res://Scenes/winner.tscn")
		
func _on_mouse_shape_entered(_shape_idx: int) -> void:
	mouseon = true

func _on_mouse_shape_exited(_shape_idx: int) -> void:
	mouseon = false
