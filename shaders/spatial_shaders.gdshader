shader_type spatial;

uniform vec3 sphere_color: source_color = vec3(1.0);

void fragment() {
	vec3 new_color = vec3(1.0, 0.0, 0.0);
	ALBEDO = sphere_color;
	ALPHA = 1.0;
}
