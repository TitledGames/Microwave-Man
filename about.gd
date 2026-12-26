extends Node2D

func _ready() -> void:
	var version = ProjectSettings.get_setting("application/config/version", "")
	if version != "":
		$BuildLabel.text = version
	Music.play("overworld")


func _on_button_pressed() -> void:
	GameState.change_scene("res://main_menu.tscn")
