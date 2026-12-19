## About
This overlay doesn't connect directly to Twitch, it connects to Streamer.bot's WebSocket server using Streamer.bot's default settings.

## Streamer.bot
Before starting this chat overlay, Streamer.bot must be running its WebSocket Server.

**WEBSOCKET SERVER SETTINGS**
- Address: 127.0.0.1
- Port: 8080
- Endpoint: /
- Authentication: Disabled

Start Opossum Chat once the WebSocket Server is running. It won't look like anything once you've got it started, but if the icon is in the taskbar then it's running.

### Global game Variable
Your current game must be stored in a global Streamer.bot variable called "game". Import the action below into Streamer.bot to enable Opossum Chat to fetch the name and apply the appropriate skin.

```
U0JBRR+LCAAAAAAABACNVdty2jAQfe9M/4HhuWZ84RL3LXEbMGlIgYRbnQdZko1a2XJlG0Mz+fdKvhAMTqeaMYP2rHZXe3a1Lx8/tFrtACeg/bn1IjdiG4IAi217iJPWUPxvTaTgU4mCNNkyLvFvIOU4fGBRnAZHeId5TFgoca2jdtQjgHAMOYmSEjy1x2ZpeA1LJEwprbCAhCRIg8XRpgQl9pprtBGoBQ5yG7GQ/CgkrQrKYYKkY13t6VrXHChdsweU7kDVFdMwdKVveMhAEEHD6FXB5cd+pzjN86GWS2n4qVbtJA6BS7H0mvAU15A9pCnCt5wFIxInjB+Ekgdo/J7WdxwiEvpNWhVdT5FIB25ZW5C0HgQNFBxq0ficpVHOq+T0kfk+xXFNA9AMHGJBRpMbDkLEgiNNFzhkIUy5KIikCU048X1B4yk3Z/wU5QM4kUmTii+vn87QgsEegFgwBpSeKhk0MFBcdTBQXNztXxmeO+hrevv8aHKIZJYE3efIuyy9cRBXZfV8ir6+bZ5P7xqn7vVlJTbdtqTupOSPUL1dmjQ49rBIN8QXbnK403Gcpm9JBI9Z7Dj3BHIWMy/pTL4+Os4tF8FkjP/qdx1n1xW9a6iGZjpOEEPGKXE7iNJ23c3zeUzuIcEWQ3k9otUkcgPoPxn0DxoukodMvfsyjTK0HMdgee+v9f0WGvf+VLux58uekPWowAdfpsy3rWsfjhbEHdKf9nC8c/XMn622dG0s1M3cjyodLGxaU2F/NM59bfTbZDO/Nu2vk+nc6o02q9nIHZpkvdwv1yv7Chqzg/ATfic+KXTtqIirsJd/xdnVZjn+4+oTLmxYMDC3m+FExDu7g7qZ3lnjwcoaUxQsUnSbkQeakZm09zRha2F/s8jINyF3g4Wx0tHWXS6g/TOCNrH9u8NNuF5q1LZi3xbnvDKGo3/r5iB8ajDo+uJe2uYxnlgkl5siP+ZFaUccQxZEhOKGziuLSTwG8wTwpt4sahbs8AzHKU0e2aLswX/p1rSaqrNoVRfq2AODvqKBK1XpeggrZl8zFeghFSIVeyrqX9wnw8TfykjF+HinjU25LvIA5Otjo3ci+nefi67Ae+nzfzocMkpBFGM0lG9q/WUoz1T6xfgoVCqRYCsQr2ldmGE3ZvAXTuaY78qX8hK0KBF3rIMJCSr9k9n4Noj1biHB+4jxBCM5T6r5PCiyfzlpi+mtABptQUcTff/6FwAn9eAsCAAA
```

## OBS
Use the Game Capture source to display Opossum Chat in OBS, *not* Window Capture, and check "Allow Transparency".

## Display Settings
Opossum Chat is setup for a screen size of 1920x1080. I don't know how it'll react to different resolutions.

## Functionality
- Drag and drop chat messages from the chat box. They will remain in place and visible on the screen until returned to the chat box, at which point they'll disappear after 60 seconds like all other chat messages do.
- Right click on a chat message you've moved to return it to the chat box.
- Right click on a chat message in the chat box to delete it immediately.

## Web Access
The chat overlay downloads emotes from Twitch and may request internet access for that purpose. It receives chat message information, including emote URLs, through Streamer.bot and only accesses the internet to download the images at the provided URLs.

## To Quit
Right click on the icon in the task bar and close the window.
