extends Area3D

@onready var _timer: Timer = %Timer

@onready var _question_background: ColorRect = %QuestionBackground

@onready var _question_title_label: Label = %QuestionTitleLabel
@onready var _timer_label: Label = %TimerLabel

@onready var _option_01_button: Button = %Option01Button
@onready var _option_02_button: Button = %Option02Button

var _questions: Array[Question] = []
var _question: Question = null

var _time_remaining: int = 30

var _player: Player = null

func _ready() -> void:
	var books: Node3D = %Books
	var book: MeshInstance3D = books.get_children().pick_random()
	
	book.visible = true
	
	_questions.push_back(Question.new_question("Qual animal faz 'miau'?", ["Cachorro", "Gato"], 1))
	_questions.push_back(Question.new_question("O que acontece se você beber água?", ["Nada", "Fica hidratado"], 1))
	_questions.push_back(Question.new_question("Quantos olhos um ser humano geralmente tem?", ["1", "2"], 1))
	_questions.push_back(Question.new_question("Qual é a cor do céu em um dia claro?", ["Azul", "Verde"], 0))
	_questions.push_back(Question.new_question("O fogo é...", ["Molhado", "Quente"], 1))
	_questions.push_back(Question.new_question("Se eu comer um bolo inteiro, o que acontece?", ["Fico sem bolo", "O bolo se multiplica"], 0))
	_questions.push_back(Question.new_question("Quantas patas tem uma aranha?", ["6", "8"], 1))
	_questions.push_back(Question.new_question("Se um relógio tem 60 minutos, quantos minutos tem uma hora?", ["60", "45"], 0))
	_questions.push_back(Question.new_question("Qual objeto usamos para escrever?", ["Caneta", "Bola de futebol"], 0))
	_questions.push_back(Question.new_question("Se eu dormir, o que acontece?", ["Descanso", "Viro um foguete"], 0))

func _update_question_display() -> void:
	_time_remaining = 30
	
	_question_title_label.text = _question.title
	_timer_label.text = "Tempo restante: %d" % _time_remaining
	
	_option_01_button.text = _question.options[0]
	_option_02_button.text = _question.options[1]
	
	_question_background.visible = true
	_timer.start()

func _check_answer(option: String) -> void:
	_timer.stop()
	
	if _question.is_correct(option):
		_player.change_state(Player.State.SPRINT)
	else:
		_player.change_state(Player.State.RUN)
	
	_question_background.visible = false
	_player = null

func _on_body_entered(player: Player) -> void:
	_player = player
	player.change_state(Player.State.IDLE)
	
	_question = _questions.pick_random()
	
	_update_question_display()

func _on_option_01_button_pressed() -> void:
	_check_answer(_option_01_button.text)

func _on_option_02_button_pressed() -> void:
	_check_answer(_option_02_button.text)

func _on_timer_timeout() -> void:
	_timer_label.text = "Tempo restante: %d" % _time_remaining
	
	if _time_remaining > 0:
		_time_remaining -= 1
		_timer.start()
	else:
		_player.change_state(Player.State.RUN)
		_question_background.visible = false
		_player = null
