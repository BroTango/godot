extends Camera2D

var alive = true
var level = 1
var room: int = 0:
	set(value):
		room = wrapi(value, 0, 4)
		_update_room()

func _ready() -> void:
	_update_room()

func _process(_delta: float) -> void:
	if alive:
		if Input.is_action_just_pressed("left"):
			room -= 1
		if Input.is_action_just_pressed("right"):
			room = room + 1
		if Input.is_action_just_pressed("back"):
			room = room + 2
	
func _update_room():
	if room == 0:
		position = Vector2(0, 0)
	elif room == 1:
		position = Vector2(0, 100)
	elif room == 2:
		position = Vector2(165, 0)
	else:
		position = Vector2(165, 100)
