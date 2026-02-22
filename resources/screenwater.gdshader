shader_type canvas_item;

uniform float time : hint_range(0.0, 10.0);
uniform float wave_strength = 10.0;
uniform float distortion_scale = 0.02;
uniform vec4 tint_color : source_color = vec4(0.0, 0.4, 0.8, 0.2);

void fragment() {
	// Wavey distortion
	vec2 uv = UV;
	uv.y += sin(UV.x * wave_strength + TIME * 2.0) * distortion_scale;
	uv.x += cos(UV.y * wave_strength + TIME * 1.5) * distortion_scale;

	// Apply tint color (blue-ish transparent)
	COLOR = tint_color;
}
