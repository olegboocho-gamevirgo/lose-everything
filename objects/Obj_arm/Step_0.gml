/// @description Вставьте описание здесь
// Вы можете записать свой код в этом редакторе
//window_set_cursor(cr_none)
x = mouse_x
y = mouse_y
//if (global.ui_status = UI_STATUS.PLAY){
//	if(collision_point(x,y,Obj_triger,true,true)){
//		anim = true
//	}else{
//		anim = false
//	}
//}else{
//	anim = false
//}

if(anim){
		ind += 0.2
	}else{
		ind -= 0.2
	}
	
	
ind = clamp(ind,0,3)
image_index = floor(ind)
	

if (global.ui_status = UI_STATUS.PLAY){
		
	image_xscale=0.45
	image_yscale=0.45
		
}else{
	
	image_xscale=0.6
	image_yscale=0.6
	
}
