extends Node


# Called when the node enters the scene tree for the first time.
func _ready():
	get_node("MainMenu/M/VB/NewGame").pressed.connect(_on_new_game_pressed)
	get_node("MainMenu/M/VB/Quit").pressed.connect(_on_quit_pressed)


func _on_new_game_pressed():
	get_node("MainMenu").queue_free()
	var game_scene = preload("res://Scenes/MainScenes/GameScene.tscn").instantiate()
	add_child(game_scene)
	
func _on_quit_pressed():
	get_tree().quit()
