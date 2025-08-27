extends Area2D


@export var sprites: Array[Texture2D]
@export var text: String
@export var is_correct: bool = false
#variación a preguntas extensas

var is_collected := false
##################################



@onready var sprite = $Sprite
@onready var collision = $Collision
@onready var collected = $Collected
@onready var label = $Label  # Asegúrate de tener un Label o RichTextLabel


func _ready() -> void:
	sprite.texture = sprites.pick_random()
	sprite.rotation = 0  # Opcional: puedes eliminar rotación para que se vea más ordenado
	label.text = text #nuevo
	


func collect() -> void:
	if is_collected or Globals.is_game_over:
		return
		
	is_collected = true  #nuevo
	
	if is_correct:
		Events.question_completed.emit()
	else:
		Globals.lives -= 1
		Events.question_failed.emit()
		
	# Efecto de recogida
	sprite.queue_free()
	collision.queue_free()
	collected.play()
	await collected.finished
	queue_free()	
		
	
