@tool
extends EditorPlugin


func _enable_plugin() -> void:
	add_autoload_singleton("Settings", "res://addons/jammy_tooling/Settings.gd")
	add_autoload_singleton("ScenesAndSaves", "res://addons/jammy_tooling/ScenesAndSaves.gd")
	
	

func _disable_plugin() -> void:
	remove_autoload_singleton("Settings")
	remove_autoload_singleton("ScenesAndSaves")
	


func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	pass


func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	pass
