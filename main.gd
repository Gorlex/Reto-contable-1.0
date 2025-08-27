extends Node


@onready var points = $Points
@onready var books = $Map/Books
@onready var new_question = $NewQuestion


func _ready() -> void:
	
	Events.question_completed.connect(next_question)
	Events.question_failed.connect(next_question)
	
	Globals.is_game_over = false
	Globals.lives = 5
	Globals.score = 0
	
	
	next_question()


func next_question() -> void:
	if Globals.is_game_over:
		return  # No hacer nada si el juego terminó
		
	new_question.play()

	# Eliminar libros anteriores
	get_tree().call_group(&"books", &"queue_free")

	# Obtener datos de la siguiente pregunta
	var data = Globals.next_question_data()
	Globals.question = data["text"]

	# Mostrar pregunta en pantalla
	Events.question_updated.emit(data["text"])

	# Posiciones aleatorias
	var points_available = points.get_points()
	points_available.shuffle()

	# Instanciar los 4 libros con opciones sin que se encimen
	var used_positions: Array = []
	for i in range(4):
		var candidate_pos: Vector2 = Vector2.ZERO
		var found_pos := false
		var tries := 10

		while tries > 0 and not points_available.is_empty():
			var possible_pos = points_available.pop_back()
			if is_far_enough(possible_pos, used_positions, 180):
				candidate_pos = possible_pos
				found_pos = true
				break
			tries -= 1

		# Si no se encontró una buena posición, usar una disponible
		if not found_pos and not points_available.is_empty():
			candidate_pos = points_available.pop_back()

		used_positions.append(candidate_pos)

		var book = preload("res://book.tscn").instantiate()
		book.text = data["options"][i]
		book.is_correct = (i == data["correct"])
		book.position = candidate_pos
		book.add_to_group("books")
		books.add_child(book)
	
func is_far_enough(pos: Vector2, others: Array, min_distance: float) -> bool:
	for other in others:
		if pos.distance_to(other) < min_distance:
			return false
	return true
