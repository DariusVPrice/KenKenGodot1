
extends GridContainer

const CELL_SCENE = preload("res://scenes/cell.tscn")

# determines rows and columns, later we can update this to accept larger sizes
var grid_size: int = 4
var cells: Array[Button] = []
var selected_index: int = -1


func _ready() -> void:
	columns = grid_size
	add_theme_constant_override("h_separation", 0)
	add_theme_constant_override("v_separation", 0)

	create_grid()


func create_grid() -> void:
	for child in get_children():
		remove_child(child)
		child.queue_free()

	cells.clear()
	selected_index = -1

	for i in range(grid_size * grid_size):
		var cell = CELL_SCENE.instantiate()
		add_child(cell)

		cell.cell_index = i
		cell.cell_selected.connect(select_cell)

		cells.append(cell)


func select_cell(index: int) -> void:
	selected_index = index

	for i in range(cells.size()):
		cells[i].set_selected(i == selected_index)


func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey:
		return

	if not event.pressed or event.echo:
		return

	if selected_index == -1:
		return

	var number: int = 0

	match event.keycode:
		KEY_1, KEY_KP_1:
			number = 1
		KEY_2, KEY_KP_2:
			number = 2
		KEY_3, KEY_KP_3:
			number = 3
		KEY_4, KEY_KP_4:
			number = 4
		KEY_BACKSPACE, KEY_DELETE:
			cells[selected_index].set_value(0)
			get_viewport().set_input_as_handled()
			return
		_:
			return

	cells[selected_index].set_value(number)
	get_viewport().set_input_as_handled()
