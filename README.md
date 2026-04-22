# party example project
This is an example project for my [party api](https://github.com/Kaplin86/party-api) for the flavortown sidequest of the same name. 
It is made in **Godot 4.6**, and you can find the core server helper script in `scripts/roomManager.gd`
I also recommend having any sort of manager script like such be a [autoload singleton](https://docs.godotengine.org/en/latest/tutorials/scripting/singletons_autoload.html)

## gameplay
In this party game, each of the players are first requested to give a phrase. 
Then, after everyone submits, they will be given a phrase that is somewhat censored. 
The player needs to try and recreate the phrase. 
The recreation gets sent to the next player, and the cycle repeats until the round before a player gets their own (wildly different now) phrase back.
Then, at the end, all the players are shown all the phrases made from that game.
