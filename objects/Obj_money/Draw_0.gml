/// @description Вставьте описание здесь
// Вы можете записать свой код в этом редакторе

draw_self()

draw_set_font(Font1)
draw_set_valign(fa_center)
draw_set_halign(fa_left)
var wh = #E3F6F2
var re = #711A13
draw_text_color(x,y,"$"+string(Obj_Panel.count),wh,wh,wh,wh,1)
draw_text_color(x+80,y,"BET:"+string(Obj_Panel.bet),re,re,re,re,1)









