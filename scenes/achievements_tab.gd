extends Control

var disaster_display_names := {
	"volcano": "Volcanic Eruption",
	"typhoon": "Typhoon",
	"tsunami": "Tsunami",
	"earthquake": "Earthquake"
}
var map_node_names = {
	"BrgyTibay": "BrgyTibayPanel",
	"MoaScene": "MOA",
	"TaalScene": "Taal"
}

func get_disaster_display_name(disaster: String) -> String:
	return disaster_display_names.get(disaster, disaster.capitalize())

func _ready():
	if not AchievementManager.achievements_loaded.is_connected(display_all_achievements):
		AchievementManager.achievements_loaded.connect(display_all_achievements)
	AchievementManager.load_data()
	
func display_all_achievements():
	var maps = AchievementManager.map_disasters.keys()
	for map_name in maps:
		display_achievements_for_map(map_name)
		print("✅ Achievements displayed:", AchievementManager.achievement_data)

func display_achievements_for_map(map_name: String):
	var panel_name = map_node_names.get(map_name, "")
	if not has_node(panel_name):
		print("❌ Missing panel for map:", map_name)
		return

	var container = get_node(panel_name)
	var grid = container.get_node("GridContainer")

	var disasters = AchievementManager.get_disasters_for_map(map_name)
	for i in range(disasters.size()):
		var disaster = disasters[i]
		var survived = AchievementManager.has_survived(map_name, disaster)

		var texture_rect = grid.get_child(i)
		var image_path = "res://images/%s_%s.png" % [
			disaster,
			"check" if survived else "lock"
		]

		texture_rect.texture = load(image_path)

		# 👇 Resize and style the image here:
		texture_rect.custom_minimum_size = Vector2(64, 64)
		texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/achievements_2.tscn")
