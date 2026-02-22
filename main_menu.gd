extends Control

@onready var main_menu_buttons: VBoxContainer = $MainMenuButtons
@onready var options: Panel = $Options
@onready var save_popup: Label = $SavePopup
@onready var game_title_2: TextureRect = $GameTitle2
@onready var game_title: TextureRect = $GameTitle
@onready var start_game: Button = $MainMenuButtons/StartGame

# Preload the loading screen scene
var LoadingScreen = preload("res://scenes/LoadingScreen.tscn")  # ✅ Adjust path if needed

func _ready() -> void:
	AudioManager.apply_volumes()
	main_menu_buttons.visible = true
	options.visible = false

	start_game.disabled = not UserSession.is_tutorial_finished

	# Show rate popup if coming from game
	if Global.show_rate_popup:
		$RatePopup.popup_centered()
		Global.show_rate_popup = false

func _process(delta: float) -> void:
	pass

func _on_start_game_pressed() -> void:
	# Call a function to load the next scene using the loading screen
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")

func _on_options_pressed() -> void:
	print("Options Pressed!")
	game_title_2.visible = false
	game_title.visible = false
	main_menu_buttons.visible = false
	options.visible = true

func _on_about_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_back_options_pressed() -> void:
	game_title_2.visible = true
	game_title.visible = true
	main_menu_buttons.visible = true
	options.visible = false

func _on_achievements_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/achievements.tscn")

func _on_tutorial_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/school_scene.tscn")

func _on_logout_pressed() -> void:
	Global.reset()

	print("Logging out...")

	# Reset UserSession
	UserSession.user_id = -1

	# Reset Global variables
	Global.selected_difficulty = "Normal"
	Global.selected_map_path = "res://scenes/maingame.tscn"
	Global.selected_character_index = 0

	# Optionally free any autoloaded singletons’ runtime data or objects here
	# For example, clearing inventories, timers, or saved game data, etc.

	# Reset the scene tree to simulate a fresh game state
	var error = get_tree().change_scene_to_file("res://scenes/LoginUI.tscn")
	if error != OK:
		print("Error loading login screen!")

func _on_save_game_pressed():
	if UserSession.user_id < 0:
		save_popup.text = "❌ You must be logged in to save."
	else:
		AchievementManager.save_data()
		ScoreManager.save_data()
		save_popup.text = "✅ Game progress saved!"

	save_popup.show()

func _on_answer_survey_pressed() -> void:
	var url = "https://readyornotgame.alwaysdata.net/survey.php"
	OS.shell_open(url)

func _on_leaderboards_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/leaderboard.tscn")

func _on_report_button_pressed() -> void:
	var url = "https://readyornotgame.alwaysdata.net/report_bug.php"
	OS.shell_open(url)
