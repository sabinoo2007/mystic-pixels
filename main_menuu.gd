extends Control

@onready var music = $AudioStreamPlayer

func _ready():
	music.play()

# --- Start Game ---
func _on_button_pressed():
	var tween = create_tween()
	tween.tween_property($VBoxContainer/Button, "scale", Vector2(0.9, 0.9), 0.05)
	tween.tween_property($VBoxContainer/Button, "scale", Vector2(1.0, 1.0), 0.05)
	await get_tree().create_timer(0.3).timeout
	get_tree().change_scene_to_file("res://Start_menu.tscn")

# --- Exit ---
func _on_button_2_pressed():
	var tween = create_tween()
	tween.tween_property($VBoxContainer/Button2, "scale", Vector2(0.9, 0.9), 0.05)
	tween.tween_property($VBoxContainer/Button2, "scale", Vector2(1.0, 1.0), 0.05)
	await get_tree().create_timer(0.3).timeout
	get_tree().quit()
