extends Node

signal scene_changed(scene)
signal loading_scene_loaded

signal before_loading_game
signal saving_game(Array)

func switch_scene(scene:String, use_sub_threads:bool = true, loading_scene:String = "uid://c0mmey2x4d15m") -> void:
	get_tree().change_scene_to_packed(load(loading_scene))
	
	loading_scene_loaded.connect(func():
		scene_changed.emit(scene)
		ResourceLoader.load_threaded_request(scene, "", use_sub_threads)
		)


func save_game():
	var saved_game:SavedGame = SavedGame.new()
	
	var saved_data:Array[SaveData]
	saving_game.emit(saved_data)
	saved_game.saved_data = saved_data
	
	ResourceSaver.save(saved_game, "res://SaveFile.tres")

func load_game():
	var save = ResourceLoader.load("res://SaveFile.tres") as SavedGame
	before_loading_game.emit()
	
	for data in save.saved_data:
		if data is SaveData:
			var restored_node = load(data.scene_path).instantiate()
			get_tree().root.add_child(restored_node)
			if restored_node.has_method("on_loaded"):
				restored_node.on_loaded(data)
