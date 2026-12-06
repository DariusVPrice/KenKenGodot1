
extends GutTest

const Fixtures = preload(
	"res://test/data/puzzle_fixtures.gd"
)

const Validator = preload(
	"res://scripts/puzzle_validator.gd"
)

var validator


func before_each() -> void:
	validator = Validator.new()


# V01 - Valid rows
func test_valid_rows() -> void:
	var values = Fixtures.valid_solution()

	assert_true(
		validator.validate_rows(values, 4)
	)


# V02 - Duplicate within a row
func test_duplicate_row_value() -> void:
	var values = Fixtures.valid_solution()
	values[1] = 1

	assert_false(
		validator.validate_rows(values, 4)
	)


# V03 - Valid columns
func test_valid_columns() -> void:
	var values = Fixtures.valid_solution()

	assert_true(
		validator.validate_columns(values, 4)
	)


# V04 - Duplicate within a column
func test_duplicate_column_value() -> void:
	var values = Fixtures.valid_solution()
	values[4] = 1

	assert_false(
		validator.validate_columns(values, 4)
	)


# V05 - Multiple empty cells are permitted
func test_empty_cells_allowed() -> void:
	var values: Array[int] = []
	values.resize(16)
	values.fill(0)

	assert_true(
		validator.validate_rows(values, 4)
	)

	assert_true(
		validator.validate_columns(values, 4)
	)


# V06 - Value exceeds grid size
func test_value_too_large() -> void:
	var values = Fixtures.valid_solution()
	values[0] = 5

	assert_false(
		validator.validate_rows(values, 4)
	)

	assert_false(
		validator.validate_columns(values, 4)
	)


# V07 - Negative value
func test_negative_value() -> void:
	var values = Fixtures.valid_solution()
	values[0] = -1

	assert_false(
		validator.validate_rows(values, 4)
	)

	assert_false(
		validator.validate_columns(values, 4)
	)


# V08 - Incorrect board length
func test_invalid_board_length() -> void:
	var values: Array[int] = [1, 2, 3]

	assert_false(
		validator.validate_rows(values, 4)
	)

	assert_false(
		validator.validate_columns(values, 4)
	)


# V09 - Correct addition
func test_correct_addition() -> void:
	var cage = KenKenCage.new([0, 1], 3, "+")

	assert_true(
		validator.validate_cage_values(
			cage, Fixtures.valid_solution()
		)
	)


# V10 - Incorrect addition
func test_incorrect_addition() -> void:
	var cage = KenKenCage.new([0, 1], 4, "+")

	assert_false(
		validator.validate_cage_values(
			cage, Fixtures.valid_solution()
		)
	)


# V11 - Correct multiplication
func test_correct_multiplication() -> void:
	var cage = KenKenCage.new([2, 6], 12, "*")

	assert_true(
		validator.validate_cage_values(
			cage, Fixtures.valid_solution()
		)
	)


# V12 - Incorrect multiplication
func test_incorrect_multiplication() -> void:
	var cage = KenKenCage.new([2, 6], 8, "*")

	assert_false(
		validator.validate_cage_values(
			cage, Fixtures.valid_solution()
		)
	)


# V13 - Subtraction in either order
func test_subtraction() -> void:
	var values = Fixtures.valid_solution()

	var cage_a = KenKenCage.new([3, 7], 3, "-")
	var cage_b = KenKenCage.new([7, 3], 3, "-")

	assert_true(
		validator.validate_cage_values(cage_a, values)
	)

	assert_true(
		validator.validate_cage_values(cage_b, values)
	)


# V14 - Division in either order
func test_division() -> void:
	var values = Fixtures.valid_solution()

	var cage_a = KenKenCage.new([12, 13], 4, "/")
	var cage_b = KenKenCage.new([13, 12], 4, "/")

	assert_true(
		validator.validate_cage_values(cage_a, values)
	)

	assert_true(
		validator.validate_cage_values(cage_b, values)
	)


# V15 - Reject non-exact division
func test_fractional_division() -> void:
	var cage = KenKenCage.new([1, 2], 1, "/")

	assert_false(
		validator.validate_cage_values(
			cage, Fixtures.valid_solution()
		)
	)


# V16 - Division with an empty cell
func test_division_by_zero() -> void:
	var values = Fixtures.valid_solution()
	values[13] = 0

	var cage = KenKenCage.new([12, 13], 4, "/")

	assert_false(
		validator.validate_cage_values(cage, values)
	)


# V17 - Single-cell cage
func test_single_cell_cage() -> void:
	var cage = KenKenCage.new([14], 2, "")

	assert_true(
		validator.validate_cage_values(
			cage, Fixtures.valid_solution()
		)
	)


# V18 - Incomplete cage
func test_incomplete_cage() -> void:
	var values = Fixtures.valid_solution()
	values[0] = 0

	var cage = KenKenCage.new([0, 1], 3, "+")

	assert_false(
		validator.validate_cage_values(cage, values)
	)


# V19 - Valid completed puzzle
func test_solved_puzzle() -> void:
	assert_true(
		validator.is_solved(
			Fixtures.valid_solution(),
			Fixtures.valid_cages(),
			4
		)
	)


# V20 - Incomplete puzzle
func test_incomplete_puzzle() -> void:
	var values = Fixtures.valid_solution()
	values[0] = 0

	assert_false(
		validator.is_solved(
			values,
			Fixtures.valid_cages(),
			4
		)
	)


# V21 - Valid Latin square but incorrect cages
func test_incorrect_cage_target() -> void:
	var cages = Fixtures.valid_cages()
	cages[0].target = 4

	assert_false(
		validator.is_solved(
			Fixtures.valid_solution(),
			cages,
			4
		)
	)


# V22 - Invalid cage configuration
func test_invalid_puzzle_definition() -> void:
	var cages = Fixtures.valid_cages()
	cages[1].cells.append(0)

	assert_false(
		validator.is_solved(
			Fixtures.valid_solution(),
			cages,
			4
		)
	)
