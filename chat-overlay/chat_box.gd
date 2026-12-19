## Holds and displays ChatMessages
extends VBoxContainer

const ALIEN_ISOLATION := "res://message/alien_chat_message.tscn"
const SKYRIM := "res://message/skyrim_chat_message.tscn"
const SILVER_PALACE := "res://message/silver_palace_chat_message.tscn"
const VALKYRIA_CHRONICLES := "res://message/valkyria_chronicles_chat_message.tscn"

var current_game := "" :
	set(game_name) : set_message_box(game_name)

var message_box_path := ""

var message_visible_seconds := 60.0
var packed_message_scene : PackedScene

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	PassthroughManager.register_interactive(self)
	connect("child_entered_tree", _on_child_entered_tree)

func create_chat_message(message_data : Dictionary, event_source : String) :
	## TwitchMessage currently set as default script for the PackedScene
	var message_scene : ChatMessage = load(message_box_path).instantiate()
	message_scene.create_thyself(message_data, event_source)
	add_child(message_scene)


func set_message_box(game_name) :
	match game_name :
			"alien isolation" : message_box_path = ALIEN_ISOLATION
			"skyrim" : message_box_path = SKYRIM
			"silver palace" : message_box_path = SILVER_PALACE


func _exit_tree() -> void:
	PassthroughManager.unregister_interactive(self)


func _on_child_entered_tree(child_node:Node) :
	await get_tree().process_frame
	get_parent().scroll_down()
	var visibility_timer := get_tree().create_timer(message_visible_seconds)
	visibility_timer.timeout.connect(_fade_out_chat_message.bind(child_node))


func _fade_out_chat_message(chat_message) :
	if is_instance_valid(chat_message) && chat_message.get_parent() == self :
		chat_message.fade_out()
