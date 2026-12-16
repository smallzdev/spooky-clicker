extends Button

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")

func _on_tutorial_button_pressed() -> void:
	pass # Replace with function body.

func _on_playbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_game.tscn")
