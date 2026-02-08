extends Control

@onready var video_player = $VideoStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready():
	video_player.finished.connect(Callable(self, "_on_video_finished"))
<<<<<<< HEAD
	video_player.play()
=======
	video_player.play() #play a video
>>>>>>> 8ccce45 (update)
	if not video_player.stream:
		call_deferred("_go_to_next_scene")
		print("intro couldn't start")

func _on_video_finished():
	_go_to_next_scene()

func _go_to_next_scene():
<<<<<<< HEAD
	get_tree().change_scene_to_file("res://scenes/test.tscn")
=======
	get_tree().change_scene_to_file("res://scenes/test.tscn") #go to menu
>>>>>>> 8ccce45 (update)
