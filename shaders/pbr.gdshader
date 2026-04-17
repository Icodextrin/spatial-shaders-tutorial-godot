shader_type spatial;
//render_mode diffuse_toon, specular_toon;

uniform float roughness: hint_range(0.0, 1.0, 0.1);
uniform float metallic: hint_range(0.0, 1.0, 0.1);
uniform vec3 color: source_color;

void fragment() {
	ROUGHNESS = roughness;
	METALLIC = metallic;
	ALBEDO = color;
}
