extends CharacterBody2D


@export var speed := 160
@export var friction := 0.25

var facing := Vector2()

@onready var sprite = $Sprite
@onready var hand = $Hand


func _physics_process(_delta: float) -> void:
	# Movement logic
	var direction = Input.get_vector(&"left", &"right", &"up", &"down")
	
	if direction:
		facing = direction
		
		if direction.x < 0:
			sprite.play(&"WALK_LEFT")
		elif direction.x > 0:
			sprite.play(&"WALK_RIGHT")
		elif direction.y < 0:
			sprite.play(&"WALK_UP")
		else:
			sprite.play(&"WALK_DOWN")
	else:
		if facing.x < 0:
			sprite.play(&"IDLE_LEFT")
		elif facing.x > 0:
			sprite.play(&"IDLE_RIGHT")
		elif facing.y < 0:
			sprite.play(&"IDLE_UP")
		else:
			sprite.play(&"IDLE_DOWN")
	
	velocity = velocity.lerp(direction * speed, friction)
	move_and_slide()
	
	# Book pickup logic
	hand.rotation = facing.angle()
	
	if hand.is_colliding:
		var collider = hand.get_collider()
		
		if is_instance_valid(collider):
			if Input.is_action_pressed(&"pickup"):
				collider.collect()
			
			Events.on_close_to_book.emit(true)
			return
	
	Events.on_close_to_book.emit(false)
