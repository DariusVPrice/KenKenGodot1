
extends Button

signal cell_selected(index: int)

var cell_index: int = -1
var value: int = 0

func _ready() -> void:
	custom_minimum_size = Vector2(72, 72)
	focus_mode = Control.FOCUS_NONE
	pressed.connect(_on_pressed)
	update_appearance()


func _on_pressed() -> void:
	cell_selected.emit(cell_index)


func set_value(number: int) -> void:
	value = number

	if value == 0:
		text = ""
	else:
		text = str(value)


func set_selected(selected: bool) -> void:
	update_appearance(selected)


func update_appearance(selected: bool = false) -> void:
	var style = StyleBoxFlat.new()

	if selected:
		style.bg_color = Color("#BBD7FF")
		style.border_color = Color("#3478D4")
		style.set_border_width_all(3)
	else:
		style.bg_color = Color("#FFFFFF")
		style.border_color = Color("#333333")
		style.set_border_width_all(1)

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
