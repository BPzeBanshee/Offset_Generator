/// @description  Save Project File
var g;
g = get_save_filename_ext(".dat","project.dat","%USERPROFILE%\\Desktop","Save project placement file...");
if g != "" then game_save(g);

