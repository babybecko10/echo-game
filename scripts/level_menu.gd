extends CanvasLayer

var level_scenes := [
	"res://scenes/level_1.tscn",
	"res://scenes/level_2.tscn",
	"res://scenes/level_3.tscn",
	"res://scenes/level_4.tscn",
	"res://scenes/level_5.tscn"
]

var level_names := [
	"Level 1 - The Basics",
	"Level 2 - The Bridge",
	"Level 3 - The Elevator",
	"Level 4 - The Relay",
	"Level 5 - The Finale"
]

func _ready():
	_build_menu()

func _build_menu():
	# Background panel
	var bg = ColorRect.new()
	bg.name = "Background"
	bg.offset_left = 0
	bg.offset_top = 0
	bg.offset_right = 1280
	bg.offset_bottom = 720
	bg.color = Color(0.08, 0.08, 0.12, 1.0)
	add_child(bg)

	# Title
	var title = Label.new()
	title.name = "Title"
	title.text = "ECHO"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.offset_left = 340
	title.offset_top = 60
	title.offset_right = 940
	title.offset_bottom = 140
	title.add_theme_font_size_override("font_size", 64)
	title.add_theme_color_override("font_color", Color(0.4, 0.6, 1.0, 1.0))
	add_child(title)

	# Subtitle
	var subtitle = Label.new()
	subtitle.name = "Subtitle"
	subtitle.text = "A Puzzle Platformer"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.offset_left = 340
	subtitle.offset_top = 130
	subtitle.offset_right = 940
	subtitle.offset_bottom = 170
	subtitle.add_theme_font_size_override("font_size", 20)
	subtitle.add_theme_color_override("font_color", Color(0.6, 0.6, 0.7, 1.0))
	add_child(subtitle)

	# Level buttons
	for i in range(level_names.size()):
		var btn = Button.new()
		btn.name = "Level" + str(i + 1) + "Button"
		btn.text = level_names[i]
		btn.offset_left = 390
		btn.offset_top = 220 + i * 80
		btn.offset_right = 890
		btn.offset_bottom = 280 + i * 80
		btn.add_theme_font_size_override("font_size", 22)
		var scene_path = level_scenes[i]
		btn.pressed.connect(func(): _load_level(scene_path))
		add_child(btn)

	# Instructions
	var hint = Label.new()
	hint.name = "Hint"
	hint.text = "Press ESC during gameplay to return here"
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.offset_left = 340
	hint.offset_top = 660
	hint.offset_right = 940
	hint.offset_bottom = 700
	hint.add_theme_font_size_override("font_size", 14)
	hint.add_theme_color_override("font_color", Color(0.5, 0.5, 0.5, 1.0))
	add_child(hint)

func _load_level(scene_path: String):
	get_tree().change_scene_to_file(scene_path)
