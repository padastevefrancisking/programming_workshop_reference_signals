extends Node2D

@onready var main_menu_button = $BackToMainMenu as Button
@onready var switch_label = $Label as Label
@onready var player := $Player

var current_state_switches := 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player.connect("on_state_change", update_state_change_count)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause") and not get_tree().paused:
		get_tree().set_pause(true)
		main_menu_button.visible = true
	elif Input.is_action_just_pressed("pause") and get_tree().paused:
		get_tree().set_pause(false)
		main_menu_button.visible = false
		


func _on_back_to_main_menu_pressed() -> void:
	get_tree().set_pause(false)
	get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
	

func update_state_change_count() -> void:
	switch_label.text = "State Switch Count: %d" % current_state_switches
	current_state_switches += 1
