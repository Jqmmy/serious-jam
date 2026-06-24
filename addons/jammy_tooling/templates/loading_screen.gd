extends CanvasLayer

@onready var label: Label = $ColorRect/Label

var new_scene:String
var progress:Array = []


func _ready() -> void:
	ScenesAndSaves.scene_changed.connect(on_scene_changed)
	ScenesAndSaves.loading_scene_loaded.emit()
	



func _process(delta: float) -> void:
	var load_status = ResourceLoader.load_threaded_get_status(new_scene, progress)
	label.text = str(100 * progress[0]) + "%"
	match load_status:
		ResourceLoader.THREAD_LOAD_INVALID_RESOURCE or ResourceLoader.THREAD_LOAD_FAILED:
			print("IT FAILED")
		ResourceLoader.THREAD_LOAD_LOADED:
			print("IT WORKED")
			var loaded_resource = ResourceLoader.load_threaded_get(new_scene)
			get_tree().change_scene_to_packed(loaded_resource)


func on_scene_changed(scene) -> void:
	new_scene = scene
