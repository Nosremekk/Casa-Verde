gpu_set_colorwriteenable(true, true, true, false);

gpu_set_blendmode(bm_subtract);
draw_ellipse_color(-300, -200, 1580, 920, c_black, #111111, false); 
gpu_set_blendmode(bm_normal);

gpu_set_blendmode(bm_add);

var _alpha_luz = 0.12 * luz_flicker; 
draw_set_alpha(_alpha_luz);

draw_ellipse_color(100, 200, 1180, 850, #c45b12, c_black, false);

draw_set_alpha(1.0);
gpu_set_blendmode(bm_normal);

gpu_set_colorwriteenable(true, true, true, true);