extends Button

# back button directs to main menu
func _on_backbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
