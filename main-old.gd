extends Node


@onready var points = $Points
@onready var books = $Map/Books
@onready var new_question = $NewQuestion


func _ready() -> void:
	Events.question_completed.connect(next_question)
	Events.question_failed.connect(next_question)
	
	Globals.lives = 5
	Globals.score = 0
	Globals.answer = 0
	Globals.correct_answer = -1
	
	next_question()


func next_question() -> void:
	Globals.answer = 0 #codigo adicional
	new_question.play()
	
	# Remove previous books
	get_tree().call_group(&"books", &"queue_free")
	
	# Generate question
	var question_type = -1
	
	if Globals.score > 50:
		question_type = Globals.QuestionType.DIVISION
	elif Globals.score > 30:
		question_type = Globals.QuestionType.MULTIPLICATION
	elif Globals.score > 10:
		question_type = Globals.QuestionType.SUBTRACTION
	else:
		question_type = Globals.QuestionType.SUM
	
	var data = Globals.generate_question(question_type)
	Globals.question = data.question
	Globals.correct_answer = data.answer
	
	# Spawn books
	var points_available = points.get_points()
	points_available.shuffle()
	
	# Spawn correct books
	#var answer = Globals.answer
	var book: Node2D
	
	var answer = Globals.correct_answer #codigo adicional
	while answer > 0:
		book = preload("res://book.tscn").instantiate()
		book.value = min(answer, randi_range(1, 10)) #codigo adicional
		#book.value = randi_range(1, 10)
		answer -= book.value
		book.position = points_available.pop_back()
		books.add_child(book)
	
	# Spawn extra books
	for i in randi_range(6, 10):
		book = preload("res://book.tscn").instantiate()
		book.value = randi_range(1, 10)
		book.position = points_available.pop_back()
		books.add_child(book)
