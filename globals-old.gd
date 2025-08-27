extends Node


enum QuestionType {
	SUM,
	SUBTRACTION,
	MULTIPLICATION,
	DIVISION,
}

const OPERATORS = {
	QuestionType.SUM: "+",
	QuestionType.SUBTRACTION: "-",
	QuestionType.MULTIPLICATION: "×",
	QuestionType.DIVISION: "÷",
}

var lives := 5:
	set(value):
		lives = value
		Events.lives_updated.emit(value)
var score := 0:
	set(value):
		score = value
		Events.score_updated.emit(value)
var question := "":
	set(value):
		question = value
		Events.question_updated.emit(value)
var answer := 0:
	set(value):
		answer = value
		Events.answer_updated.emit(value)
		
		if answer == correct_answer:
			self.score += 1
			answer = 0
			await get_tree().create_timer(1.0, false).timeout
			time = 30.0
			Events.question_completed.emit()
var correct_answer := -1
var time := 30.0 #Tiempo de espera para cada pregunta


func _ready() -> void:
	randomize()


func generate_question(type: QuestionType) -> Dictionary:
	var a = 0
	var b = 0
	var _answer = 0
	
	match type:
		QuestionType.SUM:
			a = randi_range(2, 10)
			b = randi_range(2, 10)
			_answer = a + b
		QuestionType.SUBTRACTION:
			a = randi_range(2, 10)
			b = randi_range(1, a)
			_answer = a - b
		QuestionType.MULTIPLICATION:
			a = randi_range(2, 10)
			b = randi_range(2, 10)
			_answer = a * b
		QuestionType.DIVISION:
			b = randi_range(2, 10)
			a = b * randi_range(2, 10)
			@warning_ignore("integer_division")
			_answer = a / b
	
	var _question = "%d %s %d" % [a, OPERATORS[type], b]
	
	return {
		"question": _question,
		"answer": _answer,
	}


func _physics_process(delta: float) -> void:
	if time > 0.0:
		time -= delta
		
		if time <= 0.0:
			self.lives -= 1
			
			if lives > 0:
				time = 30.0
				Events.question_failed.emit()
			else:
				Events.game_over.emit()
