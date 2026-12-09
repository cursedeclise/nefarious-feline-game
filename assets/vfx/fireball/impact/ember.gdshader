shader_type spatial;

uniform sampler2D mask_sampler : filter_linear, repeat_disable;
uniform vec3 tint_color : source_color = vec3(0.0, 1.0, 0.0);
varying vec4 custom;

void vertex() {
	custom = INSTANCE_CUSTOM;
}

void fragment() {
	ALBEDO = COLOR.rgb*tint_color;
	EMISSION = COLOR.rgb*tint_color * 1.2;
	ALPHA = texture(mask_sampler, UV).x * COLOR.a;
}
