shader_type spatial;

uniform vec3 base_color : source_color = vec3(1.0, 1.0, 1.0);
uniform vec3 ring_color : source_color = vec3(1.0,0.1,0.1);
uniform vec3 edge_color : source_color = vec3(0.3, 0.015, 0.07);

varying vec3 local_pos;
varying vec3 local_normal;

void vertex() {
	// Pass local mesh coordinates and normals to fragment()
	local_pos = VERTEX;
	local_normal = NORMAL;
}

void fragment() {
	float radius = sqrt(local_pos.x*local_pos.x+local_pos.z*local_pos.z);
	
	bool is_red = false;
	if (0.225 < radius && radius < 0.475 || radius > 0.75) {
		
		is_red = true;
	}
	ALBEDO = (is_red) ? ring_color : base_color;
	ROUGHNESS = 0.8;
	
	if (local_normal.x != 0.0) {
		ALBEDO = edge_color;
	}
}
