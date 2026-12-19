## Information about the user who sent the chat message
extends HBoxContainer

var color : Color

func _ready() :
	if ["valkyria chronicles"].has(get_tree().current_scene.chat_box.current_game) :
		if color && color != Color.BLACK :
			$UserName.add_theme_color_override("default_color",color)

func set_user(user_data:Dictionary) :
	color = Color(user_data["color"]) if user_data["color"] != "" else Color.WHITE
	$Badges.set_badges(user_data.get("badges",[]))
	
	$UserName.text = user_data.get("name", "")
