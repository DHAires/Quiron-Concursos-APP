class_name Question extends RefCounted

var title: String = "title"
var options: Array[String] = ["option 01", "option 02"]
var explanation: String = "explanation"
var correct_index: int = 0

static func new_question(new_title: String, new_options: Array[String], new_explanation: String, new_correct_index: int) -> Question:
	var question: Question = Question.new()
	
	question.title = new_title
	question.options = new_options
	question.explanation = new_explanation
	question.correct_index = new_correct_index
	
	return question

func is_correct(option: String) -> bool:
	return option == options[correct_index]
