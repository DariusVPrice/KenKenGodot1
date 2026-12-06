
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


# G01 - Valid cage configuration
func test_valid_cages() -> void:
	var cages = Fixtures.valid_cages()

	assert_true(
		validator.validate_cages(cages, 4)
	)


# G02 - Empty cage
func test_empty_cage() -> void:
	var cages = Fixtures.valid_cages()
	cages.append(KenKenCage.new([], 3, "+"))

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G03 - Duplicate cell within a cage
func test_duplicate_cell_in_cage() -> void:
	var cages = Fixtures.valid_cages()
	cages[0].cells.append(0)

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G04 - Cell assigned to multiple cages
func test_overlapping_cages() -> void:
	var cages = Fixtures.valid_cages()
	cages[1].cells.append(1)

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G05 - Disconnected cage
func test_disconnected_cage() -> void:
	var cages = Fixtures.valid_cages()

	# Swap indexes while preserving coverage.
	cages[0].cells[1] = 14
	cages[7].cells[0] = 1

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G06 - Out-of-bounds cell index
func test_invalid_cell_index() -> void:
	var cages = Fixtures.valid_cages()
	cages[0].cells[0] = 16

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G06 - Negative cell index
func test_negative_cell_index() -> void:
	var cages = Fixtures.valid_cages()
	cages[0].cells[0] = -1

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G07 - Unsupported operator
func test_invalid_operator() -> void:
	var cages = Fixtures.valid_cages()
	cages[0].operation = "%"

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G08 - Negative target
func test_negative_target() -> void:
	var cages = Fixtures.valid_cages()
	cages[0].target = -5

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G09 - Division with too many cells
func test_invalid_division_cage() -> void:
	var cages = Fixtures.valid_cages()
	cages[5].operation = "/"

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G10 - Cell missing from all cages
func test_unassigned_cell() -> void:
	var cages = Fixtures.valid_cages()
	cages.remove_at(7)

	assert_false(
		validator.validate_cages(cages, 4)
	)


# G10 - Empty cage collection
func test_empty_puzzle() -> void:
	assert_false(
		validator.validate_cages([], 4)
	)
