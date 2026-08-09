if (tempo > 0) 
{
    var _rx = random_range(-forca, forca);
    var _ry = random_range(-forca, forca);
    
    camera_set_view_pos(view_camera[0], _rx, _ry);
    
    tempo--;
} 
else 
{
    camera_set_view_pos(view_camera[0], 0, 0);
    instance_destroy(); 
}