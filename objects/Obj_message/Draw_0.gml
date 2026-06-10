/// @description Вставьте описание здесь
// Вы можете записать свой код в этом редакторе
if(global.ui_status = UI_STATUS.MESSAGE){
	draw_self()
	draw_set_font(Font1)
	draw_set_halign(fa_middle)
	draw_set_valign(fa_top)
	draw_set_colour(c_white)
	draw_text_ext(x,y,message_num,24,150)
	
	draw_sprite_ext(Spr_button,0,x,y+270,1.5,1.5,0,c_white,1)
	draw_set_valign(fa_center)
	draw_text(x,y+270,get_translate(global.translate_grid,"Yes") )

}












