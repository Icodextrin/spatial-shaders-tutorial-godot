extends Node3D

@onready var sphere = $RandomAlbedo

func _process(_delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("change_color"):
		var sphere_material: ShaderMaterial = sphere.get_active_material(0)
		sphere_material.set_shader_parameter("sphere_color", Vector3(randf(), randf(), randf()))
