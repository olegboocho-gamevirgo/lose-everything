/// @description Вставьте описание здесь
// Вы можете записать свой код в этом редакторе


if (video_get_position() = video_get_duration() ){
	video_pause()
}
if(global.ui_status = UI_STATUS.PLAY){
//var trigers = bets_buton[bets_lvl]
	var _array	= bets_buton[bets_lvl].bets
	var start_x	= bets_buton[bets_lvl].b_x
	var start_y	= bets_buton[bets_lvl].b_y
	var _period	= bets_buton[bets_lvl].period
	var _razmerW= bets_buton[bets_lvl].razmerW
	var _razmerH= bets_buton[bets_lvl].razmerH
	Obj_arm.anim = false
	
	for(var i = 0; i < array_length(_array); i++){
		if(point_in_rectangle(mouse_x,mouse_y,
		start_x+_period*i,start_y,start_x+_razmerW+_period*i,start_y+_razmerH)){
			
			Obj_arm.anim = true
			if(mouse_check_button_pressed(mb_left)){
				set_bet(_array[i])
				image_index=i+1
				alarm[0] = 30
			}
			break;
		}
	}

}





