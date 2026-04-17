// NOTE: Shader automatically converted from Godot Engine 4.6.2.stable's StandardMaterial3D.

shader_type spatial;
render_mode diffuse_lambert_wrap;

uniform vec3 color: source_color;

void vertex() {
	//VERTEX += vec3(0.0, sin(TIME)*0.2, 0.0);
	//VERTEX *= (sin(TIME)+1.0) * 0.5;
	VERTEX.x += sin(TIME*5.0 + VERTEX.y * 10.0)*0.02;
}

void fragment() {
	ALBEDO = color;
}