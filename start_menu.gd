extends Control

@onready var music = $AudioStreamPlayer
@onready var star_burst = $VBoxContainer/Button/StarBurst
@onready var stars_button = $VBoxContainer/Button2
@onready var star_music = $StarMusic

var normal_style: StyleBoxFlat
var glow_style: StyleBoxFlat
var is_glowing = false
var star_music_playing = false

func _ready():
	if music:
		music.play()
	if star_burst:
		star_burst.emitting = false

	normal_style = StyleBoxFlat.new()
	normal_style.bg_color = Color(1, 1, 1, 1)
	normal_style.corner_radius_top_left = 6
	normal_style.corner_radius_top_right = 6
	normal_style.corner_radius_bottom_left = 6
	normal_style.corner_radius_bottom_right = 6
	normal_style.shadow_size = 0

	glow_style = StyleBoxFlat.new()
	glow_style.bg_color = Color(1.0, 0.95, 0.4, 1.0)
	glow_style.corner_radius_top_left = 6
	glow_style.corner_radius_top_right = 6
	glow_style.corner_radius_bottom_left = 6
	glow_style.corner_radius_bottom_right = 6
	glow_style.shadow_color = Color(1.0, 0.85, 0.0, 1.0)
	glow_style.shadow_size = 20

	stars_button.add_theme_stylebox_override("normal", normal_style)
	stars_button.add_theme_stylebox_override("hover", normal_style)

func _fire_stars():
	if star_burst:
		star_burst.restart()
		star_burst.emitting = true

func _glow_animation():
	if is_glowing:
		return
	is_glowing = true

	stars_button.add_theme_stylebox_override("normal", glow_style)
	stars_button.add_theme_stylebox_override("hover", glow_style)

	var tween = create_tween()
	tween.tween_property(stars_button, "scale", Vector2(1.1, 1.1), 0.06)
	tween.tween_property(stars_button, "scale", Vector2(1.0, 1.0), 0.1)

	await get_tree().create_timer(0.4).timeout
	stars_button.add_theme_stylebox_override("normal", normal_style)
	stars_button.add_theme_stylebox_override("hover", normal_style)
	is_glowing = false

func _play_star_music():
	if star_music:
		if star_music_playing:
			# Toggle off
			star_music.stop()
			star_music_playing = false
		else:
			# Toggle on
			star_music.play()
			star_music_playing = true

# --- Stars Button (Button2) ---
func _on_button_2_pressed():
	_fire_stars()
	_glow_animation()
	_play_star_music()

# --- Exit Button (Button) ---
func _on_button_pressed():
	var tween = create_tween()
	tween.tween_property($VBoxContainer/Button, "scale", Vector2(0.9, 0.9), 0.05)
	tween.tween_property($VBoxContainer/Button, "scale", Vector2(1.0, 1.0), 0.05)
	await get_tree().create_timer(0.3).timeout
	get_tree().change_scene_to_file("res://main_menu.tscn")

# --- Hover on Stars button ---
func _on_button_2_mouse_entered():
	if star_burst:
		star_burst.emitting = true

func _on_button_2_mouse_exited():
	if star_burst:
		star_burst.emitting = false
