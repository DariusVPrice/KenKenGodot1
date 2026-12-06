
extends RefCounted


func validate_cages(
	cages: Array,
	grid_size: int
) -> bool:

	if grid_size < 2 or grid_size > 9:
		return false

	if cages.is_empty():
		return false

	var total_cells: int = grid_size * grid_size
	var assigned_cells: Dictionary = {}

	for cage in cages:

		if not cage is KenKenCage:
			return false

		if cage.cells.is_empty():
			return false

		if not validate_cage_attributes(cage, grid_size):
			return false

		for index in cage.cells:

			# Check board boundaries.
			if index < 0 or index >= total_cells:
				return false

			# Reject duplicate and overlapping cells.
			if assigned_cells.has(index):
				return false

			assigned_cells[index] = true

		# Verify that the cage is connected.
		if not is_cage_connected(cage.cells, grid_size):
			return false

	# Every board cell must belong to a cage.
	return assigned_cells.size() == total_cells


func validate_cage_attributes(
	cage: KenKenCage,
	grid_size: int
) -> bool:

	if cage.target <= 0:
		return false

	var cell_count: int = cage.cells.size()

	match cage.operation:

		"":
			return cell_count == 1 and cage.target <= grid_size

		"+", "*":
			return cell_count >= 2

		"-", "/":
			return cell_count == 2

		_:
			return false


func is_cage_connected(
	cage_cells: Array[int],
	grid_size: int
) -> bool:

	if cage_cells.is_empty():
		return false

	var visited: Dictionary = {}
	var queue: Array[int] = [cage_cells[0]]

	visited[cage_cells[0]] = true

	while not queue.is_empty():

		var current: int = queue.pop_front()

		for neighbor in get_neighbors(current, grid_size):

			if neighbor not in cage_cells:
				continue

			if visited.has(neighbor):
				continue

			visited[neighbor] = true
			queue.append(neighbor)

	return visited.size() == cage_cells.size()


func get_neighbors(
	index: int,
	grid_size: int
) -> Array[int]:

	var neighbors: Array[int] = []

	var row: int = index / grid_size
	var col: int = index % grid_size

	# Up
	if row > 0:
		neighbors.append(index - grid_size)

	# Down
	if row < grid_size - 1:
		neighbors.append(index + grid_size)

	# Left
	if col > 0:
		neighbors.append(index - 1)

	# Right
	if col < grid_size - 1:
		neighbors.append(index + 1)

	return neighbors

func validate_rows(
	_values: Array[int],
	_grid_size: int
) -> bool:
	return false


func validate_columns(
	_values: Array[int],
	_grid_size: int
) -> bool:
	return false


func validate_cage_values(
	_cage: KenKenCage,
	_values: Array[int]
) -> bool:
	return false


func is_solved(
	_values: Array[int],
	_cages: Array,
	_grid_size: int
) -> bool:
	return false
