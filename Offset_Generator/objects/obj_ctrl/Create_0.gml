///@desc INIT

// Select parent/setpiece functions
inst = noone;
parent = noone;
selected = false;
a = 0;

// View control
//window_set_size(display_get_width()*0.75,display_get_height()*0.75);
zoom = 1;
full = false;

// copy/paste function
spr = noone;
name = "";

// Address string stuff
USER_DESKTOP = environment_get_variable("USERPROFILE")+"/Desktop";

// Method Functions
event_user(0);