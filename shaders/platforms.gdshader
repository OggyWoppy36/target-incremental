shader_type spatial;

uniform float cell_size = 3.0;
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
	vec2 grid_pos;
	
	if (world_normal.y > 0.5) {
		grid_pos = world_pos.xz; // Top and bottom faces
	} else if (world_normal.z > 0.5) {
		grid_pos = world_pos.xy; // Front and back faces
	} else {
		grid_pos = world_pos.zy; // Left and right faces
	}
	
	vec2 cell = fract(grid_pos / cell_size + line_width*0.5);
	
	if (cell.x < line_width || cell.y < line_width) {
		ALBEDO = line_color;
	} else {
		ALBEDO = bg_color;
	}
}
