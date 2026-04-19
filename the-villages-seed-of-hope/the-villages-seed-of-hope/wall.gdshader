shader_type spatial;

uniform float time_scale : hint_range(0.0, 10.0) = 1.0;
uniform float wave_strength : hint_range(0.0, 1.0) = 0.1;
uniform vec3 base_color : source_color = vec3(0.3, 0.6, 1.0);

void fragment() {
	vec2 uv = UV;

	// Gelombang UV
	uv.y += sin(uv.x * 20.0 + TIME * time_scale) * wave_strength;
	uv.x += cos(uv.y * 25.0 + TIME * time_scale * 1.2) * wave_strength;

	// RGB offset
	float r = texture(TEXTURE, uv + vec2(0.01, 0.0)).r;
	float g = texture(TEXTURE, uv).g;
	float b = texture(TEXTURE, uv - vec2(0.01, 0.0)).b;

	ALBEDO = base_color * vec3(r, g, b);
	METALLIC = 0.8;
	ROUGHNESS = 0.1;
}
