shader_type spatial;
render_mode cull_back, blend_mix;

uniform vec4 water_color : source_color = vec4(0.0, 0.5, 0.8, 1.0);
uniform vec4 foam_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);

uniform float wave_speed = 1.0;
uniform float wave_strength = 0.2;
uniform float wave_scale = 1.0;

uniform float fresnel_power = 5.0;
uniform float fresnel_strength = 0.2;
uniform float foam_threshold = 0.15; // lower = more foam

// We'll pass wave height from vertex to fragment
varying float wave_value;

void vertex() {
    float time = TIME * wave_speed;
    vec3 pos = VERTEX;

    float wave = sin(pos.x * wave_scale + time)
               + cos(pos.z * wave_scale + time)
               + sin((pos.x + pos.z) * wave_scale * 0.5 + time * 1.5);

    pos.y += wave * wave_strength;

    // Store wave amount for foam
    wave_value = abs(wave);

    VERTEX = pos;
}

void fragment() {
    // --- Fresnel Reflection ---
    float fresnel = pow(1.0 - dot(NORMAL, VIEW), fresnel_power);
    fresnel = clamp(fresnel * fresnel_strength, 0.0, 1.0);

    vec3 base_color = water_color.rgb + fresnel;
    base_color = clamp(base_color, 0.0, 1.0);

    // --- Foam Effect ---
    float foam = smoothstep(foam_threshold, foam_threshold + 0.1, wave_value);
    vec3 final_color = mix(base_color, foam_color.rgb, foam);

    ALBEDO = final_color;
    ALPHA = water_color.a;
}
