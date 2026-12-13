extends Area2D

var doorlev = 1
var cansave = true
var mouse = false

@onready var doors: AnimatedSprite2D = $doorS
@onready var doorman: Sprite2D = $"../doorman"
@onready var player: Camera2D = %Player
@onready var death: Timer = $death
@onready var scream: AudioStreamPlayer2D = $"../Player/scream"
@onready var creak: AudioStreamPlayer2D = $creak
@onready var slam: AudioStreamPlayer2D = $slam
@onready var start: Timer = $start
@onready var pause: Timer = $pause

func _ready() -> void:
	
	doorman.visible = false
	doorman.z_index = 100
	
	_update_door()

func _process(_delta: float) -> void:
	if mouse and doorlev < 3 and Input.is_action_just_pressed("Click"):
		slam.play()
		doorlev = 1
		_update_door()

func _on_timer_timeout() -> void:
	if Game.night >= 2:
		var openchance = randi_range(1, 15)
		if openchance == 1:
			doorlev += 1
			_update_door()




func _update_door():
	if doorlev == 1:
		doors.play("Closed")
	elif doorlev == 2:
		creak.play()
		doors.play("Open")
		
		$Timer.stop()
		pause.start()
	else:
		_attack()
		
func _attack():
	cansave = false
	doors.visible = false
	
	doorman.visible = true
	
	player.alive = false
	player.room = 2
	scream.play()
	death.start()

func _on_death_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/death.tscn")


func _on_mouse_entered() -> void:
	mouse = true


func _on_mouse_exited() -> void:
	mouse = false


func _on_start_timeout() -> void:
	$Timer.start()


func _on_pause_timeout() -> void:
	$Timer.start()
