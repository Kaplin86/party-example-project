extends Node2D

@export var playerSprites : Array[Sprite2D] = []
@export var playerColors : Array[Color] = []

func _ready():
	for I in playerSprites.size():
		playerSprites[I].modulate = playerColors[I]
		playerSprites[I].visible = false
	
	$Label/Code.text = RoomManager.RoomCode # display our current room code
	hideShowPlayers()
	RoomManager.eventHappened.connect(onEvent)
	
	if RoomManager.Host:
		$Button.visible = true

func hideShowPlayers():
	var curPlayers = await RoomManager.getJoinedPlayers()
	
	for I in playerSprites.size():
		playerSprites[I].modulate = playerColors[I]
		if (I + 1) > curPlayers:
			playerSprites[I].visible = false
		else:
			playerSprites[I].visible = true
		if (I + 1) == RoomManager.playerId:
			playerSprites[I].flip_h = true

func onEvent(data):
	if data.get("type") == "join":
		hideShowPlayers()
	if data.get("type") == "start":
		get_tree().change_scene_to_file("res://scenes/play.tscn") 


func startPressed():
	$Button.visible = false
	RoomManager.createEvent("start","")
