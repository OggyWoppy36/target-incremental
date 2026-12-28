shader_type spatial;

uniform float grid_size = 2.0;
uniform float line_width = 0.025;

uniform vec3 line_color : source_color = vec3(0.05,0.09,0.4);
uniform vec3 bg_color : source_color = vec3(0.6,0.6,0.6);

varying vec3 world_pos;
varying vec3 world_normal;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	world_normal = NORMAL;
}

void fragment() {
	vec2 cell = fract(world_pos.xz / grid_size + line_width*0.5);
	if (world_normal.y > 0.5 && (cell.x < line_width || cell.y < line_width)) {
		ALBEDO = line_color;
	} else {
		ALBEDO = bg_color;
	}
}
