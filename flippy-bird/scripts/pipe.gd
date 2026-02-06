extends Node2D
@export var speed:int = 500

@onready var timer = $Timer

signal bird_death()
signal bird_flipped()

func _process(delta):
	position.x -= speed * delta


func _on_timer_timeout():
	global_position.x = 1200
	global_position.y = randi_range(-275, 275)
	


func _on_bottom_pipe_body_entered(body):
	bird_death.emit()


func _on_top_pipe_body_entered(body):
	bird_death.emit()
	



func _on_flipper_body_entered(body):
	bird_flipped.emit()
	
func setup():
	timer.start()
	global_position.x = 1200
	global_position.y = randi_range(-400, 400)
	speed = 500
