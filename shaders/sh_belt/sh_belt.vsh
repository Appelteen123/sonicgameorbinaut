attribute vec3 in_Position;
attribute vec4 in_Colour;
attribute vec2 in_TextureCoord;
varying vec2 v_uv;
varying vec4 v_col;
varying float v_x;

void main()
{
    vec4 pos = vec4(in_Position, 1.0);
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * pos;
    v_x = (gm_Matrices[MATRIX_WORLD] * pos).x;
    v_col = in_Colour;
    v_uv = in_TextureCoord;
}