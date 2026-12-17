shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;

uniform vec3 color : source_color = vec3(0.5, 0.0, 0.0);
uniform float size : hint_range(0.0, 1.0) = 0.2;
uniform float bloodDetail : hint_range(1.0, 30.0) = 10.0;
uniform vec3 shift = vec3(0.01, 0.01, 0.01);
uniform float pulseStrength : hint_range(0.0, 1.0) = 0.01;
uniform float pulseInterval = 10.0;


const vec2 center = vec2(0.5, 0.5);


// https://godotshaders.com/snippet/2d-noise/

vec2 random(vec2 uv){
	uv = vec2(dot(uv, vec2(127.1,311.7)),
			  dot(uv, vec2(269.5,183.3)));
	return -1.0 + 2.0 * fract(sin(uv) * 43758.5453123);
}

float noise(vec2 uv) {
	vec2 uv_index = floor(uv);
	vec2 uv_fract = fract(uv);

	vec2 blur = smoothstep(0.0, 1.0, uv_fract);

	return mix( mix( dot( random(uv_index + vec2(0.0,0.0) ), uv_fract - vec2(0.0,0.0) ),
					 dot( random(uv_index + vec2(1.0,0.0) ), uv_fract - vec2(1.0,0.0) ), blur.x),
				mix( dot( random(uv_index + vec2(0.0,1.0) ), uv_fract - vec2(0.0,1.0) ),
					 dot( random(uv_index + vec2(1.0,1.0) ), uv_fract - vec2(1.0,1.0) ), blur.x), blur.y) + 0.5;
}


// Calculates color based on screen center

void fragment() {
	if (size == 0.0) {
		COLOR = vec4(0.0);
	} else {
		vec2 difference = UV - center;
		float distToCenter = sqrt(difference.x * difference.x + difference.y * difference.y);
		float dist = clamp(size * (size / 8.0 + distToCenter), 0.0, 1.0) - sin(TIME * pulseInterval) * pulseStrength;
		float noise = noise(UV * bloodDetail);

		COLOR = vec4(clamp(color + shift * noise, vec3(0.0, 0.0, 0.0), vec3(1.0, 1.0, 1.0)), clamp(dist * (1.0 + noise), 0.0, 1.0));
	}
}
