extends Resource
class_name Settings


const CONFIG_PATH: = "user://config.ini"
const LANGS: Array[String] = ["en", "fr", "ru", "ja", "ro", "bi"]



static var default_player_name: String


static var language: String = "en":
	set(value):
		language = value
		TranslationServer.set_locale(language)


static var power_sensitivity: float = 1.0

static var buffer_shot: bool = false

static var invert_shot: bool = false


static var fullscreen: bool = false:
	set(value):
		fullscreen = value
		if fullscreen:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


static var master_volume: float = 1.0:
	set(value):
		master_volume = value
		AudioServer.set_bus_volume_linear(0, master_volume)


static var music_volume: float = 1.0:
	set(value):
		music_volume = value
		AudioServer.set_bus_volume_linear(AudioServer.get_bus_index(&"Music"), music_volume)


static var sound_volume: float = 1.0:
	set(value):
		sound_volume = value
		AudioServer.set_bus_volume_linear(AudioServer.get_bus_index(&"Sound"), sound_volume)


static func _static_init() -> void :
	language = "en"



static func save_settings() -> void :
	var conf: = ConfigFile.new()


	conf.set_value("GENERAL", "default_player_name", default_player_name)
	conf.set_value("GENERAL", "language", language)
	conf.set_value("GENERAL", "power_sensitivity", power_sensitivity)
	conf.set_value("GENERAL", "buffer_shot", buffer_shot)
	conf.set_value("GENERAL", "invert_shot", invert_shot)


	conf.set_value("VIDEO", "fullscreen", fullscreen)


	conf.set_value("AUDIO", "master_volume", master_volume)
	conf.set_value("AUDIO", "music_volume", music_volume)
	conf.set_value("AUDIO", "sound_volume", sound_volume)

	var err = conf.save(CONFIG_PATH)
	if err != OK:
		push_error("Failed to save config file!")



static func load_settings() -> bool:
	if not FileAccess.file_exists(CONFIG_PATH):
		return false

	var conf: = ConfigFile.new()
	var err = conf.load(CONFIG_PATH)
	if err != OK:
		push_error("Failed to parse config file.")
		return false


	default_player_name = conf.get_value("GENERAL", "default_player_name", default_player_name)
	language = conf.get_value("GENERAL", "langauge", language)
	power_sensitivity = conf.get_value("GENERAL", "power_sensitivity", power_sensitivity)
	buffer_shot = conf.get_value("GENERAL", "buffer_shot", buffer_shot)
	invert_shot = conf.get_value("GENERAL", "invert_shot", invert_shot)


	fullscreen = conf.get_value("VIDEO", "fullscreen", fullscreen)


	master_volume = conf.get_value("AUDIO", "master_volume", master_volume)
	music_volume = conf.get_value("AUDIO", "music_volume", music_volume)
	sound_volume = conf.get_value("AUDIO", "sound_volume", sound_volume)

	return true
