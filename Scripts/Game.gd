extends Node2D

@onready var back_to_main_menu_button := $BackToMainMenuButton as Button
@onready var quit_button := $Quit as Button
@onready var switch_state_label := $Label as Label

var switch_counter := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	switch_state_label.text = "State Switches: %d" % switch_counter
	back_to_main_menu_button.visible = false
	quit_button.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause") and not get_tree().paused:
		print("hi")
		back_to_main_menu_button.visible = true
		quit_button.visible = true
		get_tree().set_pause(true)
		
	elif Input.is_action_just_pressed("pause") and get_tree().paused:
		print("hello")
		back_to_main_menu_button.visible = false
		quit_button.visible = false
		get_tree().set_pause(false)


func _on_test_button_pressed() -> void:
	print("test")


func _on_button_pressed() -> void:
	print("another test")


func _on_player_state_switched(weight: int) -> void:
	switch_counter += weight
	switch_state_label.text = "State Switches: %d" % switch_counter
	


func _on_back_to_main_menu_button_pressed() -> void:
	get_tree().set_pause(false)
	get_tree().change_scene_to_file("res://Scenes/Menu.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
