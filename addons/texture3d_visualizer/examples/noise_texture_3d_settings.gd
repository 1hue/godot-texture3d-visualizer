# SPDX-FileCopyrightText: 2026 1hue
# SPDX-License-Identifier: MIT

extends "res://addons/texture3d_visualizer/examples/settings_panel.gd"

signal resolution_selected(width: int)

const ColorRampEditor = preload("res://addons/texture3d_visualizer/examples/color_ramp_editor.gd")

@onready var resolution_option: OptionButton = %ResolutionOption
@onready var color_ramp: ColorRampEditor = %ColorRamp


func edit(resource: Resource) -> void:
	super(resource)

	var texture: NoiseTexture3D = resource
	resolution_option.select(resolution_option.get_item_index(texture.width))
	color_ramp.edit(texture.color_ramp)


func _on_resolution_item_selected(index: int) -> void:
	resolution_selected.emit(resolution_option.get_item_id(index))
