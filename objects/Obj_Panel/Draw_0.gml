/// @description Вставьте описание здесь
// Вы можете записать свой код в этом редакторе


var _data = video_draw();
var _status = _data[0];
var _video_status = video_get_status();

if (_status == 0 && _video_status == video_status_playing)
{
    var _surface = _data[1];

    draw_surface_stretched(_surface, 2, 0,room_width-4,room_height);
}


draw_self()

draw_set_font(Font3)
draw_set_halign(fa_middle)
draw_set_valign(fa_center)
draw_set_colour(#452C15)
	











