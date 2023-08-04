selected = false;
xx = 0;
yy = 0;
spr = noone;
name = "";
image_speed = 0;

update_sprite = function(){
sprite_set_offset(spr,sprite_get_width(spr)/2,sprite_get_height(spr)/2);
sprite_collision_mask(spr, false, 0, 0, 0, 0, 0, 0, 0);
sprite_index = spr;
mask_index = spr;
}