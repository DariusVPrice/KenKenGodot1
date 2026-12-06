
extends GutTest

const CELL_SCENE = preload("res://scenes/cell.tscn")

var cell


func before_each() -> void:
	cell = CELL_SCENE.instantiate()
	add_child_autofree(cell)


# C01 - Initial cell state
func test_initial_cell_value() -> void:
	assert_eq(cell.value, 0)
	assert_eq(cell.text, "")


# C02 - Enter a valid number
func test_set_cell_value() -> void:
	cell.set_value(3)

	assert_eq(cell.value, 3)
	assert_eq(cell.text, "3")


# C03 - Clear an existing value
func test_clear_cell_value() -> void:
	cell.set_value(4)
	cell.set_value(0)

	assert_eq(cell.value, 0)
	assert_eq(cell.text, "")


# C04 - Cell selection
func test_cell_selection() -> void:
	cell.set_selected(true)

	var style = cell.get_theme_stylebox("normal")

	assert_eq(
		style.bg_color,
		Color("#BBD7FF")
	)


# C04 - Cell deselection
func test_cell_deselection() -> void:
	cell.set_selected(true)
	cell.set_selected(false)

	var style = cell.get_theme_stylebox("normal")

	assert_eq(
		style.bg_color,
		Color("#FFFFFF")
	)


# C05 - Cell selection signal
func test_cell_selection_signal() -> void:
	cell.cell_index = 5

	watch_signals(cell)

	cell.pressed.emit()

	assert_signal_emitted_with_parameters(
		cell,
		"cell_selected",
		[5]
	)
