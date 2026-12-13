extends Area2D

var manlev = 1
var cansave = true
var mouse = false
var manroom = null

@onready var player: Camera2D = %Player
@onready var death: Timer = $death
@onready var scream: AudioStreamPlayer2D = $"../Player/scream"
@onready var woosh: AudioStreamPlayer2D = $woosh
@onready var start: Timer = $start
@onready var pause: Timer = $pause


func _ready() -> void:
	scale = Vector2(1.0, 1.0)
	position = Vector2(2.857, -5.714)
	visible = false
	
	_update_man()

func _process(_delta: float) -> void:
	if mouse and manlev < 3 and Input.is_action_just_pressed("Click"):
		manlev = 1
		woosh.play()
		_update_man()

func _on_timer_timeout() -> void:
	if Game.night == 3:
		var openchance = randi_range(1, 10)
		if openchance == 1:
			manlev += 1
			_update_man()




func _update_man():
	if manlev == 1:
		visible = false
	elif manlev == 2:
		$Timer.stop()
		pause.start()
		woosh.play()
		pickroom()
	else:
		_attack()
		
func _attack():
	cansave = false
	
	scale = Vector2(4.0, 4.0)
	position = Vector2(player.position.x, player.position.y + 80)
	
	player.alive = false
	player.room = manroom
	scream.play()
	death.start()

func _on_death_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/death.tscn")


func _on_mouse_entered() -> void:
	mouse = true


func _on_mouse_exited() -> void:
	mouse = false

func pickroom():
	visible = true
	
	manroom = randi_range(0, 3)
	if manroom == 0:
		position = Vector2(50, 20)
	elif manroom == 1:
		position = Vector2(-10, 120)
	elif manroom == 2:
		position = Vector2(110, 20)
	else:
		position = Vector2(100, 120)


func _on_start_timeout() -> void:
	$Timer.start()


func _on_pause_timeout() -> void:
	$Timer.start()
