shader_type spatial;

uniform vec3 color: source_color;
uniform float roughness: hint_range(0.0, 1.0, 0.1);
uniform sampler2D normal_map: repeat_enable, filter_linear;
uniform sampler2D normal_map2: repeat_enable, filter_linear;


uniform vec2 direction1 = vec2(1.0, 0.0);
uniform vec2 direction2 = vec2(0.0, 1.0);

uniform float scroll_speed1: hint_range(0.0, 1.0, 0.01);
uniform float scroll_speed2: hint_range(1.0, 1.0, 0.01);


void fragment() {
	vec2 offset = vec2(TIME*scroll_speed1*direction1);
	vec3 normal_color = texture(normal_map, UV+offset).rgb;
	
	vec2 offset2 = vec2(TIME*scroll_speed2*direction2);
	vec3 normal_color2 = texture(normal_map2, UV+offset2).rgb;
	
	vec3 final_normal = mix(normal_color, normal_color2, 0.5);
	
	NORMAL = final_normal;
	ALBEDO = color;
	ROUGHNESS = roughness;
}