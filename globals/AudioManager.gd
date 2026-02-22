extends Node

var music_volume_db := 0.0
var sfx_volume_db := 0.0

func apply_volumes():
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), music_volume_db)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), sfx_volume_db)
