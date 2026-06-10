if(global.ui_status = UI_STATUS.MESSAGE){
	if (point_in_rectangle(mouse_x,mouse_y,425,500,590,580 )){
		Obj_arm.anim=true
		if(mouse_check_button_pressed(mb_left)){
			
		audio_play_sound(sng_click,4,false)
			
			
			switch(answer){
				case 0:
				answer_message()
				if(Obj_Panel.etap = 3){
					answer++
				}else{
					answer+=2	
				}
				break
				
				case 1:
				answer++
					second_massegae()
				break;
				
				case 2:
					off_message()
					answer =0
				break;
			}
		}
		//	if(answer = 1){
		//			
		//	}else{
		//		if(answer=2){
		//			off_message()
		//			answer =0
		//		}
		//	}
		//}
			
	}else{
		
		Obj_arm.anim=false
	}
}