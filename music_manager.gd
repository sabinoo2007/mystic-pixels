extends Node

@onready var music = $AudioStreamPlayer

func _ready():
	var player = AudioStreamPlayer.new()
	player.stream = load("res://the_mountain-game-game-...")  
	# paste your exact music filename from FileSystem
	add_child(player)
	player.play()
