
extends Button

signal cell_selected(index: int)

var cell_index: int = -1
var value: int = 0
var cage_id: int = -1
var is_selected: bool = false

var cage_label: Label

var border_top: int = 1
var border_bottom: int = 1
var border_left: int = 1
var border_right: int = 1


func _ready() -> void:
	custom_minimum_size = Vector2(72, 72)
	focus_mode = Control.FOCUS_NONE

	pressed.connect(_on_pressed)

	create_cage_label()
	update_appearance()


func create_cage_label() -> void:
	cage_label = Label.new()

	cage_label.position = Vector2(6, 2)
	cage_label.mouse_filter = Control.MOUSE_FILTER_IGNORE

	cage_label.add_theme_font_size_override(
		"font_size", 14
	)

	cage_label.add_theme_color_override(
		"font_color", Color("#222222")
	)

	add_child(cage_label)


func _on_pressed() -> void:
	cell_selected.emit(cell_index)


func set_value(number: int) -> void:
	value = number

	if value == 0:
		text = ""
	else:
		text = str(value)


func set_cage_label(clue: String) -> void:
	cage_label.text = clue


func set_selected(selected: bool) -> void:
	is_selected = selected
	update_appearance()


func set_cage_borders(
	top: int,
	bottom: int,
	left: int,
	right: int
) -> void:

	border_top = top
	border_bottom = bottom
	border_left = left
	border_right = right

	update_appearance()


func update_appearance() -> void:
	var style = StyleBoxFlat.new()

	if is_selected:
		style.bg_color = Color("#BBD7FF")
	else:
		style.bg_color = Color("#FFFFFF")

	style.border_color = Color("#333333")

	style.border_width_top = border_top
	style.border_width_bottom = border_bottom
	style.border_width_left = border_left
	style.border_width_right = border_right

	add_theme_stylebox_override("normal", style)
	add_theme_stylebox_override("hover", style)
	add_theme_stylebox_override("pressed", style)

	add_theme_color_override(
		"font_color", Color("#222222")
	)

	add_theme_color_override(
		"font_hover_color", Color("#222222")
	)

	add_theme_color_override(
		"font_pressed_color", Color("#222222")
	)

	add_theme_font_size_override("font_size", 28)
