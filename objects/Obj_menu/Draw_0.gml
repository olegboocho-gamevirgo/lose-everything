
	if (global.ui_status = UI_STATUS.MENU){
		draw_self()
		draw_set_font(Font_menu_2)
		draw_set_halign(fa_middle)
		draw_set_valign(fa_center)
		draw_set_colour(c_black)
		
		draw_text(x-200,y-440,get_translate(global.translate_grid,"Snacks"))
		draw_set_font(Font2)
		draw_text(x-200,y-410,get_translate(global.translate_grid,"Snacks2"))
		
		fun_button_draw(buttons,spr_buton,back_spr,x-200,y-300)
		
		draw_set_colour(c_black)
		draw_set_font(Font_menu_2)
		draw_text(x+200,y-440,get_translate(global.translate_grid,"cocktails"))
		fun_button_draw(buttons2,spr_back,back_spr2,x+200,y-250)
		
	}