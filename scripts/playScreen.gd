extends Node2D

var sentOriginal = false
var phrasesSentThisSwap = 0
var playerCount = 999
var rounds = 0
func _ready():
	RoomManager.eventHappened.connect(onEvent)
	playerCount = await RoomManager.getJoinedPlayers()
	
func onEvent(data):
	if data["type"] == "phrase":
		phrasesSentThisSwap += 1
		if RoomManager.Host:
			if phrasesSentThisSwap >= playerCount:
				RoomManager.createEvent("switch","")
	if data["type"] == "switch":
		rounds += 1
		if rounds < playerCount:
			var playerToTarget = wrap(RoomManager.playerId+rounds,1,playerCount)
			var events = await RoomManager.getActions()
			var phrases = []
			for I in events["events"]:
				if I["playerId"] == playerToTarget:
					if I["type"] == "phrase":
						phrases.append(I["payload"])
			var theText = hideHalfText(phrases[-1])
			$Label.text = "Try to reconstruct the phrase: " + theText
			$Button.visible = true
			$TextEdit.text = theText
			phrasesSentThisSwap = 0
		else:
			get_tree().change_scene_to_file("res://scenes/results.tscn") 

func _on_button_pressed():
	$Button.visible = false
	if sentOriginal == false:
		RoomManager.createEvent("phrase",$TextEdit.text)

func hideHalfText(text : String):
	var textFinal = ""
	for I in text:
		if I == " ":
			textFinal = textFinal + I
		else:
			if randi_range(0,1) == 0:
				textFinal = textFinal + I
			else:
				textFinal = textFinal + "?"
	return textFinal
