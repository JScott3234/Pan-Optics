shader_type spatial;
render_mode unshaded, cull_disabled, depth_test_disabled;

// Creates a slot in the inspector for Viewport Texture
uniform sampler2D viewport_texture;

void fragment() {
    // If the headset is currently drawing the right eye (1), make this quad invisible
    if (VIEW_INDEX == 1) { 
        discard; 
    }
    // Otherwise, draw the texture
    ALBEDO = texture(viewport_texture, UV).rgb;
}