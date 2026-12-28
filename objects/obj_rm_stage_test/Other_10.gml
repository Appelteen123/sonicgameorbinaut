setup_stage("QUARTZ QUADRANT", 0, snd_bgm_qqz, [spr_animal_flicky, spr_animal_ricky], rm_level_select, 99);

var _fy_out = (512 - 224) / (room_height - 224);
bg_parallax("BG_Clouds", 0.1, _fy_out, -0.25, 0);
bg_parallax("BG_Trees", 0.2, _fy_out, 0, 0);
bg_parallax("BG_City", 0.35, _fy_out, 0, 0);

var _fy_cave = (640 - 224) / (room_height - 224);
bg_parallax("BG_Cave", 0.25, _fy_cave, 0, 0);

var _start_r = function() { belt_begin(1); };
var _start_l = function() { belt_begin(-1); };
var _stop = function()
{
    if event_type != ev_draw || event_number != ev_draw_normal return;
    if belt_prev != -1 shader_set(belt_prev) else shader_reset();
};

belt_prev = -1;
belt_begin = function(_dir)
{
    if event_type != ev_draw || event_number != ev_draw_normal return;
    belt_prev = shader_current();
    shader_set(sh_belt);
    shader_set_uniform_f(shader_get_uniform(sh_belt, "u_dir"), band_richting);
    shader_set_uniform_f(shader_get_uniform(sh_belt, "u_time"), obj_game.frame_counter);
};

layer_script_begin("Belt_R", method(id, _start_r));
layer_script_end("Belt_R", method(id, _stop));
layer_script_begin("Belt_L", method(id, _start_l));
layer_script_end("Belt_L", method(id, _stop));