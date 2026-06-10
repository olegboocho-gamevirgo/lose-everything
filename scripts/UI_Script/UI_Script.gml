// Ресурсы скриптов были изменены для версии 2.3.0, подробности см. по адресу
// https://help.yoyogames.com/hc/en-us/articles/360005277377

//enum  BUTTON_STYLE{ HAUSE, VINIL, TEXT}




function fun_button_create(_text, _callback, _param = noone, _head = "", _scale_x = 1) {
   var btn = {
		b_head:		_head,
        b_text:		_text,
        hovered:	false,
        callback:	_callback,
		param :		_param,
		up_or_dawn:	noone,
		writing:  false,
		add_x: 0,
		scale_x: _scale_x 
    };
    return btn;
}

function fun_free_button_create(_text, _callback, _x, _y, _param = noone, _head = "", _scale_x = 1) {
   var btn = {
		b_head:		_head,
        b_text:		_text,
        hovered:	false,
        callback:	_callback,
		param :		_param,
		up_or_dawn:	noone,
		writing:	false,
		add_x:		0,
		scale_x:	_scale_x,
		b_x :		_x,
		b_y :		_y
    };
    return btn;
}

function fun_button_write(buttons){
	for (var i = 0; i < array_length(buttons); i++) {
		var button = buttons[i]
		
		if (button.writing){
			button.b_text = keyboard_string
			return { _text: button.b_text, ind: i}
		}
	}
}

function fun_button_set_writing(){
	
	for (var j = 0; j < argument_count; j++) {
        var buttons = argument[j];
		for (var i = 0; i < array_length(buttons); i++) {
			var button = buttons[i]
			
			if (button.hovered){
				button.writing  = true
				keyboard_string = button.b_text
			}else{
				button.writing = false
			}
		}
	}
}

function fun_button_press(buttons){
	
	for (var i = 0; i < array_length(buttons); i++) {
		var button = buttons[i]
		
		if (button.hovered){
			button.callback(button.param,button.up_or_dawn)
		}
	}
	
}

function fun_button_update(buttons,_buton_spr,_back_spr, _X=0, _Y=0, _wheel = 0) {
	Obj_arm.anim = false
	var _YY = _Y+_wheel
	
	var w  = (sprite_get_width(_buton_spr)/2)
	var h  = (sprite_get_height(_buton_spr)/2)
	
	for(var i = 0 ; i < array_length(buttons); i++){
		//show_debug_message(buttons[i]);
		if(!variable_struct_exists(buttons[i],"b_x")){
			buttons[i].hovered = point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
			_X - w + buttons[i].add_x, _YY +fun_calculate_Y(array_length(buttons),i,_back_spr) - h, _X + w + buttons[i].add_x, _YY+fun_calculate_Y(array_length(buttons),i,_back_spr) +h);
		}else{
			buttons[i].hovered = point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
			buttons[i].b_x - w + buttons[i].add_x, buttons[i].b_y+_wheel- h, buttons[i].b_x + w + buttons[i].add_x, buttons[i].b_y+_wheel +h);
			_X = buttons[i].b_x
		}
		
		if(buttons[i].hovered ){
			Obj_arm.anim = true		
			if(device_mouse_x_to_gui(0)<_X){
				buttons[i].up_or_dawn = false  //Уменьшение
			}else{
				buttons[i].up_or_dawn = true // увелечение
			}
			
		}
	}
}



function fun_button_draw(buttons,_buton_spr,_back_spr, _X=0, _Y=0, _wheel = 0) {
	
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);

	for(var i = 0 ; i < array_length(buttons); i++){
		
		var frame =	buttons[i].hovered ? 1 : 0;
		
		
		if(!variable_struct_exists(buttons[i],"b_x")){
			var addY = _Y+fun_calculate_Y(array_length(buttons),i,_back_spr)+ _wheel
			draw_sprite(_buton_spr, frame, _X+buttons[i].add_x, addY);
			
			
			var coll =	c_black
			
			if(frame = 1){
				coll = horved_color 
			}
		
			draw_set_color(coll);
			draw_set_font(Font_menu)
			draw_text(_X, addY, buttons[i].b_text);
			draw_set_font(Font2)
			draw_text(_X, addY+36, buttons[i].b_head);
		}else{
			draw_sprite(_buton_spr, frame, buttons[i].b_x, buttons[i].b_y);
			
			
			var coll =	c_black
			
			if(frame = 1){
				coll = horved_color 
			}
		
			draw_set_color(coll);
			draw_set_font(Font_menu)
			draw_text(buttons[i].b_x, buttons[i].b_y, buttons[i].b_text);
			draw_set_font(Font1)
			draw_text(buttons[i].b_x, buttons[i].b_y-24, buttons[i].b_head);
		}
		
	}
}

function fun_calculate_Y(var_caunt, var_num, spr_back){
	var spr_height =  sprite_get_height(spr_back) 
	
	var centr = (var_caunt / 2) - 0.5
	
	var pos = (var_num - centr)*spr_height  

	
	return  pos
}