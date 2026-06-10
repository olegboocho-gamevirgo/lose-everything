
spr_buton =  Spr_button_info
spr_back = Spr_button_info_1
back_spr = Spr_button_beck
back_spr2 = Spr_button_beck_1
horved_color = $18194C
part_sys = noone
enum EFFECT{old_film,fractal_noise,filter_whitenoise,clear,filter_heathaze}
enum LANGUAGE { 
	NONE,
	ENGLISH,
	UKRANIAN,
	RUSSIAN
}

//язык по умолчанию
global.language  = LANGUAGE.ENGLISH
//файл с переводом
global.translate_grid = csv_load_ext("loc_base.csv", true, ";");

function start_menu(){
	
	
	audio_play_sound(sng_page,4,false)
	global.ui_status = UI_STATUS.MENU
	set_buttons();
}

function set_buttons(){
	
	buttons = [
	fun_button_create("Burger and fries", set_language,LANGUAGE.ENGLISH, "(English)"),
	fun_button_create("Борщ та сало",set_language,LANGUAGE.UKRANIAN,"(Українська)"),
	fun_button_create("Водка и одиночество",set_language,LANGUAGE.RUSSIAN, "(русский)")
	
	]
	
	buttons2 = [
	fun_button_create(get_translate(global.translate_grid, "Raise"),				Obj_Panel.up_bet),
	fun_button_create(get_translate(global.translate_grid, "Lower"),				Obj_Panel.down_bet),
	fun_button_create(get_translate(global.translate_grid, "Hit the musicians"),	Obj_Panel.stop_music),
	fun_button_create(get_translate(global.translate_grid, "Old fashioned"),		set_efect,EFFECT.old_film),
	fun_button_create(get_translate(global.translate_grid, "Coffee"),	set_efect,EFFECT.fractal_noise),
	fun_button_create(get_translate(global.translate_grid, "Hirosima"),				set_efect,EFFECT.filter_whitenoise),
	fun_button_create(get_translate(global.translate_grid, "Green Fairy"),			set_efect,EFFECT.filter_heathaze),
	fun_button_create(get_translate(global.translate_grid, "White Honey"),			set_efect,EFFECT.clear)
	
	]
		
}

function set_language(_leg){
	
	global.language  = _leg
	
	audio_play_sound(sng_menu,4,false)

	Obj_menu.set_buttons()

}


function set_efect(eff){
	
	layer_clear_fx("Effect");
	layer_clear_fx("Effect_1");
	layer_clear_fx("Effect_2");
	
	audio_play_sound(sng_drink,4,false)
	
	if(Obj_menu.part_sys != noone){
		if(part_system_exists(Obj_menu.part_sys)){
			part_system_destroy(Obj_menu.part_sys)
		}
	}
	
	var fx  =noone
	var fx1  =noone
	var fx2  =noone
	switch(eff){
		case EFFECT.old_film:
			fx  = fx_create("_filter_old_film");
			fx_set_parameter(fx, "g_OldFilmFlickerIntensity",0.05)
			fx_set_parameter(fx, "g_OldFilmFlickerSpeed",2)
			fx_set_parameter(fx, "g_OldFilmJitterIntensity",2)
			fx_set_parameter(fx, "g_OldFilmSaturation",0.5)
			fx_set_parameter(fx, "g_OldFilmSpeckIntensity",0.2)
			fx_set_parameter(fx, "g_OldFilmBarScale",8)
			fx_set_parameter(fx, "g_OldFilmBarSpeed",2)
			fx_set_parameter(fx, "g_OldFilmBarFrequency",70)
			fx_set_parameter(fx, "g_OldFilmRingScale",1)
			fx_set_parameter(fx, "g_OldFilmRingSharpness",150)
			fx_set_parameter(fx, "g_OldFilmRingIntensity",0.5)
			layer_set_fx("Effect", fx);
		break;
		
		
		case EFFECT.fractal_noise:
			
			fx = fx_create("_filter_fractal_noise");
			fx_set_parameter(fx, "g_FractalNoiseScale",133)
			fx_set_parameter(fx, "g_FractalNoisePersistence",0.225)
			fx_set_parameter(fx, "g_FractalNoiseSpeed",0.55)
			layer_set_fx("Effect", fx);
			
			
			Obj_menu.part_sys = part_system_create(ParticleSystem1);
			part_system_position(Obj_menu.part_sys, room_width/2, room_height);
			
		break;
		//_filter_heathaze
		
		case EFFECT.filter_heathaze:
			
			fx = fx_create("_filter_heathaze");
			fx_set_parameter(fx, "g_Distort1Speed ",0.01)
			fx_set_parameter(fx, "g_Distort2Speed",0.025)
			fx_set_parameter(fx, "g_Distort1Scale",[13,10])
			fx_set_parameter(fx, "g_Distort2Scale",[33,10])
			fx_set_parameter(fx, "g_Distort1Amount",1)
			fx_set_parameter(fx, "g_Distort2Amount",2)
			layer_set_fx("Effect", fx);
			
			fx2 = fx_create("_filter_colourise");
			fx_set_parameter(fx2, "g_Intensity",0.35)
			fx_set_parameter(fx2, "g_TintCol",[0,0.9,0.3,1])
			layer_set_fx("Effect_2", fx2);
			//g_Intensity (Real)
			//g_TintCol (Array)
		break;
		
		case EFFECT.filter_whitenoise:
			fx = fx_create("_filter_whitenoise");
			fx_set_parameter(fx, "g_WhiteNoiseIntensity",0.15)
			fx_set_parameter(fx, "g_WhiteNoiseAnimation",0.225)
			layer_set_fx("Effect", fx);
			
			fx1 = fx_create("_effect_windblown_particles");
			fx_set_parameter(fx1, "param_sprite",Spr_herasima)
			fx_set_parameter(fx1, "param_num_particles",30)
			fx_set_parameter(fx1, "param_blower_speed_min",0.075)
			fx_set_parameter(fx1, "param_blower_speed_max",0.25)
			fx_set_parameter(fx1, "param_blower_rot_speed_min",-100)
			fx_set_parameter(fx1, "param_blower_rot_speed_max",100)
			fx_set_parameter(fx1, "param_blower_force_min",3)
			fx_set_parameter(fx1, "param_blower_force_max",10)

			layer_set_fx("Effect_1", fx1);
			
			fx2 = fx_create("_filter_contrast");
			var _params = fx_get_parameters(fx2);
			fx_set_parameter(fx2, "g_ContrastIntensity",0.95)
			fx_set_parameter(fx2, "g_ContrastBrightness",1.115)
			layer_set_fx("Effect_2", fx2);
		break
		
	}
}

