extends Area2D

var clevel = 0
var rotspeed = 0.628319
var mouseon = false

func _process(delta: float) -> void:
	if mouseon == true and clevel < 11:
		var prerot = rotation
		rotation = fposmod(rotation + rotspeed * delta, TAU)
		if rotation < prerot:
			clevel += 1
			%CLabel._update_text(clevel)
			if clevel == 11:
				%CLabel._update_text(clevel)
		
func _on_mouse_shape_entered(_shape_idx: int) -> void:
	mouseon = true

func _on_mouse_shape_exited(_shape_idx: int) -> void:
	mouseon = false
