extends CharacterBody2D

var flip = 1

@onready var sprite = $Sprite2D

@export var fallSpeed: int = 250

func _init():
	setup()

func _process(delta):
	if Input.is_action_just_pressed("jump"):
		velocity.y = -55000 * delta * flip
	velocity.y += 9.8 * delta * fallSpeed * flip
	if velocity.y * flip < -900:
		velocity.y =-900

	move_and_slide()
	
func setup():
	velocity.y = 0
	position.y = 0
	flip = 1
