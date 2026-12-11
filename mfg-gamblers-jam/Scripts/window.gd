extends Area2D

var windowlev = 1
var cansave = true
var mouse = false

@onready var frame: AnimatedSprite2D = $Frame
@onready var curt: AnimatedSprite2D = $curtains
@onready var stalker: Sprite2D = %stalker
@onready var player: Camera2D = %Player
@onready var death: Timer = $death


func _ready() -> void:
	stalker.scale = Vector2(3.0, 3.0)
	stalker.position = Vector2(2.857, -5.714)
	stalker.z_index = 0
	
	_update_wind()

func _process(delta: float) -> void:
	if mouse and windowlev < 3 and Input.is_action_just_pressed("Click"):
		windowlev = 1
		_update_wind()

func _on_timer_timeout() -> void:
	var openchance = randi_range(1, 15)
	if openchance == 1:
		windowlev += 1
		_update_wind()




func _update_wind():
	if windowlev == 1:
		frame.play("close")
		curt.play("close")
	elif windowlev == 2:
		frame.play("close")
		curt.play("open")
	else:
		_attack()
		
func _attack():
	cansave = false
	frame.play("open")
	curt.play("open")
	
	stalker.scale = Vector2(15.0, 15.0)
	stalker.position = Vector2(5.714, 34.286)
	stalker.z_index = 100
	
	player.alive = false
	player.room = 3
	death.start()

func _on_death_timeout() -> void:
	get_tree().reload_current_scene()


func _on_mouse_entered() -> void:
	mouse = true


func _on_mouse_exited() -> void:
	mouse = false
