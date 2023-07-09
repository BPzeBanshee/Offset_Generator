draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_alpha(1);
draw_set_font(fnt_default);
var cam = camera_get_active();
var xx,yy,rx,ry;
xx = 0;
yy = 0;
rx = view_get_wport(view_current);
ry = view_get_hport(view_current);
if !instance_exists(parent)
then draw_text(xx,yy,"Press 1 to load sprite to use as 'Parent'")
else draw_text(xx,yy,"Press 2 to create a 'Setpiece' and load a sprite for it\nPress Space to generate offset list");
    
draw_set_halign(fa_right);
var vx = string(camera_get_view_x(cam));
var vy = string(camera_get_view_y(cam));
draw_text(rx,0,"View: "+vx+", "+vy+" (zoom: "+string(zoom)+")");

if instance_exists(parent)
then if instance_exists(inst)
    {
    draw_text(rx,10,"Inst: "+string(inst.name)+"\n("+string(inst.x - parent.x)+","+string(inst.y - parent.y)+")");
    }