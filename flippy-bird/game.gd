extends Node2D

@onready var Pipe = preload("res://scenes/pipe.tscn")
@onready var bird = preload("res://scenes/bird.tscn")
@onready var button = $playButton

var pipe1
var pipe2
var pipe3
var pipe4
var player

func _on_bird_flipped():
	player.controller.flip *= -1
	player.sprite.flip_v = !player.sprite.flip_v
	player.controller.velocity.y *= 1
	
func _on_bird_death():
	player.queue_free()
	pipe1.queue_free()
	pipe2.queue_free()
	pipe3.queue_free()
	pipe4.queue_free()
	await get_tree().create_timer(5).timeout
	button.show()


func _on_death_borders_body_entered(body):
	_on_bird_death()


func _on_button_pressed():
	player = bird.instantiate()
	add_child(player)
	button.hide()
	
	if pipe1:
		pipe1.queue_free()
	if pipe2:
		pipe2.queue_free()
	if pipe3:
		pipe3.queue_free()
	if pipe4:
		pipe4.queue_free()
	
	pipe1 = Pipe.instantiate()
	pipe2 = Pipe.instantiate() 
	pipe3 = Pipe.instantiate()
	pipe4 = Pipe.instantiate()
	
	pipe1.bird_flipped.connect(_on_bird_flipped)
	pipe2.bird_flipped.connect(_on_bird_flipped)
	pipe3.bird_flipped.connect(_on_bird_flipped)
	pipe4.bird_flipped.connect(_on_bird_flipped)
	pipe1.bird_death.connect(_on_bird_death)
	pipe2.bird_death.connect(_on_bird_death)
	pipe3.bird_death.connect(_on_bird_death)
	pipe4.bird_death.connect(_on_bird_death)
	
	add_child(pipe1)
	pipe1.setup()
	await get_tree().create_timer(1.5).timeout
	if player:
		add_child(pipe2)
		pipe2.setup()
		await get_tree().create_timer(1.5).timeout
		if player:
			add_child(pipe3)
			pipe3.setup()
			await get_tree().create_timer(1.5).timeout
			if player:
				add_child(pipe4)
				pipe4.setup()
