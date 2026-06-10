
/// @description Вставьте описание здесь
// Вы можете записать свой код в этом редакторе
enum UI_STATUS{PLAY,MESSAGE,MENU,DISKLAMER}


global.ui_status = UI_STATUS.DISKLAMER
count = 1000
bet = 0
rolling = false
rez = array_create(3,0)
predel = 0
etap = 1
no_many= false
min_bet = 5
bets_lvl = 0
music = true

sprites = [Spr_Slot_machin3_1,Spr_Slot_machin3_2,Spr_Slot_machin3_3]
bets_buton=[{bets: [5,10,25,50,100,250],b_x: 460, b_y: 560, period: 64, razmerW: 40, razmerH: 40},
			{bets:[500,1000,5000,10000],b_x: 450, b_y: 564, period: 100, razmerW: 80, razmerH: 40},
			{bets:[10000,50000,100000],b_x: 450, b_y: 564, period: 130, razmerW: 110, razmerH: 40}]
debt = [0,-1000,-2000,-5000,-10000,-20000,-50000,-55000,-65000,
		-70000,-100000,	-150000,-200000,-350000,-500000,-1000000,-1000010]
		
function start_music(){
	//show_debug_message("music OK")
	jazz = audio_play_sound(JUSTJAZ,1,true,0.5)
	clow = audio_play_sound(sng_clow,1,true,0.1)
	video_open("output2.mp4");
	alarm[2]=10
}

for(var i = 0; i < instance_number(Obj_result); i++){
	truck[i] = instance_find(Obj_result,i)
	truck[i].image_alpha =0
}

function set_win(){
	
	audio_resume_sound(clow)
	
	rolling = false
	if(rez[0] = rez[1] && rez[0] = rez[2] ){
		switch (rez[0]){
			
			case 0: count += bet*10 break
			case 1: count += bet*25 break
			case 2: count += bet*50 break
			case 3: count += bet*100 break
			
		}
		
	}
	if(count<predel+min_bet){
		no_many = true
		
		audio_play_sound(sng_notification,4,false)
		global.ui_status = UI_STATUS.MESSAGE
		Obj_message.view_message()
	}
}

function set_bet(stav){
audio_play_sound(sng_click,4,false)
	
bet = stav
}

function start_roll(){

	
	if(count-bet >= predel  && !no_many){
		if(bet > 0 && !rolling){
		audio_pause_sound(clow)
		randomize()
		rolling = true
		for(var i = 0; i < array_length(truck); i++){truck[i].image_alpha =0}
		
		video_open("output2.mp4");
		//alarm[2] = 10
		 alarm[1] = 220
		count -= bet
		rez = array_create(3,0)
		rez[0] = irandom(3)
		rez[1] = irandom(3)	
		rez[2] = irandom(3)	
		
		num =0
		
		}
	}
	
}


function next_etap(){
	
	global.ui_status = UI_STATUS.PLAY
	predel = get_predel()
	etap++
	no_many = false
	
}

function get_predel(){
	return debt[etap]
}

function up_bet(){
	audio_play_sound(sng_drink,4,false)
	bets_lvl++
	bets_lvl = clamp(bets_lvl,0,2)
	sprite_index = sprites[bets_lvl]
}
	
function down_bet(){
	audio_play_sound(sng_drink,4,false)
	bets_lvl--
	bets_lvl = clamp(bets_lvl,0,2)
	sprite_index = sprites[bets_lvl]
}

function stop_music(){
	music = !music
	if(!music){
		audio_stop_sound(jazz)
		audio_play_sound(sng_jazzend,5,false,0.5)
	}else{
		jazz = audio_play_sound(JUSTJAZ,1,true,0.5)
	}
}
