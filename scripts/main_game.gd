extends Node2D

@onready var spookName = $spookName
@onready var spookSprite = $spookArea2D/spookSprite
@onready var clickCounter = $clickCounter

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	updateGUI()

# when the click button is pressed
func _on_click_me_button_pressed() -> void:
	Global.clicks += Global.clickIncrease
	updateGUI()

# similar to the button, but when the spook is clicked.
func _on_spook_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		updateGUI()
		Global.clicks += Global.clickIncrease
		spookSprite.scale = Vector2(12, 12)
		await get_tree().create_timer(0.1).timeout
		spookSprite.scale = Vector2(14, 14)

# NOTE: Please update purchasing.gd as this function is
# there too.
func updateGUI():
	# thousands
	if Global.clicks >= 1000 and Global.clicks < 1000000:
		clickCounter.text = str(Global.clicks / 1000) + "K"
	# millions
	elif Global.clicks >= 1000000:
		clickCounter.text = str(Global.clicks / 1000000) + "M"
	# less than 1k (3 digit, 2 digit, 1 digit)
	else:
		clickCounter.text = str(Global.clicks)

# Ghost click function (afk basically)
func _on_ghost_click_timer_timeout() -> void:
	Global.clicks += Global.ghostClicks
