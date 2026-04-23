extends Control

# PR02: Grab the sprite located inside MainUI
# Make sure the node name in your Scene Tree is exactly "TargetSprite"
@onready var target_sprite = %TargetSprite 

func _ready():
	# Focus the button so keyboard/gamepad works immediately
	%Button.grab_focus()

# --- PR01, VA08, and AU01 (Mouse) ---
# This function must be connected to the "pressed()" signal of your Button
func _on_button_pressed():
	# AU01: Play one-shot sound
	if $ClickSound:
		$ClickSound.play()
	
	# PR01: Update button text
	%Button.text = "Healed!"
	
	# VA08: Update progress bar
	%ProgressBar.value += 10
	
	# UI Logic: Visual feedback when full
	if %ProgressBar.value >= 100:
		%Button.text = "Max Health!"
	
	print("UI Updated and Sound played via Mouse.")

# --- PR02 and AU01 (Keyboard) ---
func _input(event):
	# AU01: Trigger sound with Space/Enter
	if event.is_action_pressed("ui_accept"):
		if $ClickSound:
			$ClickSound.play()
		print("Sound triggered by Keyboard.")

	# PR02 - A: Hide/Show (Press 'H')
	if event is InputEventKey and event.pressed and event.keycode == KEY_H:
		if is_instance_valid(target_sprite):
			target_sprite.visible = !target_sprite.visible
			print("Sprite visibility toggled.")

	# PR02 - B: Create/Instantiate (Press 'C')
	if event is InputEventKey and event.pressed and event.keycode == KEY_C:
		var new_label = Label.new()
		new_label.text = "I am a new object!"
		add_child(new_label) 
		# Random position so they don't stack in the corner
		new_label.position = Vector2(randf_range(50, 500), randf_range(50, 500))
		print("New label created.")

	# PR02 - C: Delete/Destroy (Press 'D')
	if event is InputEventKey and event.pressed and event.keycode == KEY_D:
		if is_instance_valid(target_sprite):
			target_sprite.queue_free()
			print("TargetSprite destroyed from memory.")
