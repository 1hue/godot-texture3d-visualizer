# SPDX-FileCopyrightText: 2026 1hue
# SPDX-License-Identifier: MIT

extends VBoxContainer

signal auto_update_toggled(toggled_on: bool)
signal debounce_changed(seconds: float)
signal shape_selected(index: int)
signal uniform_changed(uniform: StringName, value: Variant)
signal fov_changed(fov: float)
signal wireframe_toggled(toggled_on: bool)
signal msaa_selected(msaa: Viewport.MSAA)

const NumberField = preload("res://addons/texture3d_visualizer/examples/number_field.gd")

@onready var auto_update: CheckBox = %AutoUpdate
@onready var debounce_field: NumberField = %DebounceField
@onready var shape_option: OptionButton = %ShapeOption
@onready var fov_field: NumberField = %FieldOfViewField
@onready var wireframe: CheckBox = %Wireframe
@onready var msaa_option: OptionButton = %MsaaOption
@onready var lod_bias_field: NumberField = %LodBiasField
@onready var alpha_thickness_field: NumberField = %AlphaThicknessField
@onready var axis_order_option: OptionButton = %AxisOrderOption
@onready var offset_values: Container = %OffsetValues
@onready var animate: CheckBox = %Animate

var animating: bool:
	get: return animate.button_pressed


func _ready() -> void:
	msaa_option.select(ProjectSettings.get_setting("rendering/anti_aliasing/quality/msaa_3d"))


func set_auto_update(enabled: bool, delay: float) -> void:
	auto_update.set_pressed_no_signal(enabled)
	debounce_field.set_value_no_signal(delay)


func set_fov(fov: float) -> void:
	fov_field.set_value_no_signal(fov)


func set_wireframe(enabled: bool) -> void:
	wireframe.set_pressed_no_signal(enabled)


func set_uniforms(lod_bias: float, alpha_thickness: float, translation: int) -> void:
	lod_bias_field.set_value_no_signal(lod_bias)
	alpha_thickness_field.set_value_no_signal(alpha_thickness)
	axis_order_option.select(translation)


func set_texture_offset(offset: Vector3) -> void:
	for axis in 3:
		var spin_box: SpinBox = offset_values.get_child(axis)
		spin_box.set_value_no_signal(offset[axis])


func set_generating(generating: bool) -> void:
	shape_option.disabled = generating


func _on_auto_update_toggled(toggled_on: bool) -> void:
	auto_update_toggled.emit(toggled_on)


func _on_debounce_value_changed(value: float) -> void:
	debounce_changed.emit(value)


func _on_shape_item_selected(index: int) -> void:
	shape_selected.emit(index)


func _on_lod_bias_value_changed(value: float) -> void:
	uniform_changed.emit(&"lod_bias", value)


func _on_alpha_thickness_value_changed(value: float) -> void:
	uniform_changed.emit(&"alpha_thickness", value)


func _on_field_of_view_value_changed(value: float) -> void:
	fov_changed.emit(value)


func _on_msaa_item_selected(index: int) -> void:
	msaa_selected.emit(index as Viewport.MSAA)


func _on_axis_order_item_selected(index: int) -> void:
	uniform_changed.emit(&"translation", index)


func _on_wireframe_toggled(toggled_on: bool) -> void:
	wireframe_toggled.emit(toggled_on)


func _on_animate_toggled(toggled_on: bool) -> void:
	for spin_box: SpinBox in offset_values.get_children():
		spin_box.editable = not toggled_on


func _on_offset_value_changed() -> void:
	var offset := Vector3.ZERO
	for axis in 3:
		var spin_box: SpinBox = offset_values.get_child(axis)
		offset[axis] = spin_box.value
	uniform_changed.emit(&"offset", offset)
