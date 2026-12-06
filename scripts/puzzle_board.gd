
extends GridContainer

const CELL_SCENE = preload("res://scenes/cell.tscn")

var grid_size: int = 4

var cells: Array[Button] = []
var cages: Array[KenKenCage] = []

var selected_index: int = -1


func _ready() -> void:
	columns = grid_size

	add_theme_constant_override("h_separation", 0)
	add_theme_constant_override("v_separation", 0)

	create_grid()
	create_test_puzzle()
	apply_cages()


func create_grid() -> void:
	for child in get_children():
		remove_child(child)
		child.queue_free()

	cells.clear()
	selected_index = -1

	columns = grid_size

	for i in range(grid_size * grid_size):
		var cell = CELL_SCENE.instantiate()

		cell.cell_index = i
		add_child(cell)

		cell.cell_selected.connect(select_cell)
		cells.append(cell)


func select_cell(index: int) -> void:
	selected_index = index

	for i in range(cells.size()):
		cells[i].set_selected(i == selected_index)


func create_test_puzzle() -> void:
	cages.clear()

	cages.append(KenKenCage.new([0, 1], 3, "+"))
	cages.append(KenKenCage.new([2, 6], 12, "*"))
	cages.append(KenKenCage.new([3, 7], 3, "-"))

	cages.append(KenKenCage.new([4, 8], 5, "+"))
	cages.append(KenKenCage.new([5, 9], 12, "*"))

	cages.append(KenKenCage.new([10, 11, 15], 6, "+"))
	cages.append(KenKenCage.new([12, 13], 4, "/"))
	cages.append(KenKenCage.new([14], 2, ""))


func apply_cages() -> void:

	# Reset cage assignments.
	for cell in cells:
		cell.cage_id = -1
		cell.set_cage_label("")

	# Assign cells to cages.
	for cage_index in range(cages.size()):
		var cage = cages[cage_index]

		for index in cage.cells:
			cells[index].cage_id = cage_index

		# The lowest index is the first cell
		# when reading left to right, top to bottom.
		var label_index: int = cage.cells.min()

		cells[label_index].set_cage_label(
			cage.get_label()
		)

	update_cage_borders()


func update_cage_borders() -> void:
	for i in range(cells.size()):

		var row: int = i / grid_size
		var col: int = i % grid_size

		var current_cage: int = cells[i].cage_id

		var top: int = 1
		var bottom: int = 1
		var left: int = 1
		var right: int = 1

		# Top boundary
		if row == 0:
			top = 3
		elif cells[i - grid_size].cage_id != current_cage:
			top = 2

		# Bottom boundary
		if row == grid_size - 1:
			bottom = 3
		elif cells[i + grid_size].cage_id != current_cage:
			bottom = 2

		# Left boundary
		if col == 0:
			left = 3
		elif cells[i - 1].cage_id != current_cage:
			left = 2

		# Right boundary
		if col == grid_size - 1:
			right = 3
		elif cells[i + 1].cage_id != current_cage:
			right = 2

		cells[i].set_cage_borders(
			top,
			bottom,
			left,
			right
		)


func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey:
		return

	if not event.pressed or event.echo:
		return

	if selected_index == -1:
		return

	if event.keycode in [KEY_BACKSPACE, KEY_DELETE]:
		enter_number(0)
		get_viewport().set_input_as_handled()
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
		KEY_5, KEY_KP_5:
			number = 5
		KEY_6, KEY_KP_6:
			number = 6
		KEY_7, KEY_KP_7:
			number = 7
		KEY_8, KEY_KP_8:
			number = 8
		KEY_9, KEY_KP_9:
			number = 9
		_:
			return

	if number <= grid_size:
		enter_number(number)
		get_viewport().set_input_as_handled()


func enter_number(number: int) -> void:
	if selected_index == -1:
		return

	if number < 0 or number > grid_size:
		return

	cells[selected_index].set_value(number)


func get_board_values() -> Array[int]:
	var values: Array[int] = []

	for cell in cells:
		values.append(cell.value)

	return values
