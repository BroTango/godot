extends Label

func _update_text(newtext):
	if newtext == 11:
		text = str(newtext)
		add_theme_color_override("font_color", Color.GREEN)
	else:
		text = str(newtext)
		add_theme_color_override("font_color", Color.RED)
