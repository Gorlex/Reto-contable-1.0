extends CanvasLayer


@onready var time = $Main/Margin/Time
@onready var failed = $Failed


func _ready() -> void:
	Events.on_close_to_book.connect(%CollectBook.set_visible)
	Events.lives_updated.connect(_lives_updated)
	Events.score_updated.connect(_score_updated)
	Events.question_updated.connect(_question_updated)
	Events.answer_updated.connect(_answer_updated)
	Events.question_failed.connect(failed.play)
	Events.game_over.connect(_game_over)


func _physics_process(_delta: float) -> void:
	time.value = Globals.time


func _lives_updated(lives: int) -> void:
	%Lives.text = "Lives: %d" % lives


func _score_updated(score: int) -> void:
	%Score.text = "Score: %d" % score


func _question_updated(question: String) -> void:
	%Question.text = "%s = ?" % question


func _answer_updated(answer: int) -> void:
	%Question.text = "%s = %d" % [Globals.question, answer]


func _game_over() -> void:
	add_child(preload("res://ui/game_over.tscn").instantiate())
