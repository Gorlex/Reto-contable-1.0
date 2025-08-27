extends Area2D


@export var sprites: Array[Texture2D]

var value := 0
var is_collected := false

@onready var sprite = $Sprite
@onready var collision = $Collision
@onready var number = $Number
@onready var collected = $Collected


func _ready() -> void:
	sprite.texture = sprites.pick_random()
	sprite.rotation = TAU * randf()
	number.text = str(value)


func collect() -> void:
	if not is_collected:
		is_collected = true
		
		Globals.answer += value
		
		# Destroy logic
		sprite.queue_free()
		collision.queue_free()
		collected.play()
		
		await collected.finished
		queue_free()
