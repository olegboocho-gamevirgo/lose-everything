/// @description Вставьте описание здесь
// Вы можете записать свой код в этом редакторе

message_num = 0
answer = 0
function view_message(){
	message_num = get_translate(global.translate_grid,Obj_Panel.etap) 
}

function off_message(){
	Obj_Panel.next_etap()
}

function answer_message(){
	
	message_num = get_translate(global.translate_grid, "answer")
	+" "+string(Obj_Panel.get_predel())
	
}	

function second_massegae(){
	message_num = get_translate(global.translate_grid, "answer2")
}


