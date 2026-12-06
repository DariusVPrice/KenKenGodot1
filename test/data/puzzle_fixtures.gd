
extends RefCounted


static func valid_solution() -> Array[int]:
	return [
		1, 2, 3, 4,
		2, 3, 4, 1,
		3, 4, 1, 2,
		4, 1, 2, 3
	]


static func valid_cages() -> Array:
	return [
		KenKenCage.new([0, 1], 3, "+"),
		KenKenCage.new([2, 6], 12, "*"),
		KenKenCage.new([3, 7], 3, "-"),
		KenKenCage.new([4, 8], 5, "+"),
		KenKenCage.new([5, 9], 12, "*"),
		KenKenCage.new([10, 11, 15], 6, "+"),
		KenKenCage.new([12, 13], 4, "/"),
		KenKenCage.new([14], 2, "")
	]
