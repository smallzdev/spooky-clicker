extends Button

@onready var clickCounter = $"../../clickCounter"

# All da button variables

# Spooks
@onready var spookName = $"../../spookName"
@onready var spookSprite = $"../../spookArea2D/spookSprite"

@onready var ghostButton = %ghostButton
@onready var pumpkinButton = %pumpkinButton
@onready var spiderButton = %spiderButton

# Upgrades
@onready var TwoClicksButton = %"2ClicksButton"
@onready var FourClicksButton = %"4ClicksButton"

# Ready updates the appearances
func _ready() -> void:
	updateSpooksGUIAppearance()
	updateUpgradeGUIAppearance()
	updateClicks()

# NOTE: Please update main_game.gd as this function is
# there too.
func updateClicks():
	# thousands
	if Global.clicks >= 1000 and Global.clicks < 1000000:
		clickCounter.text = str(Global.clicks / 1000) + "K"
	# millions
	elif Global.clicks >= 1000000:
		clickCounter.text = str(Global.clicks / 1000000) + "M"
	# less than 1k (3 digit, 2 digit, 1 digit)
	else:
		clickCounter.text = str(Global.clicks)

func updateSpooksGUIAppearance():
	if Global.spook == 0:
		ghostButton.disabled = true
		ghostButton.text = "Equipped"
		
	elif Global.spook == 1:
		pumpkinButton.disabled = true
		pumpkinButton.text = "Equipped"
	elif Global.spook == 2:
		spiderButton.disabled = true
		spiderButton.text = "Equipped"
		
	if not Global.spook == 0:
		ghostButton.disabled = false
		ghostButton.text = "Equip"
	if Global.ownedSpooks.has(1) and not Global.spook == 1:
		pumpkinButton.disabled = false
		pumpkinButton.text = "Equip"
	if Global.ownedSpooks.has(2) and not Global.spook == 2:
		spiderButton.disabled = false
		spiderButton.text = "Equip"
		
		# all of the appearances n stuff
	if Global.spook == 0:
		spookName.text = "Ghost"
		spookSprite.animation = "ghost"
	elif Global.spook == 1:
		spookName.text = "Pumpkin"
		spookSprite.animation = "pumpkin"
	elif Global.spook == 2:
		spookName.text = "Spider"
		spookSprite.animation = "spider"
	else:
		spookName.text = "Error"
		print("Error, spook not found")

func updateUpgradeGUIAppearance():
	if Global.clickIncrease >= 2:
		TwoClicksButton.disabled = true
		TwoClicksButton.text = "Owned"
	if Global.clickIncrease >= 4:
		FourClicksButton.disabled = true
		FourClicksButton.text = "Owned"


# Spooks Purchasing Buttons
func _on_ghost_button_pressed() -> void:
	Global.spook = 0
	updateSpooksGUIAppearance()

func _on_pumpkin_button_pressed() -> void:
	if not Global.ownedSpooks.has(1) and Global.clicks >= 500:
		Global.clicks -= 500
		Global.ownedSpooks.append(1)
		updateSpooksGUIAppearance()
		updateClicks()

func _on_spider_button_pressed() -> void:
	if not Global.ownedSpooks.has(2) and Global.clicks >= 1000:
		Global.clicks -= 1000
		Global.ownedSpooks.append(2)
		updateSpooksGUIAppearance()
		updateClicks()
	
# Upgrade Purchase Buttons

func _on_Twoclicks_button_pressed() -> void:
	if Global.clickIncrease == 1 and Global.clicks >= 150:
		Global.clicks -= 150
		Global.clickIncrease = 2
		updateUpgradeGUIAppearance()
		updateClicks()

func _on_Fourclicks_button_pressed() -> void:
	if Global.clickIncrease == 2 and Global.clicks >= 350:
		Global.clicks -= 350
		Global.clickIncrease = 4
		updateUpgradeGUIAppearance()
		updateClicks()
