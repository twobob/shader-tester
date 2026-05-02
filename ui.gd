extends Node

var target_material: ShaderMaterial

func _ready() -> void:
	var mesh_instance := $MeshInstance3D
	target_material = mesh_instance.mesh.material as ShaderMaterial
	
	var canvas := CanvasLayer.new()
	add_child(canvas)
	
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_TOP_LEFT)
	panel.position = Vector2(20, 20)
	canvas.add_child(panel)
	
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_top", 10)
	margin.add_theme_constant_override("margin_bottom", 10)
	margin.add_theme_constant_override("margin_left", 10)
	margin.add_theme_constant_override("margin_right", 10)
	panel.add_child(margin)
	
	var vbox := VBoxContainer.new()
	margin.add_child(vbox)
	
	# Line Thickness
	var thickness_label := Label.new()
	var current_thickness : float = target_material.get_shader_parameter("line_thickness") if target_material.get_shader_parameter("line_thickness") != null else 1.0
	thickness_label.text = "Line Thickness: " + str(current_thickness)
	vbox.add_child(thickness_label)
	var thickness_slider := HSlider.new()
	thickness_slider.min_value = 0.0
	thickness_slider.max_value = 10.0
	thickness_slider.step = 0.05
	thickness_slider.value = current_thickness
	thickness_slider.custom_minimum_size = Vector2(200, 0)
	thickness_slider.value_changed.connect(func(v: float) -> void: 
		target_material.set_shader_parameter("line_thickness", v)
		thickness_label.text = "Line Thickness: " + str(snapped(v, 0.01))
	)
	vbox.add_child(thickness_slider)
	
	var spacer1 := Control.new()
	spacer1.custom_minimum_size = Vector2(0, 10)
	vbox.add_child(spacer1)
	
	# Grid Density
	var density_label := Label.new()
	var current_density : float = target_material.get_shader_parameter("grid_density") if target_material.get_shader_parameter("grid_density") != null else 10.0
	density_label.text = "Grid Density: " + str(current_density)
	vbox.add_child(density_label)
	var density_slider := HSlider.new()
	density_slider.min_value = 1.0
	density_slider.max_value = 50.0
	density_slider.step = 0.5
	density_slider.value = current_density
	density_slider.value_changed.connect(func(v: float) -> void: 
		target_material.set_shader_parameter("grid_density", v)
		density_label.text = "Grid Density: " + str(v)
	)
	vbox.add_child(density_slider)
	
	var spacer2 := Control.new()
	spacer2.custom_minimum_size = Vector2(0, 10)
	vbox.add_child(spacer2)
	
	# Line Color
	var color_label := Label.new()
	color_label.text = "Line Color"
	vbox.add_child(color_label)
	var color_picker := ColorPickerButton.new()
	var current_color : Color = target_material.get_shader_parameter("line_color") if target_material.get_shader_parameter("line_color") != null else Color.GREEN
	color_picker.color = current_color
	color_picker.custom_minimum_size = Vector2(0, 30)
	color_picker.color_changed.connect(func(c: Color) -> void:
		target_material.set_shader_parameter("line_color", c)
	)
	vbox.add_child(color_picker)
