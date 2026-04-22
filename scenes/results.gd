extends Node2D
func _ready():
	var allActions = await RoomManager.getActions()
	for I in allActions["events"]:
		if I["type"] == "phrase":
			$RichTextLabel.append_text(I["payload"] + "\n")
