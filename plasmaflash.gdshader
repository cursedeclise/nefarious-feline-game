shader_type spatial;
render_mode shadows_disabled, depth_test_disabled;

uniform sampler2D mask_sampler : filter_linear, source_color, repeat_disable;
uniform float offset;
uniform vec3 color : source_color;
uniform vec3 tint_color : source_color = vec3(0.0, 1.0, 0.0);
uniform float intensity;

void vertex() {
	MODELVIEW_MATRIX = VIEW_MATRIX * mat4(INV_VIEW_MATRIX[0], INV_VIEW_MATRIX[1], INV_VIEW_MATRIX[2], MODEL_MATRIX[3]);
	MODELVIEW_MATRIX = MODELVIEW_MATRIX * mat4(vec4(length(MODEL_MATRIX[0].xyz), 0.0, 0.0, 0.0), vec4(0.0, length(MODEL_MATRIX[1].xyz), 0.0, 0.0), vec4(0.0, 0.0, length(MODEL_MATRIX[2].xyz), 0.0), vec4(0.0, 0.0, 0.0, 1.0));
	MODELVIEW_NORMAL_MATRIX = mat3(MODELVIEW_MATRIX);
}

void fragment() {
	vec2 mask = texture(mask_sampler, UV).xy;
	ALPHA = mask.x * clamp(sin(mask.y + offset * PI), 0.0, 1.0) + (mask.y * intensity * 0.05);
	ALBEDO = color*tint_color;
	EMISSION = ALBEDO * intensity;
}