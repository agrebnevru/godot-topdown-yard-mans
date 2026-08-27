shader_type canvas_item;
uniform float flash_amount : hint_range(0.0, 1.0) = 0.0;

void fragment() {
    vec4 original_color = texture(TEXTURE, UV);
    // Смешиваем оригинальный цвет с белым (vec3(1.0)) на основе параметра flash_amount
    COLOR.rgb = mix(original_color.rgb, vec3(1.0), flash_amount);
    COLOR.a = original_color.a;
}
