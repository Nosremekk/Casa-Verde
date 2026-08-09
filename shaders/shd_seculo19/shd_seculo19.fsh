varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_time; 
uniform float u_tensao; 

float rand(vec2 co)
{
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}

void main()
{
    vec4 col = texture2D(gm_BaseTexture, v_vTexcoord);

    float contrast = 1.3 + (u_tensao * 0.3); 
    col.rgb = (col.rgb - 0.5) * contrast + 0.5;

    float gray = dot(col.rgb, vec3(0.299, 0.587, 0.114));
    vec3 sepia = vec3(gray * 1.15, gray * 0.90, gray * 0.70); 
    
    vec3 cor_final = mix(col.rgb, sepia, 0.75 + (u_tensao * 0.20)); 

    float dist = distance(v_vTexcoord, vec2(0.5, 0.5));
    float vignette = smoothstep(0.80 - (u_tensao * 0.25), 0.35 - (u_tensao * 0.15), dist);

    float noise = (rand(v_vTexcoord + u_time) - 0.5) * (0.15 + (u_tensao * 0.10)); 

    gl_FragColor = v_vColour * vec4((cor_final + noise) * vignette, col.a);
}