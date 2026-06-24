@tool
class_name InputHint
extends TextureRect


@export var input_action:String:
	set(value):
		input_action = value
		check_key_image()

var key_look_up_table:Dictionary[String, Texture2D] = {
	"unknown" = load("uid://hub5f3rldt2y"),
	"0" = load("uid://8jhyh5dippre"),
	"1" = load("uid://bt1hnp2tvs1p5"),
	"2" = load("uid://e3kv7o1igg4n"),
	"3" = load("uid://bdptvu5kwkjtg"),
	"4" = load("uid://bl8jr8grlsvvp"),
	"5" = load("uid://c1yxqla6xwyap"),
	"6" = load("uid://s2tol4nl1dwf"),
	"7" = load("uid://ca886eyru7o3a"),
	"8" = load("uid://dy4xmjhafhidt"),
	"9" = load("uid://bnixviebqeigm"),
	
	"A" = load("uid://dm8fv4bme20my"),
	"B" = load("uid://b7uyal6n56hxy"),
	"C" = load("uid://dyfwbki2cv56"),
	"D" = load("uid://bf65wvclipn4r"),
	"E" = load("uid://cfk6ajb85kvx0"),
	"F" = load("uid://biqg71iq6gh5m"),
	"G" = load("uid://bh1ha8tt03idn"),
	"H" = load("uid://7gut115ra12w"),
	"I" = load("uid://ny6h75lk86ob"),
	"J" = load("uid://bu8ja4idp3dwe"),
	"K" = load("uid://bpb15iouyqkds"),
	"L" = load("uid://d3utfbdmv586x"),
	"M" = load("uid://j1orobkqf5yt"),
	"N" = load("uid://34fo4idexdd3"),
	"O" = load("uid://ceqvdgsk66hg2"),
	"P" = load("uid://do2rgf1dyy8vc"),
	"Q" = load("uid://blxs3fesfla2h"),
	"R" = load("uid://pmuc4olj1b71"),
	"S" = load("uid://cybdnnif16uuf"),
	"T" = load("uid://bt316mifxhxpi"),
	"U" = load("uid://citod0q1qkau6"),
	"V" = load("uid://cc5ne445n00b3"),
	"W" = load("uid://oqfelqgg7dt1"),
	"X" = load("uid://cs716b6r8n1be"),
	"Y" = load("uid://cxeqhuo0agdts"),
	"Z" = load("uid://odw0341ndx37"),
	"Escape" = load("uid://bxu2gqb26xv8c"),
	"Shift" = load("uid://bnxh1ky365fci"),
	"QuoteLeft" = load("uid://dnmsqo438uod7"),
	"Tab" = load("uid://cdaqxcy5t0ev"),
	
	
	"Left Mouse Button" = load("uid://cxhmtitagho5d"),
	"Right Mouse Button" = load("uid://clvx05p6ogjml"),
	"Middle Mouse Button" = load("uid://cmdunnflcug7e"),
	"Middle Wheel Up" = load("uid://cmdunnflcug7e"),
	"Middle Wheel Down" = load("uid://cmdunnflcug7e"),
	"Mouse Thumb Button 1" = load("uid://blgykm5h8dr8j"),
	"Mouse Thumb Button 2" = load("uid://blgykm5h8dr8j")
	}

func _ready() -> void:
	texture = key_look_up_table["unknown"]
	if !Engine.is_editor_hint():
		add_to_group("input hint")

func check_key_image():
	if !Engine.is_editor_hint():
		if key_look_up_table.get(InputMap.get_action_description(input_action)):
			texture = key_look_up_table[InputMap.get_action_description(input_action)]
		else:
			texture = key_look_up_table["unknown"]
