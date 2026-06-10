if(global.ui_status = UI_STATUS.DISKLAMER){
	draw_self()
	draw_set_font(Font1)
	draw_set_colour(c_white)
	draw_set_halign(fa_middle)
	draw_set_valign(fa_center)
	
	draw_text_ext(x,y,str[0],26,1000)
	draw_text_ext(x,y+150,str[1],26,1000)
	draw_text_ext(x,y+300,str[2],26,1000)
}