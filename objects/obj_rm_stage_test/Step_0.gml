event_inherited();

// Lopende banden
var _map_r = layer_tilemap_get_id("Conveyor_R");
var _map_l = layer_tilemap_get_id("Conveyor_L");

FOR_EACH_PLAYER
{
    var _player = player_get(_p);
    if _player == noone continue;

    if _player.is_grounded
    {
        var _op_band = false;

        for (var _o = -12; _o <= 20; _o += 8)
        {
            var _cy = _player.y + _player.radius_y + _o;

            if tilemap_get_at_pixel(_map_r, _player.x, _cy) > 0
            || tilemap_get_at_pixel(_map_l, _player.x, _cy) > 0
            {
                _op_band = true;
            }
        }

        if _op_band
        {
            _player.x += 2 * band_richting;
        }
    }
}

layer_set_visible("Conveyor_R", false);
layer_set_visible("Conveyor_L", false);

// Achtergrond wisselen
layer_set_visible("BG_Cave", !buiten);
layer_set_visible("BG_Clouds", buiten);
layer_set_visible("BG_Trees", buiten);
layer_set_visible("BG_City", buiten);