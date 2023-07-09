/// @description  Create Setpiece
var spr_dir;
spr_dir = get_open_filename(".png","");
if spr_dir != ""
    {
    var setpiece = instance_create_depth(mx,my,0,obj_setpiece);
    setpiece.spr = sprite_add(spr_dir,0,false,false,0,0);
    setpiece.name = string_replace(string(setpiece.id),"ref ","")+"_"+strip_filename(spr_dir);
    }