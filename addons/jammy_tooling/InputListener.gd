@tool
class_name InputListener
extends Button

@export var input_action:String
var listening:bool = false

func _ready() -> void:
	text = "Input"
	if !Engine.is_editor_hint():
		pressed.connect(_on_pressed)
		text = InputMap.get_action_description(input_action)

func _input(event: InputEvent) -> void:
	if !Engine.is_editor_hint():
		if event.is_action("ui_cancel"):
			listening = false
		if listening:
			if event is InputEventJoypadMotion:
				if event.axis_value < 0.2:
					return
			if event is InputEventMouseMotion:
				return
			var actions:Array[InputEvent] = InputMap.action_get_events(input_action)
			for action in actions:
				InputMap.action_erase_event(input_action, action)
			InputMap.action_add_event(input_action, event)
			text = event.as_text()
			get_tree().call_group("input hint", "check_key_image")
			listening = false

func _on_pressed() -> void:
	if !Engine.is_editor_hint():
		text = "Listening"
		listening = true
