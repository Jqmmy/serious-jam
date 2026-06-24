extends Control

@export_group("boot splash")
@export var godot_icon:Texture2D
@export var logo_icon:Texture2D
@export var swipe_time:float = 1.0
@export var logo_stay_time:float = 1.0
@export var fade_time:float = 1.0
@export_group("menu buttons")
@export var play_button:Button
@export var play_scene:StringName
@export var settings_button:Button
@export var quit_button:Button

@onready var center_icon: TextureRect = $"BG color/center Icon"
@onready var swipe_color: ColorRect = $"BG color/swipe color"
@onready var bg_color: ColorRect = $"BG color"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if play_button:
		play_button.pressed.connect(_on_play_pressed)
	if settings_button:
		settings_button.pressed.connect(_on_settings_pressed)
	if quit_button:
		quit_button.pressed.connect(_on_quit_pressed)
	
	center_icon.texture = godot_icon
	var tween = create_tween()
	tween.tween_property(swipe_color, "anchor_top", 0.0, swipe_time/2).finished.connect(
		func():
			var tween2:Tween = create_tween()
			center_icon.texture = logo_icon
			tween2.tween_property(swipe_color, "anchor_bottom", 0.0, swipe_time/2)
			var timer = get_tree().create_timer(logo_stay_time)
			timer.timeout.connect(
				func():
					var tween3:Tween = create_tween()
					tween3.tween_property(bg_color, "modulate", Color(0,0,0,0), fade_time).finished.connect(
						func():
							bg_color.hide()
					)))

func _on_play_pressed():
	ScenesAndSaves.switch_scene(play_scene)

func _on_settings_pressed():
	pass

func _on_quit_pressed():
	get_tree().quit()
