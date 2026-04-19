shader_type spatial;
render_mode unshaded, cull_disabled, depth_test_disabled;

// This creates a slot in the inspector for your Viewport Texture
uniform sampler2D viewport_texture;

void fragment() {
    // If the headset is currently drawing the left eye (0), make this quad invisible
    if (VIEW_INDEX == 0) { 
        discard; 
    }
    // Otherwise, draw the texture
    ALBEDO = texture(viewport_texture, UV).rgb;
}