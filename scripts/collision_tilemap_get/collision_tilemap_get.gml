/// @self
/// @description									Locates the collision tilemap at the given position by checking the secondary collision layer first and falling back to a main collision layer when needed.
/// @param {Real} _x                                The x-coordinate of the position.
/// @param {Real} _y                                The y-coordinate of the position.
/// @param {Enum.COLLISION_LAYER} _secondary_layer	The secondary collision layer to use when the main layer has no tile at the given position.
/// @returns {Id.TileMapElement}
function collision_tilemap_get(_x, _y, _secondary_layer)
{
	var _loop_path_layer = -1;

	if _secondary_layer == COLLISION_LAYER.PATH_A
	{
		_loop_path_layer = "Collision_Loop_A";
	}
	else if _secondary_layer == COLLISION_LAYER.PATH_B
	{
		_loop_path_layer = "Collision_Loop_B";
	}

	if _loop_path_layer != -1 && layer_exists(_loop_path_layer)
	{
		var _loop_path_map = layer_tilemap_get_id(_loop_path_layer);
		var _loop_path_tile = tilemap_get_at_pixel(_loop_path_map, _x, _y);

		if !_tile_is_empty(_loop_path_map, _loop_path_tile)
		{
			return _loop_path_map;
		}
	}

	if layer_exists("Collision_Loop_Main")
	{
		var _loop_main_map = layer_tilemap_get_id("Collision_Loop_Main");
		var _loop_main_tile = tilemap_get_at_pixel(_loop_main_map, _x, _y);

		// Nonzero transparent tiles mark cells where the loop replaces base collision.
		if tile_get_index(_loop_main_tile) > 0
		{
			return _loop_main_map;
		}
	}

	var _tilemap = obj_game.tilemaps[_secondary_layer];
	
	if _tilemap == -1 || _tile_is_empty(_tilemap, tilemap_get_at_pixel(_tilemap, _x, _y))
	{
	    _tilemap = obj_game.tilemaps[COLLISION_LAYER.MAIN];
	}
	
	return _tilemap;
}

/// @self collision_tilemap_get
function _tile_is_empty(_tilemap, _tile)
{
	var _index = tile_get_index(_tile);
	
	if _index <= 0
	{
		return true;
	}
	
	return global.empty_tiles[? tilemap_get_tileset(_tilemap)][? _index] ? true : false;
}