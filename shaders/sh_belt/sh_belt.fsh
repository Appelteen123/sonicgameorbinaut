varying vec2 v_uv;
varying vec4 v_col;
varying float v_x;
uniform float u_dir;
uniform float u_time;

bool is_col(vec3 c, float r, float g, float b)
{
    return distance(c * 255.0, vec3(r, g, b)) < 14.0;
}

void main()
{
    vec4 c = texture2D(gm_BaseTexture, v_uv);

    if (is_col(c.rgb, 211.0, 249.0, 188.0) || is_col(c.rgb, 32.0, 172.0, 74.0) || is_col(c.rgb, 20.0, 107.0, 47.0))
    {
        float k = mod(floor((v_x - u_dir * u_time * 0.5) / 2.0), 3.0);

        if (u_dir > 0.0)
        {
            c.rgb = k < 0.5 ? vec3(0.57, 0.71, 1.0) : (k < 1.5 ? vec3(0.28, 0.43, 0.85) : vec3(0.14, 0.14, 0.57));
        }
        else
        {
            c.rgb = k < 0.5 ? vec3(1.0, 0.95, 0.25) : (k < 1.5 ? vec3(0.93, 0.53, 0.27) : vec3(0.53, 0.13, 0.13));
        }
    }

    gl_FragColor = c * v_col;
}