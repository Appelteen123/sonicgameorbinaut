var _player = player_get(0);

if _player != noone && point_in_rectangle(_player.x, _player.y, bbox_left, bbox_top, bbox_right, bbox_bottom)
{
    with obj_rm_stage_test
    {
        buiten = other.iv_buiten;
    }
}