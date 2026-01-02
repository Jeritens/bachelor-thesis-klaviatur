class_name HighScore

var _high_scores: Dictionary = {}

func _init():
	for tempo in TempoManager.TEMPOS:
		var scale_type_dict = {}
		_high_scores[tempo] =  scale_type_dict
		for scale in Notes.Scale.values():
			var scale_dict = {}
			scale_type_dict[scale] =  scale_dict
			for note in Notes.Note.values():
				scale_dict[note] = 0

func save():
	return _high_scores

func load(high_scores):
	_high_scores = high_scores

func get_highscore(tempo: int, scale_type: Notes.Scale, scale: Notes.Note ):
	return _high_scores[tempo][scale_type][scale]

func set_highscore(high_score: int, tempo: int, scale_type: Notes.Scale, scale: Notes.Note ):
	var current_high_score = get_highscore(tempo, scale_type, scale)
	if high_score > current_high_score:
		_high_scores[tempo][scale_type][scale] = high_score
