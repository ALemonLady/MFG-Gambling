extends Sprite2D
@export var music_list : Array[musicinfo]
var music_id = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	music_list.shuffle()
	$AudioStreamPlayer.stream = load("res://dunno yet.mp3")
	$AudioStreamPlayer.play()
	$"../RichTextLabel3".text = ""
	var thing = 15
	while thing > 0:
		$"../RichTextLabel3".text += "Unworthy King - Unworthy King OST" + "     "
		thing -= 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $AudioStreamPlayer.playing:
		$AnimationPlayer.play("walk")


func _on_audio_stream_player_finished() -> void:
	music_id += 1
	if music_id > music_list.size() -1:
		music_id = 0
	$AudioStreamPlayer.stream = music_list[music_id].mp3
	$AudioStreamPlayer.play()
	$"../RichTextLabel3".text = ""
	var thing = 30
	while thing > 0:
		$"../RichTextLabel3".text += music_list[music_id]._name+ " - "+ music_list[music_id].artist_name + "     "
		thing -= 1

func _on_button_pressed() -> void:
	_on_audio_stream_player_finished()
