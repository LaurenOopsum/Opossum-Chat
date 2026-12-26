## Text of a chat message
## Rewritten by AI while troubleshooting my own code
extends RichTextLabel

func set_message(data: Dictionary, source: String) -> void:
	clear()
	var message_text :String= data["message"] if source.containsn("YouTube") else data["text"] 

	# emote name -> image url
	var lookup := {}
	for e in data.get("emotes", []):
		lookup[e.get("name")] = e.get("imageUrl")
		ImageCache.get_texture(e.get("imageUrl", ""))  # no await: start downloads in parallel

	var words := message_text.split(" ")
	if source == "streak" :
		var format :=  [
			data["user"]["name"], 
			int(data["streak_count"]), 
			[
				"Whoohoo!", 
				"Wow. WHAT?", 
				"Ermahgerd! A sterm stirk!", 
				"That's a lot! Or a little. [font_size=6](This message is randomly generated.)[/font_size]", 
				"Thanks for sticking around! :D", 
				"I appreciate you!", 
				"Wowza.", 
				"I exude human gratitude for their presence.", 
				"How embarrassing for them.", 
				"[img=100]res://images/really like me.gif[/img]", 
				"Holy shit. THANK YOU!", 
				"I don't even know what to do with this information.", 
				"Human gratitude incoming.", 
				"Let's fucking GO!", 
				"It's almost like they like it here."
			].pick_random()
		]
		text = "[wave]%s[/wave] reached a [b]%s stream streak![/b] %s\n\t[i]" % format
	for i in words.size():
		var tex: Texture2D = null
		if lookup.has(words[i]):
			tex = await ImageCache.get_texture(lookup[words[i]])
		if tex:
			add_image(tex, 0, 28)
		else:
			add_text(words[i])
		if i < words.size() - 1:
			add_text(" ")
	if source == "streak" : text = text + "[/i]"
