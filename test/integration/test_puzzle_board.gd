
extends GutTest

const MAIN_SCENE = preload("res://Main.tscn")

var main
var board


func before_each() -> void:
	main = MAIN_SCENE.instantiate()
	add_child_autofree(main)

	board = main.get_node(
		"PuzzleScreen/BoardContainer/PuzzleBoard"
	)


# B01 - Correct initial grid size
func test_create_4x4_board() -> void:
	assert_eq(board.cells.size(), 16)
	assert_eq(board.columns, 4)


# B01 - Correct cell indexes
func test_cell_indexes() -> void:
	for i in range(16):
		assert_eq(board.cells[i].cell_index, i)


# B02 - Larger board size
func test_create_6x6_board() -> void:
	board.grid_size = 6
	board.create_grid()

	assert_eq(board.cells.size(), 36)
	assert_eq(board.columns, 6)


# B03 - Grid recreation
func test_recreate_grid() -> void:
	board.create_grid()

	assert_eq(board.cells.size(), 16)
	assert_eq(board.get_child_count(), 16)
	assert_eq(board.selected_index, -1)


# I01 - Cell selection signal reaches board
func test_select_cell() -> void:
	board.cells[5].pressed.emit()

	assert_eq(board.selected_index, 5)


# I01 - Change selected cell
func test_change_selection() -> void:
	board.cells[2].pressed.emit()
	board.cells[10].pressed.emit()

	assert_eq(board.selected_index, 10)


# I01 - Keyboard input updates selected cell
func test_keyboard_number_entry() -> void:
	board.select_cell(5)

	var event = InputEventKey.new()
	event.keycode = KEY_3
	event.pressed = true

	board._unhandled_key_input(event)

	assert_eq(board.cells[5].value, 3)
	assert_eq(board.cells[4].value, 0)


# B04 - Keyboard input without selection
func test_input_without_selection() -> void:
	var event = InputEventKey.new()
	event.keycode = KEY_3
	event.pressed = true

	board._unhandled_key_input(event)

	for cell in board.cells:
		assert_eq(cell.value, 0)


# B05 - Number outside permitted range
func test_invalid_number_entry() -> void:
	board.select_cell(0)

	var event = InputEventKey.new()
	event.keycode = KEY_5
	event.pressed = true

	board._unhandled_key_input(event)

	assert_eq(board.cells[0].value, 0)


# I01 - Delete existing number
func test_delete_number() -> void:
	board.select_cell(0)
	board.cells[0].set_value(3)

	var event = InputEventKey.new()
	event.keycode = KEY_BACKSPACE
	event.pressed = true

	board._unhandled_key_input(event)

	assert_eq(board.cells[0].value, 0)
