/// @desc Method Functions

// Hack to drop fullscreen when opening window
// due to GM messing with window priority when fullscreen
fullscreen_kludge = function(){
if window_get_fullscreen()
    {
	full = true;
    window_set_fullscreen(false);
    }
}

// Load Project File
project_load = function(){
fullscreen_kludge();
var g = get_open_filename_ext(".dat","project.dat",USER_DESKTOP,"Load project placement file...");
if g != "" then game_load(g);
alarm[0] = 10;
}

// Save Project File
project_save = function(){
fullscreen_kludge();
var g = get_save_filename_ext(".dat","project.dat",USER_DESKTOP,"Save project placement file...");
if g != "" then game_save(g);
alarm[0] = 10;
}

// Create New Parent / Delete Parent
parent_create = function(_x,_y){
fullscreen_kludge();
if parent == noone
    {
    var spr_dir = get_open_filename("*.png","");
    if spr_dir != ""
        {
        parent = instance_create_depth(_x,_y,1,obj_parent);
        parent.spr = sprite_add(spr_dir,0,false,false,0,0);
        parent.name = string_replace(string(parent.id),"ref ","")+"_"+strip_filename(spr_dir);
		parent.update_sprite();
        }
    }
else
    {
    var q = show_question("Parent already exists. Destroy?");
    if q == true
        {
        with parent instance_destroy();
        parent = noone;
        }
    }
alarm[0] = 10;
}

// Create Setpiece
setpiece_create = function(_x,_y){
fullscreen_kludge();
var spr_dir = get_open_filename(".png","");
if spr_dir != ""
    {
    var setpiece = instance_create_depth(_x,_y,0,obj_setpiece);
    setpiece.spr = sprite_add(spr_dir,0,false,false,0,0);
    setpiece.name = string_replace(string(setpiece.id),"ref ","")+"_"+strip_filename(spr_dir);
	setpiece.update_sprite();
    }
alarm[0] = 10;
}

// Generate Offset Code
generate_code = function(){
/// @description  Generate offsets list and copy to clipboard
if instance_exists(parent) 
then with parent
    {
    var str,xx,yy,str_op,str_op2,fx,fy;
    str = "";
    for (var i=0;i<instance_count;i++)
        {
        // Only proceed if setpiece
        if instance_id[i].object_index == obj_setpiece
            {
            // Grab relative offsets
            xx[i] = instance_id[i].x - x;
            yy[i] = instance_id[i].y - y;
            
            // Add - operator to string and invert if negative
            if xx[i] < 0 
                {
                str_op = " - "; 
                xx[i] = xx[i] * -1;
                }
            else str_op = " + ";
            if yy[i] < 0
                {
                str_op2 = " - ";
                yy[i] = yy[i] * -1;
                }
            else str_op2 = " + ";
            
            // Generate final x/y addition strings
            if xx[i] == 0 {fx = "";}
            else fx = str_op+string(xx[i]);
            if yy[i] == 0 {fy = "";}
            else fy = str_op2+string(yy[i]);
            
            // Finally, generate the string
            //string(instance_id[i].id)+"_"+
            str += string(instance_id[i].name)+".x = x"+fx+";\n";
            str += string(instance_id[i].name)+".y = y"+fy+";\n";
            }
        }
    
    clipboard_set_text(str);
	}
fullscreen_kludge();
show_message("Code copied to clipboard!");
alarm[0] = 10;
}

//'Rename' an object for text generation purposes
rename_instance = function(){
if inst == noone then exit;
fullscreen_kludge();
var s = get_string("Enter new name for setpiece",inst.name);
if s != "" then inst.name = s;
alarm[0] = 10;
}