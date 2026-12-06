
extends RefCounted
class_name KenKenCage

var cells: Array[int] = []
var target: int = 0
var operation: String = ""


func _init(
	cell_indexes: Array[int] = [],
	target_value: int = 0,
	operator: String = ""
) -> void:

	cells = cell_indexes.duplicate()
	target = target_value
	operation = operator


func get_label() -> String:
	match operation:
		"*":
			return str(target) + "×"
		"/":
			return str(target) + "÷"
		"-":
			return str(target) + "−"
		"+":
			return str(target) + "+"
		_:
			return str(target)


func contains_cell(index: int) -> bool:
	return index in cells
