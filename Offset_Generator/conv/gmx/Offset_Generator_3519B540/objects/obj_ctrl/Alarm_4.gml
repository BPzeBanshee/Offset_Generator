/// @description  Create Setpiece
var spr_dir;
spr_dir = get_open_filename(".png","");
if spr_dir != ""
    {
    var setpiece;
    setpiece = instance_create(mx,my,obj_setpiece);
    setpiece.spr = sprite_add(spr_dir,0,false,false,0,0);
    setpiece.name = string(setpiece.id)+"_"+strip_filename(spr_dir);
    }

