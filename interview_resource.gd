extends Resource
class_name Interview

@export_multiline() var text : String
@export_enum("y","n") var answer : String
@export_multiline() var response_y : String
@export_multiline() var response_n : String
@export var text_audio : AudioStreamMP3
@export var response_y_audio : AudioStreamMP3
@export var response_n_audio : AudioStreamMP3
