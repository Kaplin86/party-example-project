extends Node

var MAXPLAYERS = 6
var SECONDSBETWEENCHECKS = 2

var RoomCode : String = "" # Where we will be storing our code
var Host = false # Host field
var playerId = 1
var currentIndex = 0

var url = "https://party-api-production.up.railway.app/" #

signal eventHappened(data)

func make_request():
	var r = HTTPRequest.new()
	add_child(r)
	return r

func createRoom(): # function to create a room
	var r = make_request()
	var error = r.request(url + "create-room",[],HTTPClient.METHOD_POST) # ask the httprequest node to talk to the website
	var result = await r.request_completed # wait for the request to finish, and store the results
	var body : PackedByteArray = result[3] 
	var bodyDictionary = JSON.parse_string(body.get_string_from_utf8()) 
	RoomCode = bodyDictionary["roomId"] # Store room code
	Host = true
	playerId = 1
	await get_tree().create_timer(0.01).timeout
	createEvent("join","player"+str(playerId))
	checkLoop()

func createEvent(type,eventData):
	var r = make_request()
	
	var template = {
		"type":type, #Type is used as a sort of helper classification
		"playerId": playerId,
		"payload":eventData
	}
	
	var headers = ["Content-Type: application/json"]
	var body = JSON.stringify(template)
	var error = r.request(url + "room/"+RoomCode+"/event",headers,HTTPClient.METHOD_POST,body)
	var result = await r.request_completed

func getActions(since=-1):
	var r = make_request()
	
	var error = r.request(url + "room/"+RoomCode + "?since="+ str(since))
	var result = await r.request_completed
	
	var body : PackedByteArray = result[3]
	var parsed = JSON.parse_string(body.get_string_from_utf8())

	if parsed == null:
		print("Invalid JSON response")
		return {}
	return parsed

func joinRoom(room):
	RoomCode = room
	var players = await getJoinedPlayers()
	
	if (players) > MAXPLAYERS:
		return false
	
	playerId = players + 1
	
	await createEvent("join","player" + str(playerId))
	checkLoop()
	return true


func checkLoop():
	var actionsSince = await getActions(currentIndex)
	for I in actionsSince.get("events",[]):
		eventHappened.emit(I)
	currentIndex = actionsSince.get("lastIndex")
	await get_tree().create_timer(SECONDSBETWEENCHECKS).timeout
	checkLoop()

func getJoinedPlayers():
	var actions = await getActions()
	if actions.get("lastIndex",-1) == -1:
		return -99
	
	var players = 0
	for I in actions.get("events",[]):
		if I.get("type","") == "join":
			players += 1
	return players
