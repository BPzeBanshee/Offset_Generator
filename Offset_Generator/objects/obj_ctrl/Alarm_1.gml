/// @description  Load Project File
var g;
g = get_open_filename_ext(".dat","project.dat","%USERPROFILE%\\Desktop","Load project placement file...");
if g != "" then game_load(g);

