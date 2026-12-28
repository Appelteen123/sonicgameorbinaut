var _player = player_get(0);
if _player == noone return;

var _raakt = rectangle_in_rectangle(
    _player.x - _player.radius_x, _player.y - _player.radius_y,
    _player.x + _player.radius_x, _player.y + _player.radius_y,
    bbox_left, bbox_top, bbox_right, bbox_bottom) > 0;

if _raakt && !aangeraakt
{
    obj_rm_stage_test.band_richting *= -1;
}
aangeraakt = _raakt;

var _doel = obj_rm_stage_test.band_richting > 0 ? 3 : 0;

if image_index != _doel && ++timer >= 4
{
    image_index += sign(_doel - image_index);
    timer = 0;
}