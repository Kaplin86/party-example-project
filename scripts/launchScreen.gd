extends Node2D


func _on_create_pressed(): #When we press the create button...
	await RoomManager.createRoom() #Wait for the room to be created
	get_tree().change_scene_to_file("res://scenes/room.tscn") 


func _on_join_pressed():
	if await RoomManager.joinRoom($CodeInput.text):
		get_tree().change_scene_to_file("res://scenes/room.tscn") 
